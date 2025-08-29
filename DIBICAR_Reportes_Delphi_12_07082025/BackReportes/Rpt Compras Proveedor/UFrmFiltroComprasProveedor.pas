unit UFrmFiltroComprasProveedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.DBCtrls, Data.DB, shared, Data.Win.ADODB, QuickRpt,
  Vcl.OleServer, ExcelXP;

type
  TFrmFiltroComprasProveedor = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Panel5: TPanel;
    Label7: TLabel;
    chk_proveedor: TCheckBox;
    cbx_proveedor: TDBLookupComboBox;
    Dprov: TDataSource;
    Panel1: TPanel;
    Label3: TLabel;
    chk_grpart: TCheckBox;
    cbx_grupoart: TDBLookupComboBox;
    GroupBox2: TGroupBox;
    rbHistoricos: TRadioButton;
    rbOnline: TRadioButton;
    DSGrupo: TDataSource;
    Memo1: TMemo;
    Qprov: TADOQuery;
    qGrupo: TADOQuery;
    qSS: TADOQuery;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Panel4: TPanel;
    chk_excel: TCheckBox;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_grpartClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroComprasProveedor: TFrmFiltroComprasProveedor;

implementation

uses UFrmRptComprasProveedor, DmBD, UFrmFirma;

{$R *.dfm}



procedure TFrmFiltroComprasProveedor.Button1Click(Sender: TObject);
var

   s, FiltroFecha, FiltroProveedor, FiltroGrupo, IdFactura, Grupo,
   DetalleFactura, IdGrupo, DetalleGuia, NombreLocal, DireccionLocal,
   TelefonoLocal, DestinoFile, NombreFamilia, Fechas, s_excel : string;

   Hoja:_WorkSheet;

   color:OleVariant;

   Fila:integer;

   Total:real;

   GeneroArchivo:Boolean;

begin

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   {
     Limpiamos la tabla que se creo para este reporte
   }
   s := 'delete from rptcomprasxproveedor_grpart';
   PQueryADO(ModuloBD.qSS,s,'e','');

   FiltroFecha := '';
   FiltroProveedor := '';
   FiltroGrupo := '';

   Application.CreateForm(TFrmRptComprasProveedor,FrmRptComprasProveedor);

   if chk_fecha.Checked then begin

      FiltroFecha:=' and f.fecha>='''+DateToStr(desde.DateTime)+''' and f.fecha<='''+DateToStr(hasta.DateTime)+''' ';

      FormatSettings.ShortDateFormat:='dd-mm-yyyy';
      FrmRptComprasProveedor.desde.Caption:=DateToStr(Desde.DateTime);
      FrmRptComprasProveedor.hasta.Caption:=DateToStr(Hasta.DateTime);

   end;

   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   if chk_proveedor.Checked then
      FiltroProveedor:=' and p.id_proveedor='+IntToStr(cbx_proveedor.KeyValue)+' ';

   if rbOnline.Checked then begin

      s := 'select p.id_proveedor, p.rut, p.dv, p.nombre, f.nfactura as ndocto, f.fecha, f.id_factura as id_docto, '
          +'''factura'' as TipoDoc '
          +'from proveedor p, factura f '
          +'where p.id_proveedor=f.id_proveedor '
          +FiltroFecha
          +FiltroProveedor
          +' UNION ALL '
          +'select p.id_proveedor, p.rut, p.dv, p.nombre, f.nguia as ndocto, f.fecha, f.id_guia as id_docto, '
          +'''Guia'' as TipoDoc '
          +'from proveedor p, guia f '
          +'where p.id_proveedor=f.id_proveedor and f.ESTADO=''S'' '
          +FiltroFecha
          +FiltroProveedor;

      DetalleFactura := 'detalle_factura';
      DetalleGuia := 'detalle_guia';

   end
   else begin

      s := 'select p.id_proveedor, p.rut, p.dv, p.nombre, f.nfactura as ndocto, f.fecha, '
         +'f.id_factura as id_docto, ''factura'' as TipoDoc '
         +'from proveedor p, facturahist f '
         +'where p.id_proveedor=f.id_proveedor '
         +FiltroFecha
         +FiltroProveedor
         +' UNION ALL '
         +'select p.id_proveedor, p.rut, p.dv, p.nombre, f.nguia as ndocto, f.fecha, '
         +'f.id_guia as id_docto, ''Guia'' as TipoDoc '
         +'from proveedor p, guiahist f '
         +'where p.id_proveedor=f.id_proveedor and f.ESTADO=''S'' '
         +FiltroFecha
         +FiltroProveedor;

      DetalleFactura:='detalle_facturahist';
      DetalleGuia := 'detalle_guiahist';

   end;

   PQueryADO(ModuloBD.qSS,s,'o','');

   while Not(ModuloBD.qSS.Eof) do begin

      IdFactura:=ModuloBD.qSS.FieldByName('id_docto').AsString;

      if   ModuloBD.qSS.FieldByName('TipoDoc').AsString = 'factura'
      then begin

         s := 'select DISTINCT(g.nombre) as nombre, g.id_grupo from '+DetalleFactura+' d, articulo a, grupo_articulos g '
             +'where d.id_factura='+IdFactura
             +' and d.id_articulo=a.id_articulo and a.id_grupo=g.id_grupo';
         PQueryADO(ModuloBD.qSS2,s,'o','');

      end
      else begin

         s := 'select DISTINCT(g.nombre) as nombre, g.id_grupo from '+DetalleGuia+' d, articulo a, grupo_articulos g '
             +'where d.id_guia='+IdFactura
             +' and d.id_articulo=a.id_articulo and a.id_grupo=g.id_grupo';
         PQueryADO(ModuloBD.qSS2,s,'o','');

      end;

      while not(ModuloBD.qSS2.Eof) do begin

         Grupo:=ModuloBD.qSS2.FieldByName('nombre').AsString;
         IdGrupo:=ModuloBD.qSS2.FieldByName('id_grupo').AsString;

         if   ModuloBD.qSS.FieldByName('TipoDoc').AsString = 'factura'
         then begin

            s := 'select SUM(df.cantidad * ((df.precio*(a.impuesto1/100))+(df.precio*(a.impuesto2/100))+(df.precio))) AS TOTAL '
                +'from '+DetalleFactura+' df, articulo a '
                +'where df.ID_ARTICULO=a.ID_ARTICULO '
                +'and df.id_factura='+IdFactura
                +' and a.id_grupo='+IdGrupo
                +' GROUP BY df.id_factura';
            PQueryADO(ModuloBD.qSS3,s,'o','');

         end
         else begin

            s := 'select SUM(df.cantidad * ((df.precio*(a.impuesto1/100))+(df.precio*(a.impuesto2/100))+(df.precio))) AS TOTAL '
                +'from '+DetalleGuia+' df, articulo a '
                +'where df.ID_ARTICULO=a.ID_ARTICULO '
                +'and df.id_guia='+IdFactura
                +' and a.id_grupo='+IdGrupo
                +' GROUP BY df.id_guia';
            PQueryADO(ModuloBD.qSS3,s,'o','');

         end;

         s := 'insert into rptcomprasxproveedor_grpart (id_proveedor,id_factura,rut,dv,nombre_proveedor,'
             +'nfactura,fecha,total_factura,id_grupo,nombre_grupo) values ('
             +ModuloBD.qSS.FieldByName('id_proveedor').AsString+','
             +IdFactura+','
             +ModuloBD.qSS.FieldByName('rut').AsString+','
             +''''+ModuloBD.qSS.FieldByName('dv').AsString+''','
             +''''+ModuloBD.qSS.FieldByName('nombre').AsString+''','
             +ModuloBD.qSS.FieldByName('ndocto').AsString+','
             +''''+ModuloBD.qSS.FieldByName('fecha').AsString+''','
             +ModuloBD.qSS3.FieldByName('total').AsString+','
             +IdGrupo+','
             +''''+Grupo+''')';
         PQueryADO(ModuloBD.qSS3,s,'e','');

         ModuloBD.qSS2.Next;

      end;


      ModuloBD.qSS.Next;

   end;

   if chk_grpart.Checked then
      FiltroGrupo:=' where id_grupo='+IntToStr(cbx_grupoart.KeyValue);

   s := 'select id_proveedor,id_factura,rut,dv,nombre_proveedor,nfactura,fecha,'
       +'total_factura,id_grupo,nombre_grupo from rptcomprasxproveedor_grpart'
       +FiltroGrupo;
   memo1.Lines.Add(s);

   s_excel := s;
   FrmRptComprasProveedor.ADOQuery1.Close;
   FrmRptComprasProveedor.ADOQuery1.SQL.Clear;
   FrmRptComprasProveedor.ADOQuery1.SQL.Add(s);
   FrmRptComprasProveedor.ADOQuery1.Open;

   if FrmRptComprasProveedor.ADOQuery1.Eof then
      ShowMessage('No existen datos para mostrar')
   else begin

      if chk_excel.Checked then begin

          s:='select nombre, direccion,telefono from conf_sistema';
          PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
          NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
          DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
          TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

          //Lo primero que hacemos antes de salir es guardarlo
          FormatSettings.ShortDateFormat:='yyyymmdd';
          SaveDialog1.FileName:='Proveedor_Grupo_'+DatetoStr(Date)+'.xls';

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

                Excel.Visible[0]:=False;

                // Apuntamos a la primera hoja y le cambiamos el nombre
                Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
                Hoja.Name := 'ArticulosXProveedor';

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

                // TITULO DEL REPORTE
                Hoja.Cells.Item[6, 1] := 'COMPRAS PROVEEDOR/GRUPO ARTICULOS';
                Hoja.Range['A6', 'G6'].Font.Bold := true;
                Hoja.Range['A6', 'G6'].Font.color := clBlack;
                Hoja.Range['A6', 'G6'].MergeCells := true;
                Hoja.Range['A6', 'G6'].Borders.color := clBlack;
                Hoja.Range['A6', 'G6'].Interior.color := clMoneyGreen;
                Hoja.Range['A6', 'G6'].HorizontalAlignment := xlCenter;

                //ENCABEZADOS DE LOS DATOS
                Hoja.Cells.Item[7, 1] := 'RUT';
                Hoja.Range['A7','A7'].Font.Bold := True;
                Hoja.Range['A7','A7'].Font.Color := clBlack;
                Hoja.Range['A7','A7'].Borders.Color := clBlack;
                Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[7, 2] := 'DV';
                Hoja.Range['B7','B7'].Font.Bold := True;
                Hoja.Range['B7','B7'].Font.Color := clBlack;
                Hoja.Range['B7','B7'].Borders.Color := clBlack;
                Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[7, 3] := 'Nombre Proveedor';
                Hoja.Range['C7','C7'].Font.Bold := True;
                Hoja.Range['C7','C7'].Font.Color := clBlack;
                Hoja.Range['C7','C7'].Borders.Color := clBlack;
                Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[7, 4] := 'Nº Factura';
                Hoja.Range['D7','D7'].Font.Bold := True;
                Hoja.Range['D7','D7'].Font.Color := clBlack;
                Hoja.Range['D7','D7'].Borders.Color := clBlack;
                Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[7, 5] := 'Fecha';
                Hoja.Range['E7','E7'].Font.Bold := True;
                Hoja.Range['E7','E7'].Font.Color := clBlack;
                Hoja.Range['E7','E7'].Borders.Color := clBlack;
                Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[7, 6] := 'Total c/IVA';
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

                //Determinamos los anchos de columnas
                Hoja.Range['A1','A1'].ColumnWidth:= 10; {1}
                Hoja.Range['B1','B1'].ColumnWidth:= 4;  {2}
                Hoja.Range['C1','C1'].ColumnWidth:= 65; {3}
                Hoja.Range['D1','D1'].ColumnWidth:= 20; {4}
                Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
                Hoja.Range['F1','F1'].ColumnWidth:= 12; {6}
                Hoja.Range['G1','G1'].ColumnWidth:= 40; {7}

                PQueryADO(qSS,s_excel,'o','');

                Fila:=8;
                while Not(qSS.Eof) do begin

                    if (fila mod 2)=0 then
                        color:=clWhite
                    else
                        color:=clSilver;


                    Hoja.Cells.Item[fila, 1] := qSS.FieldByName('rut').AsString;
                    Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 2] := qSS.FieldByName('dv').AsString;
                    Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;
                    Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[fila, 3] := qSS.FieldByName('nombre_proveedor').AsString;
                    Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 4] := qSS.FieldByName('nfactura').AsString;
                    Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;
                    Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].HorizontalAlignment := xlRight;

                    Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].NumberFormat:='@';
                    Hoja.Cells.Item[fila, 5] := qSS.FieldByName('fecha').AsString;
                    Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;
                    Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[fila, 6] := Format('%12.2f', [qSS.FieldByName('total_factura').AsFloat]);
                    Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 7] := qSS.FieldByName('nombre_grupo').AsString;
                    Hoja.Range['F'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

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

      FrmRptComprasProveedor.ComprasXPoveedor.Preview;

//      qrc_CompraProv.Preview

   end;

end;

procedure TFrmFiltroComprasProveedor.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroComprasProveedor.chk_grpartClick(Sender: TObject);
begin
  if chk_grpart.Checked then
    cbx_grupoart.Enabled:=True
  else
    cbx_grupoart.Enabled:=False;
end;

procedure TFrmFiltroComprasProveedor.chk_proveedorClick(Sender: TObject);
begin
  if chk_proveedor.Checked then
    cbx_proveedor.Enabled:=True
  else
    cbx_proveedor.Enabled:=False;
end;

procedure TFrmFiltroComprasProveedor.FormCreate(Sender: TObject);
begin
  desde.DateTime:=date;
  hasta.DateTime:=date;
end;

procedure TFrmFiltroComprasProveedor.hastaExit(Sender: TObject);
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
       ShowMessage('La segunda fecha debe ser mayor que la primera');
       Hasta.SetFocus;
   end;
end;

end.
