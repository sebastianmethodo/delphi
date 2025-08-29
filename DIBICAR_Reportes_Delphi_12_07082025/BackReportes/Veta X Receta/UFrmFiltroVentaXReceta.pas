unit UFrmFiltroVentaXReceta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, Vcl.OleServer,
  ExcelXP, shared, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroVentaXReceta = class(TForm)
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
    articulo: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    Panel1: TPanel;
    Label4: TLabel;
    chkgm: TCheckBox;
    cbgm: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    chksgm: TCheckBox;
    cbsgm: TDBLookupComboBox;
    rdb_actuales: TRadioButton;
    DSarticulo: TDataSource;
    DSgmayor: TDataSource;
    DSgmayor_art: TDataSource;
    Panel5: TPanel;
    Label7: TLabel;
    chk_gra: TCheckBox;
    cbga: TDBLookupComboBox;
    rdb_hist: TRadioButton;
    DA_GA: TDataSource;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    Q1: TADOQuery;
    Q2: TADOQuery;
    Q3: TADOQuery;
    Q4: TADOQuery;
    Q5: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure rdb_actualesClick(Sender: TObject);
    procedure rdb_histClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure chkgmClick(Sender: TObject);
    procedure chksgmClick(Sender: TObject);
    procedure chk_graClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVentaXReceta: TFrmFiltroVentaXReceta;

implementation

uses UFrmRptVentaXReceta, DmBD, UFrmFirma;

{$R *.dfm}

procedure TFrmFiltroVentaXReceta.Button2Click(Sender: TObject);
begin
  close;

end;

procedure TFrmFiltroVentaXReceta.FormCreate(Sender: TObject);
begin

  Desde.DateTime := date;
  hasta.DateTime := date;

end;

procedure TFrmFiltroVentaXReceta.FormActivate(Sender: TObject);
begin
  Desde.DateTime := date;
  hasta.DateTime := date;
end;

procedure TFrmFiltroVentaXReceta.rdb_actualesClick(Sender: TObject);
begin
  if rdb_actuales.Checked then
    chk_fecha.Checked := False;
end;

procedure TFrmFiltroVentaXReceta.rdb_histClick(Sender: TObject);
begin
  if rdb_hist.Checked then
    chk_fecha.Checked := True;
end;

procedure TFrmFiltroVentaXReceta.Button1Click(Sender: TObject);
var

   FiltroArt, FiltroFecha, FiltroGrM, FiltroSGr, FiltroGrA, s, FiltroTipo,
   TablasRpt, OrdenRpt, FiltroFechaS2, s2, GroupByHist, NombreLocal, DireccionLocal,
   TelefonoLocal, DestinoFile, NombreFamilia, Fechas : string;

   Hoja: _WorkSheet;

   color: OleVariant;

   Fila: integer;

   Total: real;

   GeneroArchivo: Boolean;

begin

   FiltroArt     := '';
   FiltroFecha   := '';
   FiltroGrM     := '';
   FiltroSGr     := '';
   FiltroGrA     := '';
   FiltroTipo    := '';
   OrdenRpt      := '';
   FiltroFechaS2 := '';
   GroupByHist   := '';

   if rdb_actuales.Checked then begin

      OrdenRpt := ' group by d.id_articulo, d.fecha, a.nombre, gr.nombre, grm.nombre, sgr.nombre, u.abrev, grm.id_grupomayor, '
                + 'sgr.id_gmayor_art, gr.id_grupo, a.precio, a.impuesto2 '
                + ' order by nom_grupomayor, nom_subgrupo, nom_grupo, a.nombre';

      RptRebajeXVenta.fecha.Caption := RptRebajeXVenta.adoTable1DiaFiscal.AsString;

      chk_fecha.Checked := False;

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      FiltroFechaS2 := ' and m.fecha = ''' + DateToStr(date()) + ''' ';

   end;

   if rdb_hist.Checked then begin

      if not(chk_fecha.Checked) then begin

         ShowMessage('Debe seleccionar un rango de fechas');
         Exit;

      end;

      GroupByHist := ' group by d.id_articulo, m.fecha, a.nombre, gr.nombre, grm.nombre, sgr.nombre, u.abrev, '
                    +'grm.id_grupomayor, sgr.id_gmayor_art, gr.id_grupo, d.costounit, a.impuesto2 ';

      OrdenRpt    := ' order by fecha,nom_grupomayor, nom_subgrupo, nom_grupo, nombre';

   end;

   if chk_fecha.Checked then begin

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      FiltroFecha   := ' and m.fecha >=''' + DateToStr(Desde.DateTime) + ''' and m.fecha <=''' + DateToStr(hasta.DateTime) + ''' ';
      FiltroFechaS2 := ' and m.fecha >=''' + DateToStr(Desde.DateTime) + ''' and m.fecha <=''' + DateToStr(hasta.DateTime) + ''' ';

      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

      RptRebajeXVenta.fecha.Caption := 'Desde: ' + DateToStr(Desde.DateTime) + ' Hasta: ' + DateToStr(hasta.DateTime);

   end;

   if chk_articulo.Checked then

   if   articulo.Text <> ''
   then FiltroArt := ' and d.id_articulo = ' + IntToStr(articulo.KeyValue)
   else begin

      ShowMessage('Debe especificar un articulo');
      articulo.SetFocus;
      Exit;

   end;

   if chkgm.Checked then

   if   cbgm.Text <> ''
   then FiltroGrM := ' and grm.id_grupomayor = ' + IntToStr(cbgm.KeyValue)
   else begin

      ShowMessage('Debe especificar un grupo mayor');
      cbgm.SetFocus;
      Exit;

   end;

   if chksgm.Checked then

   if   cbsgm.Text <> ''
   then FiltroSGr := ' and sgr.id_gmayor_art = ' + IntToStr(cbsgm.KeyValue)
   else begin

      ShowMessage('Debe especificar un sub grupo de articulos');
      cbsgm.SetFocus;
      Exit;

   end;

   if chk_gra.Checked then

   if   cbga.Text <> ''
   then FiltroGrA := ' and gr.id_grupo = ' + IntToStr(cbga.KeyValue)
   else begin

      ShowMessage('Debe especificar un grupo de articulos');
      cbga.SetFocus;
      Exit;

   end;

   if   rdb_actuales.Checked
   then s := 'select d.fecha, d.id_articulo, a.nombre, sum(d.cantidad)*-1 as cant_rebaje, '
            +'gr.nombre as nom_grupo, grm.nombre as nom_grupomayor, sgr.nombre as nom_subgrupo, u.abrev, '
            +'grm.id_grupomayor, sgr.id_gmayor_art, gr.id_grupo, (((a.precio/(1+(a.impuesto2/100)))*0.19)+a.precio) as costounit '
            +'FROM detmovart_tmp d, articulo a, grupo_articulos gr, conversion_unid cu, unidad u, grupomayor grm, gmayor_art sgr '
            +'where d.id_articulo=a.id_articulo and a.id_grupo=gr.id_grupo and d.id_articulo=cu.id_articulo '
            +'and cu.id_unid_inventario=u.id_unidad and gr.id_grupomayor=grm.id_grupomayor '
            +'and gr.id_gmayor_art=sgr.id_gmayor_art '
            +FiltroTipo
            +FiltroFecha
            +FiltroArt
            +FiltroGrM
            +FiltroSGr
            +FiltroGrA
            +OrdenRpt;

   if   rdb_hist.Checked
   then s := 'select m.fecha, d.id_articulo, a.nombre, sum(d.cant) as cant_rebaje, '
            +'gr.nombre as nom_grupo, grm.nombre as nom_grupomayor, sgr.nombre as nom_subgrupo, u.abrev, '
            +'grm.id_grupomayor, sgr.id_gmayor_art, gr.id_grupo, (((d.costounit/(1+(a.impuesto2/100)))*0.19)+d.costounit) as costounit '
            +'FROM detmovart_hist d, movart_hist m, articulo a, grupo_articulos gr, '
            +'conversion_unid cu, unidad u, grupomayor grm, gmayor_art sgr '
            +'where d.id_articulo=a.id_articulo and a.id_grupo=gr.id_grupo and d.id_articulo=cu.id_articulo '
            +'and cu.id_unid_inventario=u.id_unidad and gr.id_grupomayor=grm.id_grupomayor '
            +'and gr.id_gmayor_art=sgr.id_gmayor_art and m.id_mov=d.id_mov and m.tipo=10 '
            +FiltroFecha
            +FiltroArt
            +FiltroGrM
            +FiltroSGr
            +FiltroGrA
            +GroupByHist
            +' UNION ALL '
            +'select m.fecha, d.id_articulo, a.nombre, sum(d.cant) as cant_rebaje, '
            +'gr.nombre as nom_grupo, grm.nombre as nom_grupomayor, sgr.nombre as nom_subgrupo, u.abrev, '
            +'grm.id_grupomayor, sgr.id_gmayor_art, gr.id_grupo, (((d.costounit/(1+(a.impuesto2/100)))*0.19)+d.costounit) as costounit '
            +'FROM detmovart d, movart m, articulo a, grupo_articulos gr, '
            +'conversion_unid cu, unidad u, grupomayor grm, gmayor_art sgr '
            +'where d.id_articulo=a.id_articulo and a.id_grupo=gr.id_grupo and d.id_articulo=cu.id_articulo '
            +'and cu.id_unid_inventario=u.id_unidad and gr.id_grupomayor=grm.id_grupomayor '
            +'and gr.id_gmayor_art=sgr.id_gmayor_art and m.id_mov=d.id_mov and m.tipo=10 '
            +FiltroFecha
            +FiltroArt
            +FiltroGrM
            +FiltroSGr
            +FiltroGrA
            +GroupByHist
            +OrdenRpt;

   s2 := 'select m.fecha, d.id_articulo, a.nombre, sum(d.cantidad) as total_consumo, gr.nombre as nom_grupo, '
        +'grm.nombre as nom_grupomayor, sgr.nombre as nom_subgrupo, u.abrev, '
        +'grm.id_grupomayor, sgr.id_gmayor_art, gr.id_grupo, (((d.costo/(1+(a.impuesto2/100)))*0.19)+d.costo) as costo '
        +'from consumo_directo m, detalle_consumo_directo d, articulo a, grupo_articulos gr, '
        +'conversion_unid cu, unidad u, grupomayor grm, gmayor_art sgr '
        +'where m.id_consumodirecto=d.id_consumodirecto and d.id_articulo=a.id_articulo and '
        +'a.id_grupo=gr.id_grupo and d.id_articulo=cu.id_articulo and cu.id_unid_inventario=u.id_unidad '
        +'and gr.id_grupomayor=grm.id_grupomayor and gr.id_gmayor_art=sgr.id_gmayor_art '
        +FiltroFechaS2
        +FiltroArt
        +FiltroGrM
        +FiltroSGr
        +FiltroGrA
        +' group by m.fecha, d.id_articulo, a.nombre, gr.nombre, grm.nombre, sgr.nombre, u.abrev, '
        +'grm.id_grupomayor, sgr.id_gmayor_art, gr.id_grupo, d.costo, a.impuesto2 '
        +' UNION ALL '
        +'select m.fecha, d.id_articulo, a.nombre, sum(d.cantidad) as total_consumo, gr.nombre as nom_grupo, '
        +'grm.nombre as nom_grupomayor, sgr.nombre as nom_subgrupo, u.abrev, '
        +'grm.id_grupomayor, sgr.id_gmayor_art, gr.id_grupo, (((d.costo/(1+(a.impuesto2/100)))*0.19)+d.costo) as costo '
        +'from consumo_directo_hist m, detalle_consumo_directo_hist d, articulo a, grupo_articulos gr, '
        +'conversion_unid cu, unidad u, grupomayor grm, gmayor_art sgr '
        +'where m.id_consumodirecto=d.id_consumodirecto and d.id_articulo=a.id_articulo and '
        +'a.id_grupo=gr.id_grupo and d.id_articulo=cu.id_articulo and cu.id_unid_inventario=u.id_unidad '
        +'and gr.id_grupomayor=grm.id_grupomayor and gr.id_gmayor_art=sgr.id_gmayor_art '
        +FiltroFechaS2
        +FiltroArt
        +FiltroGrM
        +FiltroSGr
        +FiltroGrA
        +' group by m.fecha, d.id_articulo, a.nombre, gr.nombre, grm.nombre, sgr.nombre, u.abrev, '
        +'grm.id_grupomayor, sgr.id_gmayor_art, gr.id_grupo, d.costo, a.impuesto2 ';

   ModuloBD.qSS5.close;
   ModuloBD.qSS5.SQL.Clear;
   ModuloBD.qSS5.SQL.Add('delete from RptRebajeVenta');
   ModuloBD.qSS5.ExecSQL;

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   ModuloBD.qSS5.close;
   ModuloBD.qSS5.SQL.Clear;
   ModuloBD.qSS5.SQL.Add(s);
   ModuloBD.qSS5.Open;

   while not(ModuloBD.qSS5.Eof) do begin

      if ModuloBD.qSS5.FieldByName('fecha').AsString <> '' then begin

         s := 'INSERT INTO RptRebajeVenta (FECHA, ID_ARTICULO, NOMBRE, cant_rebaje, NOM_GRUPO, NOM_GRUPOMAYOR, NOM_SUBGRUPO, ABREV, ID_GRUPOMAYOR,'
             +'ID_GMAYOR_ART, ID_GRUPO, cant_consumos, COSTO)  VALUES ('
             +'''' + ModuloBD.qSS5.FieldByName('fecha').AsString + ''','
             +ModuloBD.qSS5.FieldByName('id_articulo').AsString + ','
             +'''' + ModuloBD.qSS5.FieldByName('nombre').AsString + ''','
             +Format('%12.2f', [ModuloBD.qSS5.FieldByName('cant_rebaje').AsFloat]) + ','
             +'''' + ModuloBD.qSS5.FieldByName('nom_grupo').AsString + ''','
             +'''' + ModuloBD.qSS5.FieldByName('nom_grupomayor').AsString + ''','
             +'''' + ModuloBD.qSS5.FieldByName('nom_subgrupo').AsString + ''','
             +'''' + ModuloBD.qSS5.FieldByName('abrev').AsString + ''','
             +ModuloBD.qSS5.FieldByName('id_grupomayor').AsString + ','
             +ModuloBD.qSS5.FieldByName('id_gmayor_art').AsString + ','
             +ModuloBD.qSS5.FieldByName('id_grupo').AsString + ','
             +'0,'
             +Format('%12.2f', [ModuloBD.qSS5.FieldByName('costounit').AsFloat])
             +')';

         ModuloBD.qSS4.close;
         ModuloBD.qSS4.SQL.Clear;
         ModuloBD.qSS4.SQL.Add(s);
         ModuloBD.qSS4.ExecSQL;

      end;

      ModuloBD.qSS5.Next;

   end;

   ModuloBD.qSS5.close;
   ModuloBD.qSS5.SQL.Clear;
   ModuloBD.qSS5.SQL.Add(s2);
   ModuloBD.qSS5.Open;

   while not ModuloBD.qSS5.Eof do begin

      s := 'select fecha,id_articulo from RptRebajeVenta where fecha = ''' + ModuloBD.qSS5.FieldByName('fecha').AsString + ''' '
          +'and id_articulo='+ModuloBD.qSS5.FieldByName('id_articulo').AsString;

      ModuloBD.qSS4.close;
      ModuloBD.qSS4.SQL.Clear;
      ModuloBD.qSS4.SQL.Add(s);
      ModuloBD.qSS4.Open;

      if ModuloBD.qSS4.FieldByName('fecha').AsString = '' then begin

         s := 'INSERT INTO RptRebajeVenta (FECHA, ID_ARTICULO, NOMBRE, cant_rebaje, NOM_GRUPO, NOM_GRUPOMAYOR,'
             +'NOM_SUBGRUPO, ABREV, ID_GRUPOMAYOR, ID_GMAYOR_ART, ID_GRUPO, cant_consumos, COSTO)  VALUES ('
             +'''' + ModuloBD.qSS5.FieldByName('fecha').AsString + ''','
             +ModuloBD.qSS5.FieldByName('id_articulo').AsString + ','
             +'''' + ModuloBD.qSS5.FieldByName('nombre').AsString + ''','
             +'0,'
             +'''' + ModuloBD.qSS5.FieldByName('nom_grupo').AsString + ''','
             +'''' + ModuloBD.qSS5.FieldByName('nom_grupomayor').AsString + ''','
             +'''' + ModuloBD.qSS5.FieldByName('nom_subgrupo').AsString + ''','
             +'''' + ModuloBD.qSS5.FieldByName('abrev').AsString + ''','
             +ModuloBD.qSS5.FieldByName('id_grupomayor').AsString + ','
             +ModuloBD.qSS5.FieldByName('id_gmayor_art').AsString + ','
             +ModuloBD.qSS5.FieldByName('id_grupo').AsString + ','
             +Format('%12.2f', [ModuloBD.qSS5.FieldByName('total_consumo').AsFloat]) + ','
             +Format('%12.2f', [ModuloBD.qSS5.FieldByName('costo').AsFloat])
             +')';

         ModuloBD.qSS4.close;
         ModuloBD.qSS4.SQL.Clear;
         ModuloBD.qSS4.SQL.Add(s);
         ModuloBD.qSS4.ExecSQL;

      end
      else begin

         s := 'update RptRebajeVenta set cant_consumos='+Format('%12.2f', [ModuloBD.qSS5.FieldByName('total_consumo').AsFloat])
             +' where fecha = ''' + ModuloBD.qSS5.FieldByName('fecha').AsString + ''' '
             +' and id_articulo = ' + ModuloBD.qSS5.FieldByName('id_articulo').AsString;

         ModuloBD.qSS4.close;
         ModuloBD.qSS4.SQL.Clear;
         ModuloBD.qSS4.SQL.Add(s);
         ModuloBD.qSS4.ExecSQL;

      end;

      ModuloBD.qSS5.Next;

   end;

   s := 'select * from  RptRebajeVenta order by fecha, nom_grupomayor, nom_subgrupo, nom_grupo, nombre';

   RptRebajeXVenta.Query1.close;
   RptRebajeXVenta.Query1.SQL.Clear;
   RptRebajeXVenta.Query1.SQL.Add(s);
   RptRebajeXVenta.Query1.Open;

   if   RptRebajeXVenta.Query1.Eof
   then ShowMessage('No existen datos disponibles')
   else begin

      if chk_excel.Checked then begin

         s := 'select nombre, direccion,telefono from conf_sistema';
         PQueryADO(Q5, s, 'o', 'seleccionando datos del local');

         NombreLocal    := Q5.FieldByName('nombre').AsString;
         DireccionLocal := Q5.FieldByName('direccion').AsString;
         TelefonoLocal  := Q5.FieldByName('telefono').AsString;

         s := RptRebajeXVenta.Query1.SQL.Text;
         PQueryADO(Q5, s, 'o', '');

         FormatSettings.ShortDateFormat := 'yyyymmdd';
         Fechas := DateToStr(date);
         SaveDialog1.FileName := 'RebajesXVentasCD_' + Fechas + '.xls';

         if SaveDialog1.Execute then begin

            DestinoFile   := SaveDialog1.FileName;
            GeneroArchivo := True;

         end
         else GeneroArchivo := False;

         if GeneroArchivo then begin

            FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
            Fechas := DateToStr(Desde.DateTime) + ' al ' + DateToStr(hasta.DateTime);

            Excel.Connect;

            Excel.Workbooks.Add(NULL, 0);

            Excel.Visible[0] := False;

            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Rebaes X Venta y CD';

            Hoja.Cells.Item[1, 1] := NombreLocal;
            Hoja.Range['A1', 'B1'].MergeCells := True;
            Hoja.Range['A1', 'B1'].Font.Bold := True;
            Hoja.Range['A1', 'B1'].Font.color := clBlack;
            Hoja.Range['A1', 'B1'].Borders.color := clBlack;
            Hoja.Range['A1', 'B1'].Interior.color := clMoneyGreen; // clLime;

            Hoja.Cells.Item[2, 1] := 'Dirección: ' + DireccionLocal;
            Hoja.Range['A2', 'B2'].MergeCells := True;
            Hoja.Range['A2', 'B2'].Font.Bold := True;
            Hoja.Range['A2', 'B2'].Font.color := clBlack;
            Hoja.Range['A2', 'B2'].Borders.color := clBlack;
            Hoja.Range['A2', 'B2'].Interior.color := clMoneyGreen;

            Hoja.Cells.Item[3, 1] := 'Telefono: ' + TelefonoLocal;
            Hoja.Range['A3', 'B3'].MergeCells := True;
            Hoja.Range['A3', 'B3'].Font.Bold := True;
            Hoja.Range['A3', 'B3'].Font.color := clBlack;
            Hoja.Range['A3', 'B3'].Borders.color := clBlack;
            Hoja.Range['A3', 'B3'].Interior.color := clMoneyGreen;

            Hoja.Cells.Item[4, 1] := 'Fechas: ' + Fechas;
            Hoja.Range['A4', 'B4'].MergeCells := True;
            Hoja.Range['A4', 'B4'].Font.Bold := True;
            Hoja.Range['A4', 'B4'].Font.color := clBlack;
            Hoja.Range['A4', 'B4'].Borders.color := clBlack;
            Hoja.Range['A4', 'B4'].Interior.color := clMoneyGreen;

            // TITULO DEL REPORTE
            Hoja.Cells.Item[6, 1] := 'REBAJES POR VENTAS Y CONSUMOS DIRECTOS';
            Hoja.Range['A6', 'J6'].Font.Bold := True;
            Hoja.Range['A6', 'J6'].Font.color := clBlack;
            Hoja.Range['A6', 'J6'].MergeCells := True;
            Hoja.Range['A6', 'J6'].Borders.color := clBlack;
            Hoja.Range['A6', 'J6'].Interior.color := clMoneyGreen;
            Hoja.Range['A6', 'J6'].HorizontalAlignment := xlCenter;

            // ENCABEZADOS DE LOS DATOS
            Hoja.Cells.Item[7, 1] := 'GRUPO MAYOR';
            Hoja.Range['A7', 'A7'].Font.Bold := True;
            Hoja.Range['A7', 'A7'].Font.color := clBlack;
            Hoja.Range['A7', 'A7'].Borders.color := clBlack;
            Hoja.Range['A7', 'A7'].Interior.color := clMoneyGreen;
            Hoja.Range['A7', 'A7'].HorizontalAlignment := xlCenter;
            Hoja.Range['A7', 'A7'].WrapText := True;

            Hoja.Cells.Item[7, 2] := 'SUBGRUPO MAYOR';
            Hoja.Range['B7', 'B7'].Font.Bold := True;
            Hoja.Range['B7', 'B7'].Font.color := clBlack;
            Hoja.Range['B7', 'B7'].Borders.color := clBlack;
            Hoja.Range['B7', 'B7'].Interior.color := clMoneyGreen;
            Hoja.Range['B7', 'B7'].HorizontalAlignment := xlCenter;
            Hoja.Range['B7', 'B7'].WrapText := True;

            Hoja.Cells.Item[7, 3] := 'GRUPO ARTICULOS';
            Hoja.Range['C7', 'C7'].Font.Bold := True;
            Hoja.Range['C7', 'C7'].Font.color := clBlack;
            Hoja.Range['C7', 'C7'].Borders.color := clBlack;
            Hoja.Range['C7', 'C7'].Interior.color := clMoneyGreen;
            Hoja.Range['C7', 'C7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 4] := 'FECHA';
            Hoja.Range['D7', 'D7'].Font.Bold := True;
            Hoja.Range['D7', 'D7'].Font.color := clBlack;
            Hoja.Range['D7', 'D7'].Borders.color := clBlack;
            Hoja.Range['D7', 'D7'].Interior.color := clMoneyGreen;
            Hoja.Range['D7', 'D7'].HorizontalAlignment := xlCenter;
            Hoja.Range['D7', 'D7'].WrapText := True;

            Hoja.Cells.Item[7, 5] := 'CODIGO ARTICULO';
            Hoja.Range['E7', 'E7'].Font.Bold := True;
            Hoja.Range['E7', 'E7'].Font.color := clBlack;
            Hoja.Range['E7', 'E7'].Borders.color := clBlack;
            Hoja.Range['E7', 'E7'].Interior.color := clMoneyGreen;
            Hoja.Range['E7', 'E7'].HorizontalAlignment := xlCenter;
            Hoja.Range['E7', 'E7'].WrapText := True;

            Hoja.Cells.Item[7, 6] := 'NOMBRE ARTICULO';
            Hoja.Range['F7', 'F7'].Font.Bold := True;
            Hoja.Range['F7', 'F7'].Font.color := clBlack;
            Hoja.Range['F7', 'F7'].Borders.color := clBlack;
            Hoja.Range['F7', 'F7'].Interior.color := clMoneyGreen;
            Hoja.Range['F7', 'F7'].HorizontalAlignment := xlCenter;
            Hoja.Range['F7', 'F7'].WrapText := True;

            Hoja.Cells.Item[7, 7] := 'UNIDAD';
            Hoja.Range['G7', 'G7'].Font.Bold := True;
            Hoja.Range['G7', 'G7'].Font.color := clBlack;
            Hoja.Range['G7', 'G7'].Borders.color := clBlack;
            Hoja.Range['G7', 'G7'].Interior.color := clMoneyGreen;
            Hoja.Range['G7', 'G7'].HorizontalAlignment := xlCenter;
            Hoja.Range['G7', 'G7'].WrapText := True;

            Hoja.Cells.Item[7, 8] := 'REBAJE X RECETA';
            Hoja.Range['H7', 'H7'].Font.Bold := True;
            Hoja.Range['H7', 'H7'].Font.color := clBlack;
            Hoja.Range['H7', 'H7'].Borders.color := clBlack;
            Hoja.Range['H7', 'H7'].Interior.color := clMoneyGreen;
            Hoja.Range['H7', 'H7'].HorizontalAlignment := xlCenter;
            Hoja.Range['H7', 'H7'].WrapText := True;

            Hoja.Cells.Item[7, 9] := 'CONSUMO DIRECTO';
            Hoja.Range['I7', 'I7'].Font.Bold := True;
            Hoja.Range['I7', 'I7'].Font.color := clBlack;
            Hoja.Range['I7', 'I7'].Borders.color := clBlack;
            Hoja.Range['I7', 'I7'].Interior.color := clMoneyGreen;
            Hoja.Range['I7', 'I7'].HorizontalAlignment := xlCenter;
            Hoja.Range['I7', 'I7'].WrapText := True;

            Hoja.Cells.Item[7, 10] := 'TOTAL';
            Hoja.Range['J7', 'J7'].Font.Bold := True;
            Hoja.Range['J7', 'J7'].Font.color := clBlack;
            Hoja.Range['J7', 'J7'].Borders.color := clBlack;
            Hoja.Range['J7', 'J7'].Interior.color := clMoneyGreen;
            Hoja.Range['J7', 'J7'].HorizontalAlignment := xlCenter;
            Hoja.Range['J7', 'J7'].WrapText := True;

            // Determinamos los anchos de columnas
            Hoja.Range['A1', 'A1'].ColumnWidth := 20; { 1 }
            Hoja.Range['B1', 'B1'].ColumnWidth := 20; { 2 }
            Hoja.Range['C1', 'C1'].ColumnWidth := 25; { 3 }
            Hoja.Range['D1', 'D1'].ColumnWidth := 10; { 4 }
            Hoja.Range['E1', 'E1'].ColumnWidth := 10; { 5 }
            Hoja.Range['F1', 'F1'].ColumnWidth := 25; { 6 }
            Hoja.Range['G1', 'G1'].ColumnWidth := 10; { 7 }
            Hoja.Range['H1', 'H1'].ColumnWidth := 12; { 5 }
            Hoja.Range['I1', 'I1'].ColumnWidth := 12; { 6 }
            Hoja.Range['J1', 'J1'].ColumnWidth := 12; { 7 }

            Fila := 8;

            while not(Q5.Eof) do begin

               if   (Fila mod 2) = 0
               then color := clWhite
               else color := clSilver;

               Total := Q5.FieldByName('cant_rebaje').AsFloat + Q5.FieldByName('cant_consumos').AsFloat;

               Hoja.Cells.Item[Fila, 1] := Q5.FieldByName('nom_grupomayor').AsString;
               Hoja.Range['A' + IntToStr(Fila), 'A' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 2] := Q5.FieldByName('nom_subgrupo').AsString;
               Hoja.Range['B' + IntToStr(Fila), 'B' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 3] := Q5.FieldByName('nom_grupo').AsString;
               Hoja.Range['C' + IntToStr(Fila), 'C' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 4] := Q5.FieldByName('fecha').AsString;
               Hoja.Range['D' + IntToStr(Fila), 'D' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 5] := Q5.FieldByName('id_articulo').AsString;
               Hoja.Range['E' + IntToStr(Fila), 'E' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 6] := Q5.FieldByName('nombre').AsString;
               Hoja.Range['F' + IntToStr(Fila), 'F' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 7] := Q5.FieldByName('abrev').AsString;
               Hoja.Range['G' + IntToStr(Fila), 'G' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 8] := Q5.FieldByName('cant_rebaje').AsString;
               Hoja.Range['H' + IntToStr(Fila), 'H' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 9] := Q5.FieldByName('cant_consumos').AsString;
               Hoja.Range['I' + IntToStr(Fila), 'I' + IntToStr(Fila)].Interior.color := color;

               Hoja.Cells.Item[Fila, 10] := Format('%12.2f', [Total]);
               Hoja.Range['J' + IntToStr(Fila), 'J' + IntToStr(Fila)].Interior.color := color;

               Q5.Next;

               Fila := Fila + 1;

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

      RptRebajeXVenta.qr.Preview;

   end;

end;

procedure TFrmFiltroVentaXReceta.hastaExit(Sender: TObject);
var

  fecha1, fecha2: string;
  dia1, dia2: TDateTime;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   fecha1 := DateToStr(Desde.DateTime);
   fecha2 := DateToStr(hasta.DateTime);
   dia1   := EncodeDate(strtoint(copy(fecha1, 1, 4)),
                        strtoint(copy(fecha1, 6, 2)),
                        strtoint(copy(fecha1, 9, 2)));

   dia2   := EncodeDate(strtoint(copy(fecha2, 1, 4)),
                        strtoint(copy(fecha2, 6, 2)),
                        strtoint(copy(fecha2, 9, 2)));

   if dia2 < dia1 then begin

      ShowMessage('La segunda fecha debe ser mayor que la primera');
      hasta.SetFocus;

   end;

end;

procedure TFrmFiltroVentaXReceta.chk_articuloClick(Sender: TObject);
begin
  if not(chk_articulo.Checked) then
    articulo.KeyValue := -1;
end;

procedure TFrmFiltroVentaXReceta.chkgmClick(Sender: TObject);
begin
  if not(chkgm.Checked) then
    cbgm.KeyValue := -1;
end;

procedure TFrmFiltroVentaXReceta.chksgmClick(Sender: TObject);
begin
  if not(chksgm.Checked) then
    cbsgm.KeyValue := -1;
end;

procedure TFrmFiltroVentaXReceta.chk_graClick(Sender: TObject);
begin
  if not(chk_gra.Checked) then
    cbga.KeyValue := -1;
end;

end.
