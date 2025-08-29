unit UFrmFiltroArtXProveedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.DBCtrls,
  Vcl.ExtCtrls, Data.DB, Shared, Data.Win.ADODB, Vcl.OleServer,
  ExcelXP, AdvToolBar, AdvToolBarExt;

type
  TFrmFiltroArtXProveedor = class(TForm)
    DSGrupo: TDataSource;
    Dprov: TDataSource;
    GroupBox2: TGroupBox;
    rbHistoricos: TRadioButton;
    rbOnline: TRadioButton;
    Panel1: TPanel;
    Label3: TLabel;
    chk_grpart: TCheckBox;
    cbx_grupoart: TDBLookupComboBox;
    Panel5: TPanel;
    Label7: TLabel;
    chk_proveedor: TCheckBox;
    cbx_proveedor: TDBLookupComboBox;
    Button2: TButton;
    Button1: TButton;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    chk_articulos: TCheckBox;
    cbx_articulos: TDBLookupComboBox;
    DSArt: TDataSource;
    Qprov: TADOQuery;
    qArt: TADOQuery;
    qGrupo: TADOQuery;
    Panel4: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    qSS: TADOQuery;
    AdvClipboardRibbonToolBar1: TAdvClipboardRibbonToolBar;
    procedure Button2Click(Sender: TObject);
    procedure chk_articulosClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_grpartClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroArtXProveedor: TFrmFiltroArtXProveedor;

implementation

uses UFrmRptArtXProveedor, DmBD;

{$R *.dfm}



procedure TFrmFiltroArtXProveedor.Button1Click(Sender: TObject);
var

   s, FiltroFecha, FiltroProveedor, FiltroGrupo, IdFactura, Grupo,
   IdGrupo, FiltroArticulos, NombreLocal, DireccionLocal, TelefonoLocal,
   DestinoFile, NombreFamilia, Fechas, s_excel : string;

   Hoja:_WorkSheet;

   color:OleVariant;

   Fila:integer;

   Total:real;

   GeneroArchivo:Boolean;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   FiltroFecha     := '';
   FiltroProveedor := '';
   FiltroGrupo     := '';
   FiltroArticulos := '';

   Application.CreateForm(TFrmRptArtXProveedor,FrmRptArtXProveedor);

   if chk_fecha.Checked then begin

      FiltroFecha := ' and f.fecha>='''+DateToStr(desde.DateTime)+''' and f.fecha<='''+DateToStr(hasta.DateTime)+''' ';

      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

      FrmRptArtXProveedor.desde.Caption := DateToStr(Desde.DateTime);
      FrmRptArtXProveedor.hasta.Caption := DateToStr(Hasta.DateTime);

   end;

   if   chk_proveedor.Checked
   then FiltroProveedor:=' and p.id_proveedor='+IntToStr(cbx_proveedor.KeyValue)+' ';

   if   chk_articulos.Checked
   then FiltroArticulos:=' and df.id_articulo='+IntToStr(cbx_articulos.KeyValue)+' ';

   if   chk_grpart.Checked
   then FiltroGrupo:=' and gp.id_grupo='+IntToStr(cbx_grupoart.KeyValue)+' ';

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   if rbOnline.Checked then begin

      s := 'sELECT df.id_factura as id_docto, df.id_articulo, df.cantidad as Cantidad, '
         + '(df.precio*(a.impuesto1/100))+(df.precio*(a.impuesto2/100))+(df.precio) as PrecioConIva, '
         + 'a.nombre as nombre_articulo, a.id_grupo, gp.nombre as nombre_grupo, '
         + 'p.nombre as nombre_proveedor, f.fecha, p.id_proveedor, u.abrev, a.IMPUESTO1, a.IMPUESTO2 '
         + 'from detalle_factura df, articulo a, grupo_articulos gp, proveedor p, factura f, conversion_unid cu, unidad u '
         + 'where df.id_articulo=a.id_articulo and a.id_grupo=gp.id_grupo and a.id_articulo=cu.id_articulo and cu.id_unid_compra=u.id_unidad '
         + 'and df.id_factura=f.id_factura and f.id_proveedor=p.id_proveedor  '
         + FiltroFecha
         + FiltroArticulos
         + FiltroProveedor
         + FiltroGrupo
         + ' UNION ALL '
         + 'select df.id_guia as id_docto, df.id_articulo, df.CANTIDAD2 as Cantidad, '
         + '(df.precio2*(a.impuesto1/100))+(df.precio2*(a.impuesto2/100))+(df.precio2) as PrecioConIva, '
         + 'a.NOMBRE as nombre_articulo, a.ID_GRUPO, gp.NOMBRE as nombre_grupo, '
         + 'p.nombre as nombre_proveedor, f.FECHA, p.id_proveedor, u.ABREV, a.IMPUESTO1, a.IMPUESTO2 '
         + 'from guia f, detalle_guia df, articulo a, proveedor p, unidad u, conversion_unid cu, grupo_articulos gp '
         + 'where f.ID_GUIA=df.ID_GUIA and df.ID_ARTICULO=a.ID_ARTICULO and f.id_proveedor=p.id_proveedor and df.ID_ARTICULO=cu.ID_ARTICULO '
         + 'and a.ID_GRUPO=gp.ID_GRUPO and f.estado=''S'' '
         + 'and cu.ID_UNID_COMPRA=u.ID_UNIDAD '
         + FiltroFecha
         + FiltroArticulos
         + FiltroProveedor
         + FiltroGrupo
         + ' order by fecha';

   end
   else begin

      s := 'sELECT df.id_factura as id_docto, df.id_articulo, df.cantidad as Cantidad, '
         + '(df.precio*(a.impuesto1/100))+(df.precio*(a.impuesto2/100))+(df.precio) as PrecioConIva, '
         + 'a.nombre as nombre_articulo, a.id_grupo, gp.nombre as nombre_grupo, '
         + 'p.nombre as nombre_proveedor, f.fecha, p.id_proveedor, u.abrev, a.IMPUESTO1, a.IMPUESTO2 '
         + 'from detalle_facturahist df, articulo a, grupo_articulos gp, proveedor p, facturahist f, conversion_unid cu, unidad u '
         + 'where df.id_articulo=a.id_articulo and a.id_grupo=gp.id_grupo and a.id_articulo=cu.id_articulo and cu.id_unid_compra=u.id_unidad '
         + 'and df.id_factura=f.id_factura and f.id_proveedor=p.id_proveedor  '
         + FiltroFecha
         + FiltroArticulos
         + FiltroProveedor
         + FiltroGrupo
         + ' UNION ALL '
         + 'select df.id_guia as id_docto, df.id_articulo, df.CANTIDAD2 as Cantidad, '
         + '(df.precio2*(a.impuesto1/100))+(df.precio2*(a.impuesto2/100))+(df.precio2) as PrecioConIva, '
         + 'a.NOMBRE as nombre_articulo, a.ID_GRUPO, gp.NOMBRE as nombre_grupo, '
         + 'p.nombre as nombre_proveedor, f.FECHA, p.id_proveedor, u.ABREV, a.IMPUESTO1, a.IMPUESTO2 '
         + 'from guiahist f, detalle_guiahist df, articulo a, proveedor p, unidad u, conversion_unid cu, grupo_articulos gp '
         + 'where f.ID_GUIA=df.ID_GUIA and df.ID_ARTICULO=a.ID_ARTICULO and f.id_proveedor=p.id_proveedor and df.ID_ARTICULO=cu.ID_ARTICULO '
         + 'and a.ID_GRUPO=gp.ID_GRUPO and f.estado=''S'' '
         + 'and cu.ID_UNID_COMPRA=u.ID_UNIDAD '
         + FiltroFecha
         + FiltroArticulos
         + FiltroProveedor
         + FiltroGrupo
         + ' order by fecha';

   end;

   s_excel := s;

   FrmRptArtXProveedor.ADOQuery1.Close;
   FrmRptArtXProveedor.ADOQuery1.SQL.Clear;
   FrmRptArtXProveedor.ADOQuery1.SQL.Add(s);
   FrmRptArtXProveedor.ADOQuery1.Open;

   if   FrmRptArtXProveedor.ADOQuery1.Eof
   then ShowMessage('No existen datos para mostrar')
   else begin

      if chk_excel.Checked then begin

         s := 'select nombre, direccion,telefono from conf_sistema';
         PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

         NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
         DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
         TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

         //Lo primero que hacemos antes de salir es guardarlo
         FormatSettings.ShortDateFormat := 'yyyymmdd';
         SaveDialog1.FileName:='ArtXProveedor_'+DatetoStr(Date)+'.xls';

         if SaveDialog1.Execute then begin

            DestinoFile:=SaveDialog1.FileName;
            GeneroArchivo:=True;

         end
         else GeneroArchivo:=False;

         if GeneroArchivo then begin

            FormatSettings.ShortDateFormat:='dd-mm-yyyy';
            Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

            Excel.Connect;

            Excel.Workbooks.Add( NULL, 0 );

            Excel.Visible[0]:=False;

            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'ArticulosXProveedor';

            //Generar el encabezado del archivo excel y determino propiedades gráficas
            Hoja.Cells.Item[1, 1] := NombreLocal;
            Hoja.Range['A1','A1'].MergeCells := True;
            Hoja.Range['A1','A1'].Font.Bold := True;
            Hoja.Range['A1','A1'].Font.Color := clBlack;
            Hoja.Range['A1','A1'].Borders.Color := clBlack;
            Hoja.Range['A1','A1'].Interior.Color := clMoneyGreen;//clLime;

            Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
            Hoja.Range['A2','A2'].MergeCells := True;
            Hoja.Range['A2','A2'].Font.Bold := True;
            Hoja.Range['A2','A2'].Font.Color := clBlack;
            Hoja.Range['A2','A2'].Borders.Color := clBlack;
            Hoja.Range['A2','A2'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
            Hoja.Range['A3','A3'].MergeCells := True;
            Hoja.Range['A3','A3'].Font.Bold := True;
            Hoja.Range['A3','A3'].Font.Color := clBlack;
            Hoja.Range['A3','A3'].Borders.Color := clBlack;
            Hoja.Range['A3','A3'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
            Hoja.Range['A4','A4'].MergeCells := True;
            Hoja.Range['A4','A4'].Font.Bold := True;
            Hoja.Range['A4','A4'].Font.Color := clBlack;
            Hoja.Range['A4','A4'].Borders.Color := clBlack;
            Hoja.Range['A4','A4'].Interior.Color := clMoneyGreen;

            // TITULO DEL REPORTE
            Hoja.Cells.Item[6, 1] := 'COMPRAS ARTICULO/PROVEEDOR/GRUPO';
            Hoja.Range['A6', 'H6'].Font.Bold := true;
            Hoja.Range['A6', 'H6'].Font.color := clBlack;
            Hoja.Range['A6', 'H6'].MergeCells := true;
            Hoja.Range['A6', 'H6'].Borders.color := clBlack;
            Hoja.Range['A6', 'H6'].Interior.color := clMoneyGreen;
            Hoja.Range['A6', 'H6'].HorizontalAlignment := xlCenter;

            //ENCABEZADOS DE LOS DATOS
            Hoja.Cells.Item[7, 1] := 'Nombre Artículo';
            Hoja.Range['A7','A7'].Font.Bold := True;
            Hoja.Range['A7','A7'].Font.Color := clBlack;
            Hoja.Range['A7','A7'].Borders.Color := clBlack;
            Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
            Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 2] := 'Nombre Proveedor';
            Hoja.Range['B7','B7'].Font.Bold := True;
            Hoja.Range['B7','B7'].Font.Color := clBlack;
            Hoja.Range['B7','B7'].Borders.Color := clBlack;
            Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
            Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 3] := 'Fecha';
            Hoja.Range['C7','C7'].Font.Bold := True;
            Hoja.Range['C7','C7'].Font.Color := clBlack;
            Hoja.Range['C7','C7'].Borders.Color := clBlack;
            Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
            Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 4] := 'Costo c/IVA';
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

            Hoja.Cells.Item[7, 6] := 'Unidad';
            Hoja.Range['F7','F7'].Font.Bold := True;
            Hoja.Range['F7','F7'].Font.Color := clBlack;
            Hoja.Range['F7','F7'].Borders.Color := clBlack;
            Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
            Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 7] := 'Grupo Artículos';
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
            Hoja.Range['A1','A1'].ColumnWidth:= 40; {1}
            Hoja.Range['B1','B1'].ColumnWidth:= 67; {2}
            Hoja.Range['C1','C1'].ColumnWidth:= 12; {3}
            Hoja.Range['D1','D1'].ColumnWidth:= 12; {4}
            Hoja.Range['E1','E1'].ColumnWidth:= 10; {5}
            Hoja.Range['F1','F1'].ColumnWidth:= 8;  {6}
            Hoja.Range['G1','G1'].ColumnWidth:= 25; {7}
            Hoja.Range['H1','H1'].ColumnWidth:= 12; {8}

            PQueryADO(qSS,s_excel,'o','');

            Fila:=8;
            while Not(qSS.Eof) do begin

                if (fila mod 2)=0 then
                    color:=clWhite
                else
                    color:=clSilver;

                Total := qSS.FieldByName('cantidad').AsFloat * qSS.FieldByName('PrecioConIva').AsFloat;

                Hoja.Cells.Item[fila, 1] := qSS.FieldByName('nombre_articulo').AsString;
                Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 2] := qSS.FieldByName('nombre_proveedor').AsString;
                Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].NumberFormat:='@';
                Hoja.Cells.Item[fila, 3] := qSS.FieldByName('fecha').AsString;
                Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;
                Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[fila, 4] := Format('%12.2f', [qSS.FieldByName('PrecioConIva').AsFloat]);
                Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 5] := Format('%12.2f', [qSS.FieldByName('cantidad').AsFloat]);
                Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 6] := qSS.FieldByName('abrev').AsString;
                Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 7] := qSS.FieldByName('nombre_grupo').AsString;
                Hoja.Range['F'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 8] := Format('%12.2f', [Total]);
                Hoja.Range['G'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;


               qSS.Next;
               Fila:=Fila+1;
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
                                         0);
            Excel.Quit;
            Excel.Disconnect;

         end;

      end;

      FrmRptArtXProveedor.ArtXProVeedorXGrupo.Preview;

   end;



end;

procedure TFrmFiltroArtXProveedor.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroArtXProveedor.chk_articulosClick(Sender: TObject);
begin
  if chk_articulos.Checked then
    cbx_articulos.Enabled:=True
  else
    cbx_articulos.Enabled:=False;
end;

procedure TFrmFiltroArtXProveedor.chk_grpartClick(Sender: TObject);
begin
  if chk_grpart.Checked then
    cbx_grupoart.Enabled:=True
  else
    cbx_grupoart.Enabled:=False;
end;

procedure TFrmFiltroArtXProveedor.chk_proveedorClick(Sender: TObject);
begin
  if chk_proveedor.Checked then
    cbx_proveedor.Enabled:=True
  else
    cbx_proveedor.Enabled:=False;
end;

procedure TFrmFiltroArtXProveedor.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

end.
