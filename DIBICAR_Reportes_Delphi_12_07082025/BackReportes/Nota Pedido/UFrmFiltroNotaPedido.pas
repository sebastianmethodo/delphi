unit UFrmFiltroNotaPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  Data.DB, Vcl.OleServer, ExcelXP, Vcl.DBCtrls, Shared,
  Data.Win.ADODB, QuickRpt, Excel2000;

type
  TFrmFiltroNotaPedido = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Button2: TButton;
    Button1: TButton;
    Panel1: TPanel;
    chk_notapedido: TCheckBox;
    Label3: TLabel;
    Txt_NumeroNota: TEdit;
    Panel2: TPanel;
    Label4: TLabel;
    chk_bodega: TCheckBox;
    Panel5: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    chk_EntreBodegas: TCheckBox;
    cbx_BDestino: TDBLookupComboBox;
    cbx_Borigen: TDBLookupComboBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    cbx_BodOrigen: TDBLookupComboBox;
    DataSource3: TDataSource;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    qBodOrigen: TADOQuery;
    QBOrigen: TADOQuery;
    qBDestino: TADOQuery;
    Panel4: TPanel;
    Label6: TLabel;
    rdb_solo_pendientes: TRadioButton;
    rdb_solo_procesadas: TRadioButton;
    rdb_todas: TRadioButton;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_notapedidoClick(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure chk_EntreBodegasClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure Txt_NumeroNotaKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroNotaPedido: TFrmFiltroNotaPedido;

implementation

uses UFrmRptNotaPedido,UFrmFirma, DmBD;

{$R *.dfm}



procedure TFrmFiltroNotaPedido.Button1Click(Sender: TObject);
var
  FiltroFechas:string;
  FiltroNumeroNota:string;
  FiltroBodOrigen:string;
  FiltroEntreBodegas:string;
  s:string;
  FiltroCriterio:string;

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
    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFechas:='';
    FiltroNumeroNota:='';
    FiltroBodOrigen:='';
    FiltroEntreBodegas:='';
    FiltroCriterio:='';

    if chk_fecha.Checked then
      FiltroFechas:=' and npd.fecha_ingreso>='''+DateToStr(desde.DateTime)+''' and npd.fecha_ingreso<='''+DateToStr(hasta.DateTime)+''' ';

    if chk_notapedido.Checked then begin
      if Trim(Txt_NumeroNota.Text) = '' then begin
          ShowMessage('Debe ingresar el Número de Nota de Pedido');
          Exit;
      end;
      FiltroNumeroNota:=' and npd.id_pedido='+Trim(Txt_NumeroNota.Text);
    end;

    if chk_bodega.Checked then
      FiltroBodOrigen:=' and npd.bodega_origen='+IntToStr(cbx_BodOrigen.KeyValue);

    if chk_EntreBodegas.Checked then
      FiltroEntreBodegas:=' and npd.bodega_origen='+IntToStr(cbx_BOrigen.KeyValue)+' and npd.bodega_destino='+IntToStr(cbx_BDestino.KeyValue);

    if rdb_solo_pendientes.Checked then
      FiltroCriterio:=' and  npd.estado=0 ';

    if rdb_solo_procesadas.Checked then
      FiltroCriterio:=' and  npd.estado=1 ';

    if rdb_todas.Checked then
      FiltroCriterio:='';


    s:='select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr, '
        +'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion, '
        +'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta, '
        +'(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
        +'ar.id_articulo as codigo_art,ar.NOMBRE as nombre_articulo,np.cantidad as cantidad,un.NOMBRE as unidad, '
        +'convert(varchar,npd.hora_ingreso,8) as [hora_ingreso], convert(varchar,npd.hora_autorizacion,8) as [hora_autorizacion], np.costo, (np.costo*np.cantidad) as total, npd.bodega_destino '
        +'from nota_pedido npd, bodega b, bodega bb,operador op, operador opp, articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np '
        +'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega '
        +'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_autoriza and '
        +'ar.id_articulo=cu.ID_ARTICULO and cu.id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
        +'and npd.id_pedido=np.id_pedido '
        +FiltroFechas
        +FiltroNumeroNota
        +FiltroBodOrigen
        +FiltroEntreBodegas
        +FiltroCriterio
        +' UNION ALL '
        +'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr, '
        +'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion, '
        +'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta, '
        +'(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
        +'ar.id_articulo as codigo_art,ar.NOMBRE as nombre_articulo,np.cantidad as cantidad,un.NOMBRE as unidad, '
        +'convert(varchar,npd.hora_ingreso,8) as [hora_ingreso], convert(varchar,npd.hora_autorizacion,8) as [hora_autorizacion], np.costo, (np.costo*np.cantidad) as total, npd.bodega_destino '
        +'from nota_pedido_hist npd, bodega b, bodega bb,operador op, operador opp, articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle_hist np '
        +'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega '
        +'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_autoriza and '
        +'ar.id_articulo=cu.ID_ARTICULO and cu.id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
        +'and npd.id_pedido=np.id_pedido '
        +FiltroFechas
        +FiltroNumeroNota
        +FiltroBodOrigen
        +FiltroEntreBodegas
        +FiltroCriterio
        +' order by npd.bodega_destino, npd.id_pedido';

    s_excel:=s;

    FrmRptNotaPedido.ADOQuery1.SQL.Clear;
    FrmRptNotaPedido.ADOQuery1.SQL.Add(s);
    FrmRptNotaPedido.ADOQuery1.Open;
    if FrmRptNotaPedido.ADOQuery1.Eof then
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
              Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
              SaveDialog1.FileName:='NotasPedido'+Fechas+'.xls';
              if SaveDialog1.Execute then begin
                DestinoFile:=SaveDialog1.FileName;
                GeneroArchivo:=True;
              end
              else
                 GeneroArchivo:=False;

              if GeneroArchivo then begin
                    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                    Fechas:=DateToStr(desde.DateTime)+' al '+DateToStr(hasta.DateTime);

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
                    Hoja.Name := 'Notas de Pedido';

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

                    //TITULO DEL REPORTE
                    Hoja.Cells.Item[6, 1] := 'REPORTE NOTAS DE PEDIDO';
                    Hoja.Range['A6','P6'].Font.Bold := True;
                    Hoja.Range['A6','P6'].Font.Color := clBlack;
                    Hoja.Range['A6','P6'].MergeCells := True;
                    Hoja.Range['A6','P6'].Borders.Color := clBlack;
                    Hoja.Range['A6','P6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','P6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'Nº Pedido';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['A7','A7'].WrapText := True;

                    Hoja.Cells.Item[7, 2] := 'Bodega Origen';
                    Hoja.Range['B7','B7'].Font.Bold := True;
                    Hoja.Range['B7','B7'].Font.Color := clBlack;
                    Hoja.Range['B7','B7'].Borders.Color := clBlack;
                    Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['B7','B7'].WrapText := True;

                    Hoja.Cells.Item[7, 3] := 'Bodega Destino';
                    Hoja.Range['C7','C7'].Font.Bold := True;
                    Hoja.Range['C7','C7'].Font.Color := clBlack;
                    Hoja.Range['C7','C7'].Borders.Color := clBlack;
                    Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['C7','C7'].WrapText := True;

                    Hoja.Cells.Item[7, 4] := 'Descripción';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;


                    Hoja.Cells.Item[7, 5] := 'Solicita';
                    Hoja.Range['E7','E7'].Font.Bold := True;
                    Hoja.Range['E7','E7'].Font.Color := clBlack;
                    Hoja.Range['E7','E7'].Borders.Color := clBlack;
                    Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E7','E7'].WrapText := True;

                    Hoja.Cells.Item[7, 6] := 'Autoriza';
                    Hoja.Range['F7','F7'].Font.Bold := True;
                    Hoja.Range['F7','F7'].Font.Color := clBlack;
                    Hoja.Range['F7','F7'].Borders.Color := clBlack;
                    Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F7','F7'].WrapText := True;

                    Hoja.Cells.Item[7, 7] := 'Fecha Ingreso';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G7','G7'].WrapText := True;

                    Hoja.Cells.Item[7, 8] := 'Hora Ingreso';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['H7','H7'].WrapText := True;

                    Hoja.Cells.Item[7, 9] := 'Fecha Autorización';
                    Hoja.Range['I7','I7'].Font.Bold := True;
                    Hoja.Range['I7','I7'].Font.Color := clBlack;
                    Hoja.Range['I7','I7'].Borders.Color := clBlack;
                    Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I7','I7'].WrapText := True;

                    Hoja.Cells.Item[7, 10] := 'Hora Autorización';
                    Hoja.Range['J7','J7'].Font.Bold := True;
                    Hoja.Range['J7','J7'].Font.Color := clBlack;
                    Hoja.Range['J7','J7'].Borders.Color := clBlack;
                    Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['J7','J7'].WrapText := True;

                    Hoja.Cells.Item[7, 11] := 'Código';
                    Hoja.Range['K7','K7'].Font.Bold := True;
                    Hoja.Range['K7','K7'].Font.Color := clBlack;
                    Hoja.Range['K7','K7'].Borders.Color := clBlack;
                    Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['K7','K7'].WrapText := True;

                    Hoja.Cells.Item[7, 12] := 'Artículo';
                    Hoja.Range['L7','L7'].Font.Bold := True;
                    Hoja.Range['L7','L7'].Font.Color := clBlack;
                    Hoja.Range['L7','L7'].Borders.Color := clBlack;
                    Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['L7','L7'].WrapText := True;

                    Hoja.Cells.Item[7, 13] := 'Cantidad';
                    Hoja.Range['M7','M7'].Font.Bold := True;
                    Hoja.Range['M7','M7'].Font.Color := clBlack;
                    Hoja.Range['M7','M7'].Borders.Color := clBlack;
                    Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['M7','M7'].WrapText := True;

                    Hoja.Cells.Item[7, 14] := 'Unidad';
                    Hoja.Range['N7','N7'].Font.Bold := True;
                    Hoja.Range['N7','N7'].Font.Color := clBlack;
                    Hoja.Range['N7','N7'].Borders.Color := clBlack;
                    Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['N7','N7'].WrapText := True;

                    Hoja.Cells.Item[7, 15] := 'Costo c/IVA';
                    Hoja.Range['O7','O7'].Font.Bold := True;
                    Hoja.Range['O7','O7'].Font.Color := clBlack;
                    Hoja.Range['O7','O7'].Borders.Color := clBlack;
                    Hoja.Range['O7','O7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['O7','O7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['O7','O7'].WrapText := True;

                    Hoja.Cells.Item[7, 16] := 'Total';
                    Hoja.Range['P7','P7'].Font.Bold := True;
                    Hoja.Range['P7','P7'].Font.Color := clBlack;
                    Hoja.Range['P7','P7'].Borders.Color := clBlack;
                    Hoja.Range['P7','P7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['P7','P7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['P7','P7'].WrapText := True;


                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 9;  {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 20; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 20; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 43; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 21; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 21; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 10; {8}
                    Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
                    Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                    Hoja.Range['K1','K1'].ColumnWidth:= 9;  {11}
                    Hoja.Range['L1','L1'].ColumnWidth:= 35; {12}
                    Hoja.Range['M1','M1'].ColumnWidth:= 10; {13}
                    Hoja.Range['N1','N1'].ColumnWidth:= 14; {14}
                    Hoja.Range['O1','O1'].ColumnWidth:= 10; {15}
                    Hoja.Range['P1','P1'].ColumnWidth:= 10; {16}

                    ModuloBD.Q1.Close;
                    ModuloBD.Q1.SQL.Clear;
                    ModuloBD.Q1.SQL.Add(s_excel);
                    ModuloBD.Q1.Open;

                    Fila:=8;
                    while Not(ModuloBD.Q1.Eof) do begin
                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('id_pedido').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('origen').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('destino').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('descr').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('operado').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('autorizacion').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('ingreso').AsString;
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 8] := ModuloBD.Q1.FieldByName('hora_ingreso').AsString;
                       Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 9] := ModuloBD.Q1.FieldByName('acepta').AsString;
                       Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 10] := ModuloBD.Q1.FieldByName('hora_autorizacion').AsString;
                       Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 11] := ModuloBD.Q1.FieldByName('codigo_art').AsString;
                       Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 12] := ModuloBD.Q1.FieldByName('nombre_articulo').AsString;
                       Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 13] := ModuloBD.Q1.FieldByName('cantidad').AsString;
                       Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 14] := ModuloBD.Q1.FieldByName('unidad').AsString;
                       Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 15] := formatfloat('0',ModuloBD.Q1.FieldByName('costo').Asfloat*1.19);
                       Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 16] := formatfloat('0',ModuloBD.Q1.FieldByName('total').Asfloat*1.19);
                       Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

                       ModuloBD.Q1.Next;
                       Fila:=Fila+1;
                    end;

                    Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, 0);

                    Excel.Quit;
                    Excel.Disconnect;
              end;
          end;

         FrmRptNotaPedido.QuickRep1.Preview;

//         qrc_RepNp.Preview;

    end;
end;

procedure TFrmFiltroNotaPedido.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroNotaPedido.chk_bodegaClick(Sender: TObject);
begin
  if chk_bodega.Checked then
     cbx_BodOrigen.Enabled:=True
  else
     cbx_BodOrigen.Enabled:=False;
end;

procedure TFrmFiltroNotaPedido.chk_EntreBodegasClick(Sender: TObject);
begin
  if chk_EntreBodegas.Checked then begin
      cbx_BOrigen.Enabled:=True;
      cbx_BDestino.Enabled:=True;
  end
  else begin
        cbx_BOrigen.Enabled:=False;
        cbx_BDestino.Enabled:=False;
  end;
end;

procedure TFrmFiltroNotaPedido.chk_notapedidoClick(Sender: TObject);
begin
    if chk_notapedido.Checked then begin
        Txt_NumeroNota.Enabled:=True;
        Txt_NumeroNota.SetFocus;
    end
    else begin
        Txt_NumeroNota.Enabled:=False;
        Txt_NumeroNota.Text:='';
    end;
end;

procedure TFrmFiltroNotaPedido.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
    Txt_NumeroNota.Text:='';
end;

procedure TFrmFiltroNotaPedido.hastaExit(Sender: TObject);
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
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;
end;

procedure TFrmFiltroNotaPedido.Txt_NumeroNotaKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

end.
