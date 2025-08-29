unit UFrmControlStock;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, Shared,
  Vcl.OleServer, ExcelXP, Vcl.DBCtrls, Data.DB, Data.Win.ADODB, QuickRpt,
  Excel2000;

type
  TFrmControlStockHistoria = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    Button2: TButton;
    Button1: TButton;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    qSS: TADOQuery;
    qBodega: TADOQuery;
    DS_Bodega: TDataSource;
    Panel2: TPanel;
    cbx_bodega: TDBLookupComboBox;
    chk_bodega: TCheckBox;
    qArticulo: TADOQuery;
    DS_Articulo: TDataSource;
    Panel1: TPanel;
    cbx_articulo: TDBLookupComboBox;
    chk_articulo: TCheckBox;
    GroupBox1: TGroupBox;
    rd_actual: TRadioButton;
    rd_historico: TRadioButton;
    GroupBox2: TGroupBox;
    rdb_nombre: TRadioButton;
    rdb_codigo: TRadioButton;
    Panel4: TPanel;
    cbx_grupo: TDBLookupComboBox;
    chk_grupo: TCheckBox;
    ds_GrupoArticulo: TDataSource;
    qGrupoArticulo: TADOQuery;
    procedure FormCreate(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rd_actualClick(Sender: TObject);
    procedure rd_historicoClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmControlStockHistoria: TFrmControlStockHistoria;
  DiaActual:string;

implementation

uses DmBD, UFrmRptControlStockHistoria,UFrmFirma;

{$R *.dfm}

procedure TFrmControlStockHistoria.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFechas:string;
  FiltroArticulo,FiltroBodega:string;
  Orden:string;
  FiltroCaption:string;
  SNewInvFinal,SFinal,CantNC,RebajeVenta:real;
  InvInicialAnterior:real;
  FiltroGrupo:string;
  BorraDia:boolean;

   {Variables para Exportacion}
    Hoja:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    id_bodega,Fila:integer;
    DestinoFile,NombreFamilia,Fechas:string;
    Total:real;
    GeneroArchivo:Boolean;
    s_excel:string;
   {-}
begin
  FiltroFechas:='';
  FiltroArticulo:='';
  FiltroBodega:='';
  Orden:='';
  FiltroCaption:='';
  FiltroGrupo:='';

  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if chk_fecha.Checked then begin
    FiltroFechas:=' and r.fecha>='''+DateToStr(Desde.DateTime)+''' and r.fecha<='''+DateToStr(Hasta.DateTime)+''' ';

    FrmRptControlStockHistoria.fecha.Caption:='Desde: '+DateToStr(Desde.DateTime)+' hasta: '+DateToStr(Hasta.DateTime);
  end;

  if chk_bodega.Checked then begin
    if cbx_bodega.Text = '' then begin
      ShowMessage('Debe seleccionar una Bodega');
      Exit;
    end;

    FiltroCaption:='Bodega: '+cbx_bodega.Text;
    FiltroBodega:=' and r.id_bodega='+IntToStr(cbx_bodega.KeyValue);
  end;


  if chk_articulo.Checked then begin
    if cbx_articulo.Text = '' then begin
      ShowMessage('Debe seleccionar una Artículo');
      Exit;
    end;

    FiltroCaption:=FiltroCaption + ' Articulo: '+cbx_articulo.Text;
    FiltroArticulo:=' and r.id_articulo='+IntToStr(cbx_articulo.KeyValue);
  end;

  if chk_grupo.Checked then begin
    if cbx_grupo.Text = '' then begin
      ShowMessage('Debe seleccionar el grupo artículos');
      Exit;
    end;

    FiltroCaption:=FiltroCaption + ' Grupo Articulo: '+cbx_grupo.Text;
    FiltroGrupo:=' and g.id_grupo='+IntToStr(cbx_grupo.KeyValue);
  end;

  FrmRptControlStockHistoria.filtro.Caption:=FiltroCaption;
  if rdb_nombre.Checked then
    Orden:=' order by r.id_bodega, r.nombre_articulo';

  if rdb_codigo.Checked then
    Orden:=' order by r.id_bodega, r.id_articulo';

  if rd_historico.Checked then begin
    s:='select r.id_bodega, r.nombre_bodega, r.id_articulo, r.nombre_articulo, r.nombre_unidad, r.inventario_inicial, r.compras,'
          +'r.transfer_in, r.transfer_out, r.rebaje_venta, r.rebaje_consumos_directos, r.mermas, r.stock_final, r.costo_al_cierre,'
          +'r.fecha, r.nota_credito, r.ajuste_bodega, r.produccion_altas, r.produccion_bajas, r.rebaje_eventos, r.inv_inicial_anterior,'
          +'g.nombre as [NombreGrupo], g.ID_GRUPO, a.descripcion '
          +'from rptcontrolstock r, articulo a, grupo_articulos g '
          +'where r.ID_ARTICULO=a.ID_ARTICULO and a.ID_GRUPO=g.ID_GRUPO '
          +FiltroFechas
          +FiltroArticulo
          +FiltroBodega
          +FiltroGrupo
          +Orden;
  end;

  s_excel:=s;
  FrmRptControlStockHistoria.Query1.Close;
  FrmRptControlStockHistoria.Query1.SQL.Clear;
  FrmRptControlStockHistoria.Query1.SQL.Add(s);
  FrmRptControlStockHistoria.Query1.Open;

  if FrmRptControlStockHistoria.Query1.Eof then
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
              SaveDialog1.FileName:='Control_Historico_Stock_'+DatetoStr(Date)+'.xls';
              if SaveDialog1.Execute then begin
                DestinoFile:=SaveDialog1.FileName;
                GeneroArchivo:=True;
              end
              else
                 GeneroArchivo:=False;

              if GeneroArchivo then begin
                    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                    Fechas:=DateToStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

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
                    Hoja.Name := 'Stock_Historicos';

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
                    Hoja.Cells.Item[6, 1] := 'REPORTE DE HISTORICOS STOCK';
                    Hoja.Range['A6', 'T6'].Font.Bold := true;
                    Hoja.Range['A6', 'T6'].Font.color := clBlack;
                    Hoja.Range['A6', 'T6'].MergeCells := true;
                    Hoja.Range['A6', 'T6'].Borders.color := clBlack;
                    Hoja.Range['A6', 'T6'].Interior.color := clMoneyGreen;
                    Hoja.Range['A6', 'T6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'Código Bodega';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['A7','A7'].WrapText := True;

                    Hoja.Cells.Item[7, 2] := 'Nombre Bodega';
                    Hoja.Range['B7','B7'].Font.Bold := True;
                    Hoja.Range['B7','B7'].Font.Color := clBlack;
                    Hoja.Range['B7','B7'].Borders.Color := clBlack;
                    Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['B7','B7'].WrapText := True;

                    Hoja.Cells.Item[7, 3] := 'Código Artículo';
                    Hoja.Range['C7','C7'].Font.Bold := True;
                    Hoja.Range['C7','C7'].Font.Color := clBlack;
                    Hoja.Range['C7','C7'].Borders.Color := clBlack;
                    Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['C7','C7'].WrapText := True;

                    Hoja.Cells.Item[7, 4] := 'Nombre Artículo';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;

                    Hoja.Cells.Item[7, 5] := 'Unidad';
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

                    Hoja.Cells.Item[7, 7] := 'Inventario Inicial';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G7','G7'].WrapText := True;

                    Hoja.Cells.Item[7, 8] := 'Compras';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 9] := 'Transferencia IN';
                    Hoja.Range['I7','I7'].Font.Bold := True;
                    Hoja.Range['I7','I7'].Font.Color := clBlack;
                    Hoja.Range['I7','I7'].Borders.Color := clBlack;
                    Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I7','I7'].WrapText := True;

                    Hoja.Cells.Item[7, 10] := 'Transferencia OUT';
                    Hoja.Range['J7','J7'].Font.Bold := True;
                    Hoja.Range['J7','J7'].Font.Color := clBlack;
                    Hoja.Range['J7','J7'].Borders.Color := clBlack;
                    Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['J7','J7'].WrapText := True;

                    Hoja.Cells.Item[7, 11] := 'Rebaje Ventas';
                    Hoja.Range['K7','K7'].Font.Bold := True;
                    Hoja.Range['K7','K7'].Font.Color := clBlack;
                    Hoja.Range['K7','K7'].Borders.Color := clBlack;
                    Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['K7','K7'].WrapText := True;

                    Hoja.Cells.Item[7, 12] := 'Consumos Directos';
                    Hoja.Range['L7','L7'].Font.Bold := True;
                    Hoja.Range['L7','L7'].Font.Color := clBlack;
                    Hoja.Range['L7','L7'].Borders.Color := clBlack;
                    Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['L7','L7'].WrapText := True;

                    Hoja.Cells.Item[7, 13] := 'Rebaje Eventos';
                    Hoja.Range['M7','M7'].Font.Bold := True;
                    Hoja.Range['M7','M7'].Font.Color := clBlack;
                    Hoja.Range['M7','M7'].Borders.Color := clBlack;
                    Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['M7','M7'].WrapText := True;

                    Hoja.Cells.Item[7, 14] := 'Mermas';
                    Hoja.Range['N7','N7'].Font.Bold := True;
                    Hoja.Range['N7','N7'].Font.Color := clBlack;
                    Hoja.Range['N7','N7'].Borders.Color := clBlack;
                    Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['N7','N7'].WrapText := True;

                    Hoja.Cells.Item[7, 15] := 'Notas Crédito';
                    Hoja.Range['O7','O7'].Font.Bold := True;
                    Hoja.Range['O7','O7'].Font.Color := clBlack;
                    Hoja.Range['O7','O7'].Borders.Color := clBlack;
                    Hoja.Range['O7','O7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['O7','O7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['O7','O7'].WrapText := True;

                    Hoja.Cells.Item[7, 16] := 'Producción Altas';
                    Hoja.Range['P7','P7'].Font.Bold := True;
                    Hoja.Range['P7','P7'].Font.Color := clBlack;
                    Hoja.Range['P7','P7'].Borders.Color := clBlack;
                    Hoja.Range['P7','P7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['P7','P7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['P7','P7'].WrapText := True;

                    Hoja.Cells.Item[7, 17] := 'Produccion Bajas';
                    Hoja.Range['Q7','Q7'].Font.Bold := True;
                    Hoja.Range['Q7','Q7'].Font.Color := clBlack;
                    Hoja.Range['Q7','Q7'].Borders.Color := clBlack;
                    Hoja.Range['Q7','Q7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['Q7','Q7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['Q7','Q7'].WrapText := True;

                    Hoja.Cells.Item[7, 18] := 'Ajuste Bodega';
                    Hoja.Range['R7','R7'].Font.Bold := True;
                    Hoja.Range['R7','R7'].Font.Color := clBlack;
                    Hoja.Range['R7','R7'].Borders.Color := clBlack;
                    Hoja.Range['R7','R7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['R7','R7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['R7','R7'].WrapText := True;

                    Hoja.Cells.Item[7, 19] := 'Costo Cierre';
                    Hoja.Range['S7','S7'].Font.Bold := True;
                    Hoja.Range['S7','S7'].Font.Color := clBlack;
                    Hoja.Range['S7','S7'].Borders.Color := clBlack;
                    Hoja.Range['S7','S7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['S7','S7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['S7','S7'].WrapText := True;

                    Hoja.Cells.Item[7, 20] := 'Stock final día';
                    Hoja.Range['T7','T7'].Font.Bold := True;
                    Hoja.Range['T7','T7'].Font.Color := clBlack;
                    Hoja.Range['T7','T7'].Borders.Color := clBlack;
                    Hoja.Range['T7','T7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['T7','T7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['T7','T7'].WrapText := True;


                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 10; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 22; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 10; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 42; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 14; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 12; {8}
                    Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
                    Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                    Hoja.Range['K1','K1'].ColumnWidth:= 12; {11}
                    Hoja.Range['L1','L1'].ColumnWidth:= 12; {12}
                    Hoja.Range['M1','M1'].ColumnWidth:= 12; {13}
                    Hoja.Range['N1','N1'].ColumnWidth:= 12; {14}
                    Hoja.Range['O1','O1'].ColumnWidth:= 12; {15}
                    Hoja.Range['P1','P1'].ColumnWidth:= 12; {16}
                    Hoja.Range['Q1','Q1'].ColumnWidth:= 12; {17}
                    Hoja.Range['R1','R1'].ColumnWidth:= 12; {18}
                    Hoja.Range['S1','S1'].ColumnWidth:= 12; {19}
                    Hoja.Range['T1','T1'].ColumnWidth:= 12; {20}

                    PQueryADO(qSS,s_excel,'o','');
                    Fila:=8;
                    while Not(qSS.Eof) do begin
                        if (fila mod 2)=0 then
                            color:=clWhite
                        else
                            color:=clSilver;

                        Hoja.Cells.Item[fila, 1] := qSS.FieldByName('id_bodega').AsString;
                        Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 2] := qSS.FieldByName('nombre_bodega').AsString;
                        Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 3] := qSS.FieldByName('id_articulo').AsString;
                        Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 4] := qSS.FieldByName('nombre_articulo').AsString;
                        Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 5] := qSS.FieldByName('nombre_unidad').AsString;
                        Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                        Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].NumberFormat:='@';
                        Hoja.Cells.Item[fila, 6] := qSS.FieldByName('fecha').AsString;
                        Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 7] := qSS.FieldByName('inventario_inicial').AsString;
                        Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 8] := qSS.FieldByName('compras').AsString;
                        Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 9] := qSS.FieldByName('transfer_in').AsString;
                        Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 10] := qSS.FieldByName('transfer_out').AsString;
                        Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 11] := qSS.FieldByName('rebaje_venta').AsString;
                        Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 12] := qSS.FieldByName('rebaje_consumos_directos').AsString;
                        Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 13] := qSS.FieldByName('rebaje_eventos').AsString;
                        Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 14] := qSS.FieldByName('mermas').AsString;
                        Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 15] := qSS.FieldByName('nota_credito').AsString;
                        Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 16] := qSS.FieldByName('produccion_altas').AsString;
                        Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 17] := qSS.FieldByName('produccion_bajas').AsString;
                        Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 18] := qSS.FieldByName('ajuste_bodega').AsString;
                        Hoja.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 19] := qSS.FieldByName('costo_al_cierre').AsString;
                        Hoja.Range['S'+inttostr(fila),'S'+inttostr(fila)].Interior.Color := color;

                        Hoja.Cells.Item[fila, 20] := qSS.FieldByName('stock_final').AsString;
                        Hoja.Range['T'+inttostr(fila),'T'+inttostr(fila)].Interior.Color := color;


                        qSS.Next;
                        Fila:=Fila+1;
                    end;


                    Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam,0);
                    Excel.Quit;
                    Excel.Disconnect;
              end;
          end;


     FrmRptControlStockHistoria.qrp_historico.preview;

     //qrc_historia.Preview;

     if (rd_actual.Checked) and (BorraDia) then begin
        {Proceso los datos para llenar la tabla actual}
        s:='delete from rptcontrolstock where fecha='''+DiaActual+'''';
        PQueryADO(qSS,s,'e','');
     end;

  end;

end;

procedure TFrmControlStockHistoria.Button2Click(Sender: TObject);
begin
   Close;
end;

procedure TFrmControlStockHistoria.chk_articuloClick(Sender: TObject);
begin
  if chk_articulo.Checked then
     cbx_articulo.Enabled:=True
  else
     cbx_articulo.Enabled:=False;
end;

procedure TFrmControlStockHistoria.chk_bodegaClick(Sender: TObject);
begin
  if chk_bodega.Checked then
     cbx_bodega.Enabled:=True
  else
     cbx_bodega.Enabled:=False;
end;

procedure TFrmControlStockHistoria.chk_grupoClick(Sender: TObject);
begin
  if chk_grupo.Checked then
     cbx_grupo.Enabled:=True
  else
     cbx_grupo.Enabled:=False;
end;

procedure TFrmControlStockHistoria.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

procedure TFrmControlStockHistoria.rd_actualClick(Sender: TObject);
begin
   if rd_actual.Checked then
      chk_fecha.Checked:=False
   else
      chk_fecha.Checked:=True;
end;


procedure TFrmControlStockHistoria.rd_historicoClick(Sender: TObject);
begin
  if rd_historico.Checked then
    chk_fecha.Checked:=True;
end;

end.


