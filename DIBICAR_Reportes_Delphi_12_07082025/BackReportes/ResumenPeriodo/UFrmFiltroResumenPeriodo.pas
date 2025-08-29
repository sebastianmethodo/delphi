unit UFrmFiltroResumenPeriodo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.ExtCtrls,
  Vcl.OleServer, ExcelXP, Data.DB, Bde.DBTables, shared;

type
  TFrmFiltroResumenPeriodo = class(TForm)
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    Q1: TQuery;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Panel3: TPanel;
    Label5: TLabel;
    chk_periodo: TCheckBox;
    Button2: TButton;
    Button1: TButton;
    DataSource1: TDataSource;
    Query1: TQuery;
    cbx_periodo: TDBLookupComboBox;
    chk_periodoactual: TCheckBox;
    Panel1: TPanel;
    chkarticulo: TCheckBox;
    cbarticulo: TDBLookupComboBox;
    Qarticulo: TQuery;
    Darticulo: TDataSource;
    Qprov: TQuery;
    Dprov: TDataSource;
    Label1: TLabel;
    Panel4: TPanel;
    Label2: TLabel;
    chkProveedor: TCheckBox;
    cbProveedor: TDBLookupComboBox;
    Q2: TQuery;
    Q3: TQuery;
    Q4: TQuery;
    Q5: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
    procedure chkarticuloClick(Sender: TObject);
    procedure chkProveedorClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    function DevuelveAbreviacion(id_articulo:integer):string;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroResumenPeriodo: TFrmFiltroResumenPeriodo;

implementation

{$R *.dfm}

uses UFrmRptResumenPeriodo;


function TFrmFiltroResumenPeriodo.DevuelveAbreviacion(id_articulo:integer):string;
var
  s:string;
begin
    s:='select u.abrev from conversion_unid c, unidad u '
        +'where c.ID_UNID_COMPRA=u.ID_UNIDAD and id_articulo='+IntToStr(id_articulo);
    PQuery(Q4,s,'o','');
    if Q4.FieldByName('abrev').AsString = '' then
       DevuelveAbreviacion:='N/D'
    else
       DevuelveAbreviacion:=Q4.FieldByName('abrev').AsString;
end;

procedure TFrmFiltroResumenPeriodo.Button1Click(Sender: TObject);
var
  s:string;
  FiltroPeriodo,FiltroArticulo:string;
  FiltroProveedor:string;
  NombreUnidad,ConsumoDirecto:string;
  TotalCosto:real;
  IdPeriodoIni,IdPeriodoFin:integer;
  IdMovDesde,IdMovHasta:integer;
  TotalTransfer:real;
  IdMov,RebajeXReceta:string;

  {Variables para Exportacion}
  Hoja:_WorkSheet;
  color:OleVariant;
  NombreLocal,DireccionLocal,TelefonoLocal:string;
  Fila:integer;
  DestinoFile,NombreFamilia,Fechas:string;
  s_excel:string;
  GeneroArchivo:Boolean;
  {-}
begin
    FiltroPeriodo:='';
    FiltroArticulo:='';
    FiltroProveedor:='';

    Application.CreateForm(TFrmRptResumenPeriodo,FrmRptResumenPeriodo);

    if chk_periodo.Checked then begin
       if cbx_periodo.Text = '' then begin
           ShowMessage('Debe especificar el periodo a consultar');
           Exit;
       end;
       FiltroPeriodo:='  and r.id_periodo='+IntToStr(cbx_periodo.KeyValue);
       FrmRptResumenPeriodo.CaptionPeriodo.Caption:=cbx_periodo.Text;
    end;


    if chkarticulo.Checked then begin
       if cbarticulo.Text = '' then begin
           ShowMessage('Debe especificar el nombre del artículo');
           Exit;
       end;
       FiltroArticulo:=' and r.id_articulo='+IntToStr(cbarticulo.KeyValue);
    end;

    if chkproveedor.Checked then begin
       if cbproveedor.Text = '' then begin
           ShowMessage('Debe especificar el nombre del proveedor');
           Exit;
       end;
       FrmRptResumenPeriodo.CaptionProveedor.Caption:=cbproveedor.Text;
    end;


    s:='delete from rptresumenperiodo';
    PQuery(Q2,s,'e','');

    s:='select r.id_articulo, r.sinicial, r.scompras, r.sfinal, r.costo, '
        +'r.consumo_directo, a.nombre, r.sventas '
        +'from rptstockper r, articulo a '
        +'where r.id_articulo=a.id_articulo '
        +FiltroPeriodo
        +FiltroArticulo;
    PQuery(Q2,s,'o','');
    while Not(Q2.Eof) do begin
        ConsumoDirecto:=Q2.FieldByName('consumo_directo').AsString;
        if ConsumoDirecto = '' then
          ConsumoDirecto:='0';

        RebajeXReceta:=Q2.FieldByName('sventas').AsString;
        if RebajeXReceta = '' then
          RebajeXReceta:='0';


        TotalCosto:=Q2.FieldByName('sfinal').AsFloat*Q2.FieldByName('costo').AsFloat;


        NombreUnidad:=DevuelveAbreviacion(Q2.FieldByName('id_articulo').AsInteger);
        s:='insert into rptresumenperiodo (id_articulo,nombre,unidad,sinicial,scompras,'
            +'consumo_directo,sfinal,costo,costo_stock_final,rebaje_receta) values ('
            +Q2.FieldByName('id_articulo').AsString+','
            +'"'+Q2.FieldByName('nombre').AsString+'",'
            +'"'+NombreUnidad+'",'
            +Q2.FieldByName('sinicial').AsString+','
            +Q2.FieldByName('scompras').AsString+','
            +ConsumoDirecto+','
            +Q2.FieldByName('sfinal').AsString+','
            +Q2.FieldByName('costo').AsString+','
            +FloatToStr(TotalCosto)+','
            +RebajeXReceta+')';
        PQuery(Q3,s,'e','');

        Q2.Next;
    end;

    s:='select r.id_articulo, r.abrev, r.inv_inicial, r.produccion, r.consumos, r.inv_final, '
        +'r.costo, a.nombre, r.uso_ideal_receta '
        +'from rptprodper r, articulo a '
        +'where r.id_articulo=a.id_articulo '
        +FiltroPeriodo
        +FiltroArticulo;
    PQuery(Q2,s,'o','');
    while Not(Q2.Eof) do begin
        ConsumoDirecto:=Q2.FieldByName('consumos').AsString;
        if ConsumoDirecto = '' then
          ConsumoDirecto:='0';

        RebajeXReceta:=Q2.FieldByName('uso_ideal_receta').AsString;
        if RebajeXReceta = '' then
          RebajeXReceta:='0';

        TotalCosto:=Q2.FieldByName('inv_final').AsFloat*Q2.FieldByName('costo').AsFloat;

        s:='insert into rptresumenperiodo (id_articulo,nombre,unidad,sinicial,produccion,'
            +'consumo_directo,sfinal,costo,costo_stock_final,rebaje_receta) values ('
            +Q2.FieldByName('id_articulo').AsString+','
            +'"'+Q2.FieldByName('nombre').AsString+'",'
            +'"'+Q2.FieldByName('abrev').AsString+'",'
            +Q2.FieldByName('inv_inicial').AsString+','
            +Q2.FieldByName('produccion').AsString+','
            +ConsumoDirecto+','
            +Q2.FieldByName('inv_final').AsString+','
            +Q2.FieldByName('costo').AsString+','
            +FloatToStr(TotalCosto)+','
            +RebajeXReceta+')';
        PQuery(Q3,s,'e','');

        Q2.Next;
    end;

    IdPeriodoIni:=cbx_periodo.KeyValue-1;
    IdPeriodoFin:=cbx_periodo.KeyValue;

    s:='select id_mov from periodo where id_periodo='+IntToStr(IdPeriodoIni);
    PQuery(Q2,s,'o','');
    IdMovDesde:=Q2.FieldByName('id_mov').AsInteger;

    s:='select id_mov from periodo where id_periodo='+IntToStr(IdPeriodoFin);
    PQuery(Q2,s,'o','');
    IdMovHasta:=Q2.FieldByName('id_mov').AsInteger;

    s:='select id_mov from transferenciahist where id_mov>'+IntToStr(IdMovDesde)
        +' and id_mov<='+IntToStr(IdMovHasta)
        +' and id_bdestino<>2';
    PQuery(Q2,s,'o','');
    IdMov:='(0,';
    while Not(Q2.Eof) do begin
      IdMov:=IdMov + Q2.FieldByName('id_mov').AsString + ',';

      Q2.Next;
    end;
    IdMov:=Copy(IdMov,1,length(IdMov)-1)+') ';

    s:='select id_articulo, sum(cant) as total from detmovart where id_mov in '+IdMov
          +' and mov=1 group by id_articulo '
          +' UNION ALL '
          +'select id_articulo, sum(cant) as total from detmovart_hist where id_mov in '+IdMov
          +' and mov=1 group by id_articulo ';
    PQuery(Q2,s,'o','');
    while Not(Q2.Eof) do begin
      TotalTransfer:=Q2.FieldByName('total').AsFloat;
      s:='update rptresumenperiodo set transfer_in='+Format('%12.2f', [TotalTransfer])
          +', transfer_out='+Format('%12.2f', [TotalTransfer])
          +' where id_articulo='+Q2.FieldByName('id_articulo').AsString;
      PQuery(Q3,s,'e','');

      Q2.Next;
    end;

    if chkproveedor.Checked then begin
       s:='select r.id_articulo,r.nombre,r.unidad,r.sinicial,r.scompras,r.rebaje_receta,'
            +'r.consumo_directo,r.produccion,r.mermas,r.transfer_in,r.transfer_out,r.sfinal,'
            +'r.costo,r.costo_stock_final '
            +'from rptresumenperiodo r, artprov a where a.id_proveedor='+IntToStr(cbproveedor.KeyValue)
            +' and r.id_articulo=a.id_articulo '
            +'order by r.nombre';
    end
    else begin
          s:='select id_articulo,nombre,unidad,sinicial,scompras,rebaje_receta,'
                +'consumo_directo,produccion,mermas,transfer_in,transfer_out,sfinal,'
                +'costo,costo_stock_final '
                +'from rptresumenperiodo '
                +'order by nombre';
    end;

    FrmRptResumenPeriodo.qResumen.SQL.Clear;
    FrmRptResumenPeriodo.qResumen.SQL.Add(s);
    FrmRptResumenPeriodo.qResumen.Open;
    if FrmRptResumenPeriodo.qResumen.Eof then
        ShowMessage('No existen datos para mostrar')
    else begin
          if chk_excel.Checked then begin
              s:='select nombre, direccion,telefono from conf_sistema';
              PQuery(Q3,s,'o','seleccionando datos del local');
              NombreLocal:=Q3.fieldbyname('nombre').asstring;
              DireccionLocal:=Q3.fieldbyname('direccion').asstring;
              TelefonoLocal:=Q3.fieldbyname('telefono').asstring;

              s:=FrmRptResumenPeriodo.qResumen.SQL.Text;
              PQuery(Q3,s,'o','');

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              Fechas:=DatetoStr(Date);
              SaveDialog1.FileName:='Resumen_Cierre_Periodo'+Fechas+'.xls';
              if SaveDialog1.Execute then begin
                DestinoFile:=SaveDialog1.FileName;
                GeneroArchivo:=True;
              end
              else
                 GeneroArchivo:=False;

              if GeneroArchivo then begin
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
                  Hoja.Name := 'Resumen Cierre de Periodo';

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

                  Hoja.Cells.Item[4, 1] := 'Fecha: '+DatetoStr(Date);
                  Hoja.Range['A4','B4'].MergeCells := True;
                  Hoja.Range['A4','B4'].Font.Bold := True;
                  Hoja.Range['A4','B4'].Font.Color := clBlack;
                  Hoja.Range['A4','B4'].Borders.Color := clBlack;
                  Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

                  //TITULO DEL REPORTE
                  Hoja.Cells.Item[6, 1] := 'RESUMEN CIERRE DE PERIODO';
                  Hoja.Range['A6','N6'].Font.Bold := True;
                  Hoja.Range['A6','N6'].Font.Color := clBlack;
                  Hoja.Range['A6','N6'].MergeCells := True;
                  Hoja.Range['A6','N6'].Borders.Color := clBlack;
                  Hoja.Range['A6','N6'].Interior.Color := clMoneyGreen;
                  Hoja.Range['A6','N6'].HorizontalAlignment := xlCenter;

                  //ENCABEZADOS DE LOS DATOS
                  Hoja.Cells.Item[7, 1] := 'CODIGO ARTICULO';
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

                  Hoja.Cells.Item[7, 3] := 'UNIDAD';
                  Hoja.Range['C7','C7'].Font.Bold := True;
                  Hoja.Range['C7','C7'].Font.Color := clBlack;
                  Hoja.Range['C7','C7'].Borders.Color := clBlack;
                  Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

                  Hoja.Cells.Item[7, 4] := 'STOCK INICIAL';
                  Hoja.Range['D7','D7'].Font.Bold := True;
                  Hoja.Range['D7','D7'].Font.Color := clBlack;
                  Hoja.Range['D7','D7'].Borders.Color := clBlack;
                  Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['D7','D7'].WrapText := True;

                  Hoja.Cells.Item[7, 5] := 'COSTO';
                  Hoja.Range['E7','E7'].Font.Bold := True;
                  Hoja.Range['E7','E7'].Font.Color := clBlack;
                  Hoja.Range['E7','E7'].Borders.Color := clBlack;
                  Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['E7','E7'].WrapText := True;

                  Hoja.Cells.Item[7, 6] := 'COMPRAS';
                  Hoja.Range['F7','F7'].Font.Bold := True;
                  Hoja.Range['F7','F7'].Font.Color := clBlack;
                  Hoja.Range['F7','F7'].Borders.Color := clBlack;
                  Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['F7','F7'].WrapText := True;

                  Hoja.Cells.Item[7, 7] := 'TRANSFER. ENTRADAS';
                  Hoja.Range['G7','G7'].Font.Bold := True;
                  Hoja.Range['G7','G7'].Font.Color := clBlack;
                  Hoja.Range['G7','G7'].Borders.Color := clBlack;
                  Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['G7','G7'].WrapText := True;

                  Hoja.Cells.Item[7, 8] := 'TRANSFER. SALIDAS';
                  Hoja.Range['H7','H7'].Font.Bold := True;
                  Hoja.Range['H7','H7'].Font.Color := clBlack;
                  Hoja.Range['H7','H7'].Borders.Color := clBlack;
                  Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['H7','H7'].WrapText := True;

                  Hoja.Cells.Item[7, 9] := 'REBAJE RECETAS';
                  Hoja.Range['I7','I7'].Font.Bold := True;
                  Hoja.Range['I7','I7'].Font.Color := clBlack;
                  Hoja.Range['I7','I7'].Borders.Color := clBlack;
                  Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['I7','I7'].WrapText := True;

                  Hoja.Cells.Item[7, 10] := 'CONSUMO DIRECTO';
                  Hoja.Range['J7','J7'].Font.Bold := True;
                  Hoja.Range['J7','J7'].Font.Color := clBlack;
                  Hoja.Range['J7','J7'].Borders.Color := clBlack;
                  Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['J7','J7'].WrapText := True;

                  Hoja.Cells.Item[7, 11] := 'PRODUCCION';
                  Hoja.Range['K7','K7'].Font.Bold := True;
                  Hoja.Range['K7','K7'].Font.Color := clBlack;
                  Hoja.Range['K7','K7'].Borders.Color := clBlack;
                  Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['K7','K7'].WrapText := True;

                  Hoja.Cells.Item[7, 12] := 'MERMAS';
                  Hoja.Range['L7','L7'].Font.Bold := True;
                  Hoja.Range['L7','L7'].Font.Color := clBlack;
                  Hoja.Range['L7','L7'].Borders.Color := clBlack;
                  Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['L7','L7'].WrapText := True;

                  Hoja.Cells.Item[7, 13] := 'STOCK FINAL';
                  Hoja.Range['M7','M7'].Font.Bold := True;
                  Hoja.Range['M7','M7'].Font.Color := clBlack;
                  Hoja.Range['M7','M7'].Borders.Color := clBlack;
                  Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['M7','M7'].WrapText := True;

                  Hoja.Cells.Item[7, 14] := 'COSTO STOCK FINAL';
                  Hoja.Range['N7','N7'].Font.Bold := True;
                  Hoja.Range['N7','N7'].Font.Color := clBlack;
                  Hoja.Range['N7','N7'].Borders.Color := clBlack;
                  Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
                  Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
                  Hoja.Range['N7','N7'].WrapText := True;

                  //Determinamos los anchos de columnas
                  Hoja.Range['A1','A1'].ColumnWidth:= 9;  {1}
                  Hoja.Range['B1','B1'].ColumnWidth:= 45; {2}
                  Hoja.Range['C1','C1'].ColumnWidth:= 10; {3}
                  Hoja.Range['D1','D1'].ColumnWidth:= 12; {4}
                  Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
                  Hoja.Range['F1','F1'].ColumnWidth:= 12; {6}
                  Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
                  Hoja.Range['H1','H1'].ColumnWidth:= 14; {8}
                  Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
                  Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                  Hoja.Range['K1','K1'].ColumnWidth:= 13; {11}
                  Hoja.Range['L1','L1'].ColumnWidth:= 12; {12}
                  Hoja.Range['M1','M1'].ColumnWidth:= 12; {13}
                  Hoja.Range['N1','N1'].ColumnWidth:= 12; {14}

                  Fila:=8;
                  while Not(Q3.Eof) do begin
                     if (fila mod 2)=0 then
                        color:=clWhite
                     else
                        color:=clSilver;


                     Hoja.Cells.Item[fila, 1] := Q3.FieldByName('id_articulo').AsString;
                     Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 2] := Q3.FieldByName('nombre').AsString;
                     Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 3] := Q3.FieldByName('unidad').AsString;
                     Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 4] := Q3.FieldByName('sinicial').AsString;
                     Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 5] := Q3.FieldByName('costo').AsString;
                     Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 6] := Q3.FieldByName('scompras').AsString;
                     Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 7] := Q3.FieldByName('transfer_in').AsString;
                     Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 8] := Q3.FieldByName('transfer_out').AsString;
                     Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 9] := Q3.FieldByName('rebaje_receta').AsString;
                     Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 10] := Q3.FieldByName('consumo_directo').AsString;
                     Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 11] := Q3.FieldByName('produccion').AsString;
                     Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 12] := Q3.FieldByName('mermas').AsString;
                     Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 13] := Q3.FieldByName('sfinal').AsString;
                     Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                     Hoja.Cells.Item[fila, 14] := Q3.FieldByName('costo_stock_final').AsString;
                     Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;


                     Q3.Next;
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
          FrmRptResumenPeriodo.resumenCP.Preview;

    end;

end;

procedure TFrmFiltroResumenPeriodo.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroResumenPeriodo.chkarticuloClick(Sender: TObject);
begin
  if chkarticulo.Checked then
     cbarticulo.Enabled:=True
  else
     cbarticulo.Enabled:=False;
end;

procedure TFrmFiltroResumenPeriodo.chkProveedorClick(Sender: TObject);
begin
  if chkproveedor.Checked then
      cbproveedor.Enabled:=True
  else
      cbproveedor.Enabled:=False;
end;


procedure TFrmFiltroResumenPeriodo.chk_periodoClick(Sender: TObject);
begin
  if chk_periodo.Checked then begin
      cbx_periodo.Enabled:=True;
      chk_periodoactual.Enabled:=True;
  end
  else begin
      cbx_periodo.Enabled:=False;
      chk_periodoactual.Enabled:=False;
      chk_periodoactual.Checked:=False;

  end
end;

end.
