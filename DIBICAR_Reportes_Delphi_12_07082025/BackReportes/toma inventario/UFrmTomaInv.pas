unit UFrmTomaInv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, UFrmRptTomaInv, ExtCtrls, DBCtrls,
  Calendar,
  Mask, ComCtrls, shared, Vcl.OleServer, ExcelXP, System.Variants,
  Data.Win.ADODB,
  QuickRpt, Excel2000;

type
  TFrmFiltroTomainv = class(TForm)
    Button1: TButton;
    Panel2: TPanel;
    Button2: TButton;
    DataSource2: TDataSource;
    bodega: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    CheckBox2: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    Panel1: TPanel;
    chkarticulo: TCheckBox;
    Panel3: TPanel;
    chkProveedor: TCheckBox;
    cbarticulo: TDBLookupComboBox;
    Darticulo: TDataSource;
    Dprov: TDataSource;
    cbProveedor: TDBLookupComboBox;
    Panel6: TPanel;
    chk_activos: TCheckBox;
    Panel5: TPanel;
    chk_grupo: TCheckBox;
    cbx_grupo: TDBLookupComboBox;
    DS_Grupo: TDataSource;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Q_bodega: TADOQuery;
    Qarticulo: TADOQuery;
    Qprov: TADOQuery;
    QGrupo: TADOQuery;
    Panel7: TPanel;
    chk_mayorCero: TCheckBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure chkarticuloClick(Sender: TObject);
    procedure chkProveedorClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
    procedure chk_activosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTomainv: TFrmFiltroTomainv;
  d: Integer;

implementation

uses DmBD, UFrmAyuda, UFrmFirma, UfrmMenu;

{$R *.DFM}

procedure TFrmFiltroTomainv.Button1Click(Sender: TObject);
var
  flart, s, flidbod, FiltroActivo, Orden, id_proveedor, art_prov,
    FiltroGrupo: string;

  { Variables para Exportacion }
  Hoja: _WorkSheet;
  color: OleVariant;
  NombreLocal, DireccionLocal, TelefonoLocal: string;
  Fila: Integer;
  DestinoFile, NombreFamilia, Fechas: string;
  StockActual: real;
  GeneroArchivo: Boolean;
  s_excel:string;
  { - }

  Id_Operador:string;
  IdTurno:integer;
  s2:string;
  FiltroMayorCero:string;
begin

  flart := '';
  flidbod := '';
  FiltroActivo := '';
  Orden := '';
  art_prov := '';
  FiltroMayorCero:='';
  FrmRptTomInv.lblfechaactual.caption :=  FormatDateTime('dd/mm/yyyy',date);
  FrmRptTomInv.sfiltro.caption := '';
  FrmRptTomInv.sfiltro2.caption := '';
  FrmRptTomInv.sfiltroactivo.caption := '';

  if (CheckBox2.checked = true) then
  begin // BODEGA PARTICULAR
    flidbod := ' and b.id_bodega=' + inttostr(bodega.KeyValue);
    FrmRptTomInv.sfiltro.caption := 'BODEGA: ' + bodega.TEXT;
  end;

  if (chk_grupo.checked) then
  begin // GRUPO PARTICULAR
    FiltroGrupo := ' and a.id_grupo=' + inttostr(cbx_grupo.KeyValue);
    FrmRptTomInv.sfiltro.caption := FrmRptTomInv.sfiltro.caption + '  GRUPO: ' +
      cbx_grupo.TEXT;
  end;

  if (chkarticulo.checked = true) then
  begin // articulo PARTICULAR
    if trim(cbarticulo.TEXT) <> '' then
    begin
      s := 'select id_articulo from articulo where nombre=''' +
        cbarticulo.TEXT + '''';
      PQueryADO(ModuloBD.qSS3, s, 'o',
        'TomaInventario:seleccionando el articulo');
      flart := ' and a.id_articulo=' + ModuloBD.qSS3.fieldbyname
        ('id_articulo').asstring;
    end;
  end;

  if RadioButton1.checked then
    Orden := ' order by s.id_bodega,g.nombre,secuencia';
  if RadioButton2.checked then
    Orden := ' order by s.id_bodega,g.nombre,a.nombre';
  if RadioButton3.checked then
    Orden := ' order by s.id_bodega,a.id_articulo';

  If (chkProveedor.checked) then
  begin

    If trim(cbProveedor.TEXT) <> '' then
    begin

      s := 'select id_proveedor from Proveedor where nombre=''' +
        cbProveedor.TEXT + '''';
      PQueryADO(ModuloBD.qSS3, s, 'o',
        'TomaInventario:seleccionando el proveedor');
      id_proveedor := ModuloBD.qSS3.fieldbyname('id_proveedor').asstring;
      FrmRptTomInv.sfiltro2.caption := 'PROVEEDOR: ' + cbProveedor.TEXT;

      art_prov := ' and (';
      s := 'select distinct(id_articulo) from artprov where id_proveedor = ' +
        id_proveedor;
      PQueryADO(ModuloBD.qSS3, s, 'o',
        'TomaInventario:seleccionando el proveedor');

      while not ModuloBD.qSS3.eof do
      begin
        If trim(ModuloBD.qSS3.Fields[0].asstring) <> '' then
          art_prov := art_prov + ' a.id_articulo=' +
            trim(ModuloBD.qSS3.Fields[0].asstring) + ' OR  ';

        ModuloBD.qSS3.next;
      end;

      art_prov := art_prov + ' a.id_articulo=9999) ';

      If art_prov = ' and ( a.id_articulo=9999) ' then
        art_prov := '';

    end;
  end;

  If chk_activos.checked then
    FiltroActivo := ''
  else
    FiltroActivo := ' and a.activo=1 ';

  if chk_MayorCero.Checked then
    FiltroMayorCero:=' and s.cantidad>0 ';


  {
     Grabo en operador_transaccion
     13/04/2021
     by A.N.
  }
  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   //Obtengo el ID_OPERADOR
   s:='select id_operador from operador where login='''+MainForm.login+'''';
   PQueryADO(ModuloBD.qSS,s,'o','');
   Id_Operador:=ModuloBD.qSS.fieldbyname('id_operador').asstring;

  IdTurno:=FnSelectTurno;
  if GetIP(Host, IP, Err) then
     IP:=IP
  else
     IP:='';
  s:='INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
       +'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES ('
       +id_operador+','
       +''''+mainform.login+''','
       +'87,' {TIPO_REGISTRO}
       +''''+FechaBD(date)+''','
       +'''El operador '+mainform.login+' generó un reporte de STOCK ACTUAL'','
       +''''+TimeToStr(time)+''','
       +IntToStr(IdTurno)+','
       +''''+IP+''')';
   PQueryADO(ModuloBD.qSS,s,'e','');

  {
    En el reporte se agrego la columna de ULTPRECIO, q es el ultimo precio de compra
    26/05/2021
    by A.N.

    se cambia la query por articulos con impuesto2
    22/11/2021
    by A.N.
  }
  s:='select a.id_articulo, a.nombre as [NomArticulo], s.id_bodega, b.nombre as [NomBodega],g.nombre as [NomGrupo],'
      +'u.NOMBRE as [NomUnidad], a.costoini, ((a.costoini/(1+(a.impuesto2/100)))*0.19)+a.costoini as costoini_civa, a.precio,'
      +'((a.precio/(1+(a.impuesto2/100)))*0.19)+a.precio as precio_civa, s.stockini, s.cantidad, a.ultprecio, a.impuesto2 '
      +'from Articulo a, conversion_unid c, unidad u, Grupo_articulos g,Stock_Bodega s,Bodega b '
      +'where a.id_articulo=c.id_articulo and s.id_bodega=b.id_bodega and u.id_unidad=c.id_unid_inventario and g.id_grupo=a.id_grupo '
      +'and s.id_articulo=a.id_articulo and b.id_bodega <> 0 and b.merma <> 1 and b.externa = 0 and (a.costoini<>0 or a.precio<>0) '
    +art_prov
    +flart
    +flidbod
    +FiltroActivo
    +FiltroGrupo
    +FiltroMayorCero
    +Orden;

  FrmRptTomInv.Query1.SQL.Clear;
  FrmRptTomInv.Query1.SQL.add(s);
  s2:=FrmRptTomInv.Query2.SQL.Text;
  s_excel:=s;
  FrmRptTomInv.Query1.open;
  FrmRptTomInv.Query2.open;
  FrmRptTomInv.ADOTable1.open;

  if FrmRptTomInv.Query1.eof then
    showmessage('No hay Datos Disponibles!!!')
  else
  begin
    if chk_excel.checked then
    begin
      s := 'select nombre, direccion,telefono from conf_sistema';
      PQueryADO(ModuloBD.Q3, s, 'o', 'seleccionando datos del local');
      NombreLocal := ModuloBD.Q3.fieldbyname('nombre').asstring;
      DireccionLocal := ModuloBD.Q3.fieldbyname('direccion').asstring;
      TelefonoLocal := ModuloBD.Q3.fieldbyname('telefono').asstring;

      // Lo primero que hacemos antes de salir es guardarlo
      FormatSettings.ShortDateFormat := 'yyyymmdd';
      Fechas := DatetoStr(Date);
      SaveDialog1.FileName := 'Listado_Stock_Actual' + Fechas + '.xls';
      if SaveDialog1.Execute then
      begin
        DestinoFile := SaveDialog1.FileName;
        GeneroArchivo := true;
      end
      else
        GeneroArchivo := False;

      if GeneroArchivo then
      begin
        PQueryADO(ModuloBD.Q3, s_excel, 'o', '');

        // Abrimos excel
        Excel.Connect;

        // Creamos un nuevo libro con tres hojas (predeterminado)
        Excel.Workbooks.add(NULL, 0);

        {
          Con esto oculto el archivo que se esta generando
          01/04/2020
          by A.N.
        }
        Excel.Visible[0] := False;

        // Apuntamos a la primera hoja y le cambiamos el nombre
        Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
        Hoja.Name := 'Listado Stock Actual';

        // Generar el encabezado del archivo excel y determino propiedades gráficas
        Hoja.Cells.Item[1, 1] := NombreLocal;
        Hoja.Range['A1', 'B1'].MergeCells := true;
        Hoja.Range['A1', 'B1'].Font.Bold := true;
        Hoja.Range['A1', 'B1'].Font.color := clBlack;
        Hoja.Range['A1', 'B1'].Borders.color := clBlack;
        Hoja.Range['A1', 'B1'].Interior.color := clMoneyGreen; // clLime;

        Hoja.Cells.Item[2, 1] := 'Dirección: ' + DireccionLocal;
        Hoja.Range['A2', 'B2'].MergeCells := true;
        Hoja.Range['A2', 'B2'].Font.Bold := true;
        Hoja.Range['A2', 'B2'].Font.color := clBlack;
        Hoja.Range['A2', 'B2'].Borders.color := clBlack;
        Hoja.Range['A2', 'B2'].Interior.color := clMoneyGreen;

        Hoja.Cells.Item[3, 1] := 'Telefono: ' + TelefonoLocal;
        Hoja.Range['A3', 'B3'].MergeCells := true;
        Hoja.Range['A3', 'B3'].Font.Bold := true;
        Hoja.Range['A3', 'B3'].Font.color := clBlack;
        Hoja.Range['A3', 'B3'].Borders.color := clBlack;
        Hoja.Range['A3', 'B3'].Interior.color := clMoneyGreen;

        Hoja.Cells.Item[4, 1] := 'Fecha: ' + DatetoStr(Date);
        Hoja.Range['A4', 'B4'].MergeCells := true;
        Hoja.Range['A4', 'B4'].Font.Bold := true;
        Hoja.Range['A4', 'B4'].Font.color := clBlack;
        Hoja.Range['A4', 'B4'].Borders.color := clBlack;
        Hoja.Range['A4', 'B4'].Interior.color := clMoneyGreen;

        // TITULO DEL REPORTE
        Hoja.Cells.Item[6, 1] := 'LISTADO STOCK ACTUAL';
        Hoja.Range['A6', 'Q6'].Font.Bold := true;
        Hoja.Range['A6', 'Q6'].Font.color := clBlack;
        Hoja.Range['A6', 'Q6'].MergeCells := true;
        Hoja.Range['A6', 'Q6'].Borders.color := clBlack;
        Hoja.Range['A6', 'Q6'].Interior.color := clMoneyGreen;
        Hoja.Range['A6', 'Q6'].HorizontalAlignment := xlCenter;

        // ENCABEZADOS DE LOS DATOS
        Hoja.Cells.Item[7, 1] := 'CODIGO BODEGA';
        Hoja.Range['A7', 'A8'].Font.Bold := true;
        Hoja.Range['A7', 'A8'].Font.color := clBlack;
        Hoja.Range['A7', 'A8'].Borders.color := clBlack;
        Hoja.Range['A7', 'A8'].Interior.color := clMoneyGreen;
        Hoja.Range['A7', 'A8'].MergeCells := true;
        Hoja.Range['A7', 'A8'].HorizontalAlignment := xlCenter;
        Hoja.Range['A7', 'A8'].WrapText := true;

        Hoja.Cells.Item[7, 2] := 'NOMBRE BODEGA';
        Hoja.Range['B7', 'B8'].Font.Bold := true;
        Hoja.Range['B7', 'B8'].Font.color := clBlack;
        Hoja.Range['B7', 'B8'].Borders.color := clBlack;
        Hoja.Range['B7', 'B8'].Interior.color := clMoneyGreen;
        Hoja.Range['B7', 'B8'].MergeCells := true;
        Hoja.Range['B7', 'B8'].HorizontalAlignment := xlCenter;
        Hoja.Range['B7', 'B8'].WrapText := true;

        Hoja.Cells.Item[7, 3] := 'CODIGO ARTICULO';
        Hoja.Range['C7', 'C8'].Font.Bold := true;
        Hoja.Range['C7', 'C8'].Font.color := clBlack;
        Hoja.Range['C7', 'C8'].Borders.color := clBlack;
        Hoja.Range['C7', 'C8'].Interior.color := clMoneyGreen;
        Hoja.Range['C7', 'C8'].MergeCells := true;
        Hoja.Range['C7', 'C8'].HorizontalAlignment := xlCenter;
        Hoja.Range['C7', 'C8'].WrapText := true;

        Hoja.Cells.Item[7, 4] := 'NOMBRE ARTICULO';
        Hoja.Range['D7', 'D8'].Font.Bold := true;
        Hoja.Range['D7', 'D8'].Font.color := clBlack;
        Hoja.Range['D7', 'D8'].Borders.color := clBlack;
        Hoja.Range['D7', 'D8'].Interior.color := clMoneyGreen;
        Hoja.Range['D7', 'D8'].MergeCells := true;
        Hoja.Range['D7', 'D8'].HorizontalAlignment := xlCenter;
        Hoja.Range['D7', 'D8'].WrapText := true;

        Hoja.Cells.Item[7, 5] := 'UNIDAD INVENTARIO';
        Hoja.Range['E7', 'E8'].Font.Bold := true;
        Hoja.Range['E7', 'E8'].Font.color := clBlack;
        Hoja.Range['E7', 'E8'].Borders.color := clBlack;
        Hoja.Range['E7', 'E8'].Interior.color := clMoneyGreen;
        Hoja.Range['E7', 'E8'].MergeCells := true;
        Hoja.Range['E7', 'E8'].HorizontalAlignment := xlCenter;
        Hoja.Range['E7', 'E8'].WrapText := true;

        Hoja.Cells.Item[7, 6] := 'NOMBRE GRUPO';
        Hoja.Range['F7', 'F8'].Font.Bold := true;
        Hoja.Range['F7', 'F8'].Font.color := clBlack;
        Hoja.Range['F7', 'F8'].Borders.color := clBlack;
        Hoja.Range['F7', 'F8'].Interior.color := clMoneyGreen;
        Hoja.Range['F7', 'F8'].MergeCells := true;
        Hoja.Range['F7', 'F8'].HorizontalAlignment := xlCenter;
        Hoja.Range['F7', 'F8'].WrapText := true;

        Hoja.Cells.Item[7, 7] := 'STOCK INICIAL';
        Hoja.Range['G7', 'K7'].Font.Bold := true;
        Hoja.Range['G7', 'K7'].Font.color := clBlack;
        Hoja.Range['G7', 'K7'].MergeCells := true;
        Hoja.Range['G7', 'K7'].Borders.color := clBlack;
        Hoja.Range['G7', 'K7'].Interior.color := clMoneyGreen;
        Hoja.Range['G7', 'K7'].HorizontalAlignment := xlCenter;
        Hoja.Range['G7', 'K7'].WrapText := true;

        Hoja.Cells.Item[7, 12] := 'STOCK ACTUAL';
        Hoja.Range['L7', 'P7'].Font.Bold := true;
        Hoja.Range['L7', 'P7'].Font.color := clBlack;
        Hoja.Range['L7', 'P7'].MergeCells := true;
        Hoja.Range['L7', 'P7'].Borders.color := clBlack;
        Hoja.Range['L7', 'P7'].Interior.color := clMoneyGreen;
        Hoja.Range['L7', 'P7'].HorizontalAlignment := xlCenter;
        Hoja.Range['L7', 'P7'].WrapText := true;

        Hoja.Cells.Item[7, 17] := 'ULTIMO PRECIO COMPRA';
        Hoja.Range['Q7', 'Q8'].Font.Bold := true;
        Hoja.Range['Q7', 'Q8'].Font.color := clBlack;
        Hoja.Range['Q7', 'Q8'].MergeCells := true;
        Hoja.Range['Q7', 'Q8'].Borders.color := clBlack;
        Hoja.Range['Q7', 'Q8'].Interior.color := clMoneyGreen;
        Hoja.Range['Q7', 'Q8'].HorizontalAlignment := xlCenter;
        Hoja.Range['Q7', 'Q8'].WrapText := true;

        Hoja.Cells.Item[8, 7] := 'COSTO UNITARIO';
        Hoja.Range['G8', 'G8'].Font.Bold := true;
        Hoja.Range['G8', 'G8'].Font.color := clBlack;
        Hoja.Range['G8', 'G8'].MergeCells := true;
        Hoja.Range['G8', 'G8'].Borders.color := clBlack;
        Hoja.Range['G8', 'G8'].Interior.color := clMoneyGreen;
        Hoja.Range['G8', 'G8'].HorizontalAlignment := xlCenter;
        Hoja.Range['G8', 'G8'].WrapText := true;

        Hoja.Cells.Item[8, 8] := 'COSTO C/IVA';
        Hoja.Range['H8', 'H8'].Font.Bold := true;
        Hoja.Range['H8', 'H8'].Font.color := clBlack;
        Hoja.Range['H8', 'H8'].MergeCells := true;
        Hoja.Range['H8', 'H8'].Borders.color := clBlack;
        Hoja.Range['H8', 'H8'].Interior.color := clMoneyGreen;
        Hoja.Range['H8', 'H8'].HorizontalAlignment := xlCenter;
        Hoja.Range['H8', 'H8'].WrapText := true;

        Hoja.Cells.Item[8, 9] := 'STOCK';
        Hoja.Range['I8', 'I8'].Font.Bold := true;
        Hoja.Range['I8', 'I8'].Font.color := clBlack;
        Hoja.Range['I8', 'I8'].MergeCells := true;
        Hoja.Range['I8', 'I8'].Borders.color := clBlack;
        Hoja.Range['I8', 'I8'].Interior.color := clMoneyGreen;
        Hoja.Range['I8', 'I8'].HorizontalAlignment := xlCenter;
        Hoja.Range['I8', 'I8'].WrapText := true;

        Hoja.Cells.Item[8, 10] := 'COSTO TOTAL';
        Hoja.Range['J8', 'J8'].Font.Bold := true;
        Hoja.Range['J8', 'J8'].Font.color := clBlack;
        Hoja.Range['J8', 'J8'].MergeCells := true;
        Hoja.Range['J8', 'J8'].Borders.color := clBlack;
        Hoja.Range['J8', 'J8'].Interior.color := clMoneyGreen;
        Hoja.Range['J8', 'J8'].HorizontalAlignment := xlCenter;
        Hoja.Range['J8', 'J8'].WrapText := true;

        Hoja.Cells.Item[8, 11] := 'COSTO TOTAL C/IVA';
        Hoja.Range['K8', 'K8'].Font.Bold := true;
        Hoja.Range['K8', 'K8'].Font.color := clBlack;
        Hoja.Range['K8', 'K8'].MergeCells := true;
        Hoja.Range['K8', 'K8'].Borders.color := clBlack;
        Hoja.Range['K8', 'K8'].Interior.color := clMoneyGreen;
        Hoja.Range['K8', 'K8'].HorizontalAlignment := xlCenter;
        Hoja.Range['K8', 'K8'].WrapText := true;

        Hoja.Cells.Item[8, 12] := 'COSTO UNITARIO';
        Hoja.Range['L8', 'L8'].Font.Bold := true;
        Hoja.Range['L8', 'L8'].Font.color := clBlack;
        Hoja.Range['L8', 'L8'].MergeCells := true;
        Hoja.Range['L8', 'L8'].Borders.color := clBlack;
        Hoja.Range['L8', 'L8'].Interior.color := clMoneyGreen;
        Hoja.Range['L8', 'L8'].HorizontalAlignment := xlCenter;
        Hoja.Range['L8', 'L8'].WrapText := true;

        Hoja.Cells.Item[8, 13] := 'COSTO C/IVA';
        Hoja.Range['M8', 'M8'].Font.Bold := true;
        Hoja.Range['M8', 'M8'].Font.color := clBlack;
        Hoja.Range['M8', 'M8'].MergeCells := true;
        Hoja.Range['M8', 'M8'].Borders.color := clBlack;
        Hoja.Range['M8', 'M8'].Interior.color := clMoneyGreen;
        Hoja.Range['M8', 'M8'].HorizontalAlignment := xlCenter;
        Hoja.Range['M8', 'M8'].WrapText := true;

        Hoja.Cells.Item[8, 14] := 'STOCK';
        Hoja.Range['N8', 'N8'].Font.Bold := true;
        Hoja.Range['N8', 'N8'].Font.color := clBlack;
        Hoja.Range['N8', 'N8'].MergeCells := true;
        Hoja.Range['N8', 'N8'].Borders.color := clBlack;
        Hoja.Range['N8', 'N8'].Interior.color := clMoneyGreen;
        Hoja.Range['N8', 'N8'].HorizontalAlignment := xlCenter;
        Hoja.Range['N8', 'N8'].WrapText := true;

        Hoja.Cells.Item[8, 15] := 'COSTO TOTAL';
        Hoja.Range['O8', 'O8'].Font.Bold := true;
        Hoja.Range['O8', 'O8'].Font.color := clBlack;
        Hoja.Range['O8', 'O8'].MergeCells := true;
        Hoja.Range['O8', 'O8'].Borders.color := clBlack;
        Hoja.Range['O8', 'O8'].Interior.color := clMoneyGreen;
        Hoja.Range['O8', 'O8'].HorizontalAlignment := xlCenter;
        Hoja.Range['O8', 'O8'].WrapText := true;

        Hoja.Cells.Item[8, 16] := 'COSTO TOTAL C/IVA';
        Hoja.Range['P8', 'P8'].Font.Bold := true;
        Hoja.Range['P8', 'P8'].Font.color := clBlack;
        Hoja.Range['P8', 'P8'].MergeCells := true;
        Hoja.Range['P8', 'P8'].Borders.color := clBlack;
        Hoja.Range['P8', 'P8'].Interior.color := clMoneyGreen;
        Hoja.Range['P8', 'P8'].HorizontalAlignment := xlCenter;
        Hoja.Range['P8', 'P8'].WrapText := true;

        // Determinamos los anchos de columnas
        Hoja.Range['A1', 'A1'].ColumnWidth := 10; { 1 }
        Hoja.Range['B1', 'B1'].ColumnWidth := 36; { 2 }
        Hoja.Range['C1', 'C1'].ColumnWidth := 10; { 3 }
        Hoja.Range['D1', 'D1'].ColumnWidth := 36; { 4 }
        Hoja.Range['E1', 'E1'].ColumnWidth := 12; { 5 }
        Hoja.Range['F1', 'F1'].ColumnWidth := 30; { 6 }
        Hoja.Range['G1', 'G1'].ColumnWidth := 12; { 7 }
        Hoja.Range['H1', 'H1'].ColumnWidth := 12; { 7 }
        Hoja.Range['I1', 'I1'].ColumnWidth := 12; { 7 }
        Hoja.Range['J1', 'J1'].ColumnWidth := 12; { 7 }
        Hoja.Range['K1', 'K1'].ColumnWidth := 12; { 7 }
        Hoja.Range['L1', 'L1'].ColumnWidth := 12; { 7 }
        Hoja.Range['M1', 'M1'].ColumnWidth := 12; { 7 }
        Hoja.Range['N1', 'N1'].ColumnWidth := 12; { 7 }
        Hoja.Range['O1', 'O1'].ColumnWidth := 12; { 7 }
        Hoja.Range['P1', 'P1'].ColumnWidth := 12; { 7 }
        Hoja.Range['Q1', 'Q1'].ColumnWidth := 12; { 7 }

        Fila := 9;
        while Not(ModuloBD.Q3.eof) do begin
          if (Fila mod 2) = 0 then
            color := clWhite
          else
            color := clSilver;

          Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('id_bodega').AsString;

          Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('NomBodega').AsString;

          Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('id_articulo').AsString;

          Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('NomArticulo').AsString;

          Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 5] := ModuloBD.Q3.FieldByName('NomUnidad').AsString;

          Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 6] := ModuloBD.Q3.FieldByName('NomGrupo').AsString;

          Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 17] := Format('%12.2f',[ModuloBD.Q3.FieldByName('ultprecio').AsFloat]);

          Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 7] := Format('%12.2f',[ModuloBD.Q3.FieldByName('costoini').AsFloat]);

          Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 8] := Format('%12.2f',[ModuloBD.Q3.FieldByName('costoini_civa').AsFloat]);

          Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 9] := Format('%12.2f',[ModuloBD.Q3.FieldByName('stockini').AsFloat]);

          Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 10] := Format('%12.2f',[ModuloBD.Q3.FieldByName('stockini').AsFloat*ModuloBD.Q3.FieldByName('costoini').AsFloat]);

          Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 11] := Format('%12.2f',[ModuloBD.Q3.FieldByName('stockini').AsFloat*(ModuloBD.Q3.FieldByName('costoini_civa').AsFloat)]);

          Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 12] := Format('%12.2f',[ModuloBD.Q3.FieldByName('precio').AsFloat]);

          Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 13] := Format('%12.2f',[ModuloBD.Q3.FieldByName('precio_civa').AsFloat]);

          Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 14] := Format('%12.2f',[ModuloBD.Q3.FieldByName('cantidad').AsFloat]);

          Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 15] := Format('%12.2f',[ModuloBD.Q3.FieldByName('cantidad').AsFloat*ModuloBD.Q3.FieldByName('precio').AsFloat]);

          Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;
          Hoja.Cells.Item[fila, 16] := Format('%12.2f',[ModuloBD.Q3.FieldByName('cantidad').AsFloat*(ModuloBD.Q3.FieldByName('precio_civa').AsFloat)]);


          ModuloBD.Q3.next;
          Fila := Fila + 1;
        end;


        Excel.ActiveWorkbook.SaveAs(DestinoFile, EmptyParam, EmptyParam,
          EmptyParam, EmptyParam, EmptyParam, xlNoChange, EmptyParam,
          EmptyParam, EmptyParam, EmptyParam, 0);
        Excel.Quit;
        Excel.Disconnect;
      end;
    end;




if Font.Color < 0 then Font.color := font.color and $FFFFFF;

//    qrc_NtaAju.Preview;

    FrmRpttominv.hojanueva.preview;

  end;

  FrmRptTomInv.Query1.close;
  FrmRptTomInv.Query2.close;
  FrmRptTomInv.ADOTable1.close;
end;

procedure TFrmFiltroTomainv.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TFrmFiltroTomainv.checkbox2Click(Sender: TObject);
begin
  If CheckBox2.checked then
  begin
    bodega.enabled := true;
  end
  else
  begin
    bodega.enabled := False;
  end;
end;

procedure TFrmFiltroTomainv.checkbox4Click(Sender: TObject);
begin
  if d = 4 then
  begin
    bodega.enabled := False;
    CheckBox2.checked := False;
    chk_grupo.checked := False;

  end;
end;

procedure TFrmFiltroTomainv.FormActivate(Sender: TObject);
begin
  d := 4;
  chkarticuloClick(Sender);
end;

procedure TFrmFiltroTomainv.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  d := 4;
end;

procedure TFrmFiltroTomainv.chkarticuloClick(Sender: TObject);
begin
  If chkarticulo.checked then
  begin
    cbarticulo.enabled := true;
  end
  else
  begin
    cbarticulo.enabled := False;
  end;
end;

procedure TFrmFiltroTomainv.chkProveedorClick(Sender: TObject);
begin

    If chkProveedor.checked
    then cbProveedor.enabled := true
    else cbProveedor.enabled := False;

  end;


procedure TFrmFiltroTomainv.chk_grupoClick(Sender: TObject);
begin
  If chk_grupo.checked then
  begin
    cbx_grupo.enabled := true;
  end
  else
  begin
    cbx_grupo.enabled := False;
  end;
end;

procedure TFrmFiltroTomainv.chk_activosClick(Sender: TObject);
begin
  if chk_activos.checked then
  begin
    Qarticulo.close;
    Qarticulo.SQL.Clear;
    Qarticulo.SQL.add
      ('select id_articulo,nombre from articulo order by nombre');
    Qarticulo.open;
  end
  else
  begin
    Qarticulo.close;
    Qarticulo.SQL.Clear;
    Qarticulo.SQL.add
      ('select id_articulo,nombre from articulo where activo=1 order by nombre');
    Qarticulo.open;
  end;
end;

end.
