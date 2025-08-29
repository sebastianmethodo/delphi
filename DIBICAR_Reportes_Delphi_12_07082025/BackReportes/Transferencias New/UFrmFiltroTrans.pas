unit UFrmFiltroTrans;

interface
                                  
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables,UFrmRptTrans, UFrmRptTransAgrupada,
  ExtCtrls, DBCtrls, Calendar, System.Variants,
  Mask, ComCtrls,decgral,QRExport, Vcl.OleServer, ExcelXP, Data.Win.ADODB,
  QuickRpt, Excel2000;

type
  TFrmFiltroTrans = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Articulo: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Panel4: TPanel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    rbact: TRadioButton;
    rbhist: TRadioButton;
    Hola: TButton;
    Panel5: TPanel;
    chk_EntreBodegas: TCheckBox;
    cbx_BDestino: TDBLookupComboBox;
    cbx_Borigen: TDBLookupComboBox;
    Label7: TLabel;
    Label8: TLabel;
    chk_agrupado: TCheckBox;
    DataSource3: TDataSource;
    DataSource4: TDataSource;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Articulos: TADOQuery;
    qBodega: TADOQuery;
    qBOrigen: TADOQuery;
    qBOrigenid_bodega: TIntegerField;
    qBOrigennombre: TWideStringField;
    qBDestino: TADOQuery;
    IntegerField2: TIntegerField;
    WideStringField1: TWideStringField;
    ArticulosID_ARTICULO: TAutoIncField;
    ArticulosNOMBRE: TWideStringField;
    qrc_RepTransf: TQRCompositeReport;
    cbx_bodega: TDBLookupComboBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox3Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure rbhistClick(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure chk_EntreBodegasClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure qrc_RepTransfAddReports(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTrans: TFrmFiltroTrans;
  d:integer;
implementation

  uses DmBD,shared,UFrmFirma,UFrmAyuda;


{$R *.DFM}

procedure TFrmFiltroTrans.Button1Click(Sender: TObject);
var
    s,check1,check2,check3,check4,filtro,BOrigen,BDestino,BodegaOrigen: string;

   {Variables para Exportacion}
    Hoja:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    DestinoFile,NombreFamilia,Fechas:string;
    s_excel:string;
    SubTotal,Total:real;
    TotalCostoUnit,TotalCantidad:real;
    GeneroArchivo:Boolean;
   {-}
begin
  check1:='';
  check2:='';
  check3:='';
  check4:='';  // entre bodegas
  //Validaciones
  if checkbox1.Checked then//Articulo
      if articulo.Text = '' then begin
          ShowMessage('Debe seleccionar el nombre del Artículo');
          Exit;
      end;

  if CheckBox2.Checked then begin
      if cbx_bodega.Text = '' then begin
          ShowMessage('Debe seleccionar el nombre de la Bodega');
          Exit;
      end;

      BodegaOrigen:=IntToStr(cbx_bodega.KeyValue);
  end;

  if chk_EntreBodegas.Checked then
      if (cbx_bdestino.Text = '') or (cbx_borigen.Text = '') then begin
          ShowMessage('Falta una bodega, para completar el filtro entre bodegas');
          Exit;
      end;


  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if chk_agrupado.Checked then begin
    Application.CreateForm(TFrmRptTransAgrupada,FrmRptTransAgrupada);

    With frmRptTransAgrupada do begin
      Query1.SQL.Clear;
      filtro:='';
      If checkbox3.Checked then begin
        filtro:=' and t.fecha>='''+fechabd(desde.date)+''' and t.fecha<='''+fechabd(hasta.date)+'''';
        fecha.caption:='Fecha del '+fechach(desde.date)+' al '+fechach(hasta.date);
      end;

      If checkbox1.Checked then begin
        filtro:=filtro + ' and dt.id_articulo='+inttostr(articulosid_articulo.value);
        fecha.caption:=fecha.caption+'  Articulo: '+articulosnombre.asstring;
      end;

      If checkbox2.Checked then begin
        BodegaOrigen:=IntToStr(cbx_bodega.KeyValue);
        filtro:=' and t.id_borigen='+BodegaOrigen;
        fecha.caption:=fecha.caption+'  Bodega: '+cbx_bodega.Text;
      end;

      if (chk_EntreBodegas.checked=true) then Begin
        BDestino:=IntToStr(cbx_BDestino.KeyValue);
        BOrigen:=IntToStr(cbx_Borigen.KeyValue);
        filtro:=' and (t.id_borigen='+BOrigen+' and t.id_bdestino='+BDestino+') ';
        fecha.caption:=fecha.caption+'  De: '+cbx_Borigen.text+' a '+cbx_BDestino.text;
      end;

      If rbact.Checked then
      s:= ' select bo.nombre Origen, bd.nombre Destino,a.ID_ARTICULO as id, a.nombre Articulo, dt.unid Unidad, sum(dt.cantidad) Total, Sum(dt.cantidad * a.precio) as costo '
         +' from transferencia t, detalle_transferencia dt, articulo a, bodega bo, bodega bd '
         +' where  t.id_transferencia=dt.id_transferencia and '
         +'   t.id_borigen=bo.id_bodega and '
         +'   t.id_bdestino=bd.id_bodega and '
         +'   dt.id_articulo=a.id_articulo '
         + filtro
         +' group by bo.nombre,bd.nombre,a.ID_ARTICULO, a.nombre, dt.unid '
         +' order by Origen,Destino,Articulo '
      else
      s:= ' select bo.nombre Origen, bd.nombre Destino,a.ID_ARTICULO as id, a.nombre Articulo, dt.unid Unidad, sum(dt.cantidad) Total, Sum(dt.cantidad * a.precio) as costo '
         +' from transferenciahist t, det_transferhist dt, articulo a, bodega bo, bodega bd '
         +' where  t.id_transferencia=dt.id_transferencia and '
         +'   t.id_borigen=bo.id_bodega and '
         +'   t.id_bdestino=bd.id_bodega and '
         +'   dt.id_articulo=a.id_articulo '
         + filtro
         +' group by bo.nombre,bd.nombre,a.ID_ARTICULO, a.nombre, dt.unid '
         +' order by Origen,Destino,Articulo ';

////////////////////////////AGREGO EXPORTACION EXCEL
 FechaHoy.caption:=Fechabd(date);
      Query1.SQL.add(s);
      Query1.open;
      s_excel:=s;
      if chk_excel.Checked then begin
              s:='select nombre, direccion,telefono from conf_sistema';
              PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
              NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
              DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
              TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
              SaveDialog1.FileName:='TransferenciasAgrupadas'+Fechas+'.xls';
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

                    {
                      Con esto oculto el archivo que se esta generando
                      01/04/2020
                      by A.N.
                    }
                    Excel.Visible[0]:=False;

                    // Apuntamos a la primera hoja y le cambiamos el nombre
                    Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
                    Hoja.Name := 'Trans Agrupadas';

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

                    Hoja.Cells.Item[3, 1] := 'Teléfono: '+TelefonoLocal;
                    Hoja.Range['A3','C3'].MergeCells := True;
                    Hoja.Range['A3','C3'].Font.Bold := True;
                    Hoja.Range['A3','C3'].Font.Color := clBlack;
                    Hoja.Range['A3','C3'].Borders.Color := clBlack;
                    Hoja.Range['A3','C3'].Interior.Color := clMoneyGreen;

                    Hoja.Cells.Item[4, 1] := 'Rango de Fechas: '+Fechas;
                    Hoja.Range['A4','C4'].MergeCells := True;
                    Hoja.Range['A4','C4'].Font.Bold := True;
                    Hoja.Range['A4','C4'].Font.Color := clBlack;
                    Hoja.Range['A4','C4'].Borders.Color := clBlack;
                    Hoja.Range['A4','C4'].Interior.Color := clMoneyGreen;

                    //TITULO DEL REPORTE
                    Hoja.Cells.Item[6, 1] := 'REPORTE DE TRANSFERENCIAS';
                    Hoja.Range['A6','G6'].Font.Bold := True;
                    Hoja.Range['A6','G6'].Font.Color := clBlack;
                    Hoja.Range['A6','G6'].MergeCells := True;
                    Hoja.Range['A6','G6'].Borders.Color := clBlack;
                    Hoja.Range['A6','G6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','G6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'Bodega Origen';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['A7','A7'].WrapText := True;

                    Hoja.Cells.Item[7, 2] := 'Bodega Destino';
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


                    Hoja.Cells.Item[7, 4] := 'Articulo';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;

                    Hoja.Cells.Item[7, 5] := 'Cantidad';
                    Hoja.Range['E7','E7'].Font.Bold := True;
                    Hoja.Range['E7','E7'].Font.Color := clBlack;
                    Hoja.Range['E7','E7'].Borders.Color := clBlack;
                    Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E7','E7'].WrapText := True;

                    Hoja.Cells.Item[7, 6] := 'Unidad';
                    Hoja.Range['F7','F7'].Font.Bold := True;
                    Hoja.Range['F7','F7'].Font.Color := clBlack;
                    Hoja.Range['F7','F7'].Borders.Color := clBlack;
                    Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F7','F7'].WrapText := True;

                    Hoja.Cells.Item[7, 7] := 'Costo Total';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G7','G7'].WrapText := True;

                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 24;  {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 24; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 12; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 50; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 9;  {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 25; {7}

                    ModuloBD.Q1.Close;
                    ModuloBD.Q1.SQL.Clear;
                    ModuloBD.Q1.SQL.Add(s_excel);
                    ModuloBD.Q1.Open;

                    Fila:=8;
                    SubTotal:=0;
                    Total:=0;
                    TotalCostoUnit:=0;
                    TotalCantidad:=0;
                    while Not(ModuloBD.Q1.Eof) do begin
                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       TotalCostoUnit:=ModuloBD.Q1.FieldByName('costo').AsFloat+TotalCostoUnit;
                       TotalCantidad:=ModuloBD.Q1.FieldByName('total').AsFloat+TotalCantidad;
                       SubTotal:=ModuloBD.Q1.FieldByName('costo').AsFloat;
                       Total:=Total+SubTotal;

                       Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('origen').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('destino').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('ID').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('ARTICULO').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] :=FormatFloat('0.000', ModuloBD.Q1.FieldByName('total').AsFloat*1.19);
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('unidad').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := FormatFloat('0.000', ModuloBD.Q1.FieldByName('costo').Asfloat*1.19);
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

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
///
///
      quickrep1.preview;
    end;

    exit;
  end;


  If not qBodega.eof then begin
    s:='DELETE FROM bodega_tmp';
    PQueryADO(ModuloBD.qSS,s,'e','informe transferecia');

    qBodega.First;

    While not qBodega.eof do begin
      s:='INSERT INTO bodega_tmp (id_bodega,nombre,descripcion) VALUES ('''+qbodega.FieldByName('id_bodega').AsString+''','''+qbodega.FieldByName('nombre').AsString+''','''+qbodega.FieldByName('descripcion').AsString+''')';
      PQueryADO(ModuloBD.qSS,s,'e','informe transferecia');
      qBodega.Next;
    end;
  end;


  Application.CreateForm(TFrmRptTransfer,FrmRptTransfer);
  FrmRptTransfer.fecha.caption:='';

  if (rbact.checked) then begin
    if (checkbox1.checked=true) then
      check1:=' and articulo.id_articulo='+inttostr(articulosid_articulo.value);
    if (checkbox2.checked=true) then
    begin

      check2:=' and transferencia.id_borigen='+BodegaOrigen;
    end;

    if (checkbox3.checked=true) then begin
       check3:=' and transferencia.fecha>='''+fechabd(desde.date)+''' and transferencia.fecha<='''+fechabd(hasta.date)+'''';
       FrmRptTransfer.fecha.caption:='Desde:'+fechach(desde.date)+' - Hasta:'+fechach(hasta.date);
    end;

    if (chk_EntreBodegas.checked=true) then
     Begin
        BDestino:=IntToStr(cbx_BDestino.KeyValue);
        BOrigen:=IntToStr(cbx_Borigen.KeyValue);
//      check4:=' and (transferencia.id_borigen='+IntToStr(cbx_Borigen.KeyValue)+' and transferencia.id_bdestino='+IntToStr(cbx_BDestino.KeyValue)+')';
        check4:=' and (transferencia.id_borigen='+BOrigen+' and transferencia.id_bdestino='+BDestino+')';
     End;

  end else begin
      if (checkbox1.checked=true) then
        check1:=' and articulo.id_articulo='+inttostr(articulosid_articulo.value);
      if (checkbox2.checked=true) then
      Begin
       BodegaOrigen:=IntToStr(cbx_bodega.KeyValue);
        check2:=' and transferenciahist.id_borigen='+BodegaOrigen;

      End;
      if (checkbox3.checked=true) then begin
        check3:=' and transferenciahist.fecha>='''+fechabd(desde.date)+''' and transferenciahist.fecha<='''+fechabd(hasta.date)+'''';
        FrmRptTransfer.fecha.caption:='Desde:'+fechach(desde.date)+' - Hasta:'+fechach(hasta.date);
      end;

      if (chk_EntreBodegas.checked=true) then
      Begin
         BDestino:=IntToStr(cbx_BDestino.KeyValue);
         BOrigen:=IntToStr(cbx_Borigen.KeyValue);
        check4:=' and (transferenciahist.id_borigen='+BOrigen+' and '+'transferenciahist.id_bdestino='+BDestino+') ';
      End;
  end;


  if rbact.checked then begin
    s:=' SELECT DISTINCT'
      +' transferencia.id_transferencia,'
      +' transferencia.Descripcion,'
      +' transferencia.Fecha,'
      +' detalle_transferencia.ID_ARTICULO,'
      +' articulo.NOMBRE,'
      +' detalle_transferencia.CANTIDAD,'
      +' unidad.ABREV,'
      +'  (detmovart.costounit) as costounit,'
      +' (detalle_transferencia.CANTIDAD*detmovart.costounit) as SubTotal,'
      +' o.NOMBRE AS Bodega_Origen,'
      +' d.NOMBRE AS Bodega_Destino, transferencia.ID_BDESTINO '
      +' FROM'
      +' transferencia'
      +' Left Join detalle_transferencia ON transferencia.ID_TRANSFERENCIA = detalle_transferencia.ID_TRANSFERENCIA'
      +' Left Join articulo ON detalle_transferencia.ID_ARTICULO = articulo.ID_ARTICULO'
      +' Left Join detmovart ON transferencia.id_mov = detmovart.ID_mov AND detmovart.ID_articulo = detalle_transferencia.ID_ARTICULO'
      +' Left Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
      +' Left Join unidad ON conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD'
      +' Left Join bodega o ON transferencia.ID_BORIGEN = o.ID_BODEGA'
      +' Left Join bodega d ON transferencia.ID_BDESTINO = d.ID_BODEGA'
      +' WHERE '
      +' detmovart.Mov =  ''1'' '
      + check1
      + check2
      + check3
      + check4
      +' order by transferencia.id_transferencia ';
  end  else  begin
    s:=' SELECT DISTINCT'
      +' transferenciahist.id_transferencia,'
      +' transferenciahist.Descripcion,'
      +' transferenciahist.Fecha,'
      +' det_transferhist.ID_ARTICULO,'
      +' articulo.NOMBRE,'
      +' det_transferhist.CANTIDAD,'
      +' unidad.ABREV,'
      +'  (detmovart.costounit) as costounit,'
      +' (det_transferhist.CANTIDAD*detmovart.costounit) as SubTotal,'
      +' o.NOMBRE AS Bodega_Origen,'
      +' d.NOMBRE AS Bodega_Destino, transferenciahist.ID_BDESTINO '
      +' FROM'
      +' transferenciahist'
      +' Left Join det_transferhist ON transferenciahist.ID_TRANSFERENCIA = det_transferhist.ID_TRANSFERENCIA'
      +' Left Join articulo ON det_transferhist.ID_ARTICULO = articulo.ID_ARTICULO'
      +' Left Join detmovart ON transferenciahist.id_mov = detmovart.ID_mov AND detmovart.ID_articulo = det_transferhist.ID_ARTICULO'
      +' Left Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
      +' Left Join unidad ON conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD'
      +' Left Join bodega o ON transferenciahist.ID_BORIGEN = o.ID_BODEGA'
      +' Left Join bodega d ON transferenciahist.ID_BDESTINO = d.ID_BODEGA'
      +' WHERE '
      +' detmovart.Mov =  ''1'' '
      + check1
      + check2
      + check3
      + check4
      +' order by transferenciahist.ID_BDESTINO, transferenciahist.ID_TRANSFERENCIA ';

  end;
  s_excel:=s;

  FrmRptTransfer.ADOQuery1.sql.clear;
  FrmRptTransfer.ADOQuery1.sql.add(s);
  FrmRptTransfer.ADOQuery1.open;


  if FrmRptTransfer.ADOQuery1.EOF then
    showmessage('No hay Datos Disponibles!!!')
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
              SaveDialog1.FileName:='Transferencias'+Fechas+'.xls';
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

                    {
                      Con esto oculto el archivo que se esta generando
                      01/04/2020
                      by A.N.
                    }
                    Excel.Visible[0]:=False;

                    // Apuntamos a la primera hoja y le cambiamos el nombre
                    Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
                    Hoja.Name := 'Transferencias';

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

                    Hoja.Cells.Item[3, 1] := 'Teléfono: '+TelefonoLocal;
                    Hoja.Range['A3','C3'].MergeCells := True;
                    Hoja.Range['A3','C3'].Font.Bold := True;
                    Hoja.Range['A3','C3'].Font.Color := clBlack;
                    Hoja.Range['A3','C3'].Borders.Color := clBlack;
                    Hoja.Range['A3','C3'].Interior.Color := clMoneyGreen;

                    Hoja.Cells.Item[4, 1] := 'Rango de Fechas: '+Fechas;
                    Hoja.Range['A4','C4'].MergeCells := True;
                    Hoja.Range['A4','C4'].Font.Bold := True;
                    Hoja.Range['A4','C4'].Font.Color := clBlack;
                    Hoja.Range['A4','C4'].Borders.Color := clBlack;
                    Hoja.Range['A4','C4'].Interior.Color := clMoneyGreen;

                    //TITULO DEL REPORTE
                    Hoja.Cells.Item[6, 1] := 'REPORTE DE TRANSFERENCIAS';
                    Hoja.Range['A6','K6'].Font.Bold := True;
                    Hoja.Range['A6','K6'].Font.Color := clBlack;
                    Hoja.Range['A6','K6'].MergeCells := True;
                    Hoja.Range['A6','K6'].Borders.Color := clBlack;
                    Hoja.Range['A6','K6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','K6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'Nº Transf.';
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

                    Hoja.Cells.Item[7, 4] := 'Descripción Transferencia';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;


                    Hoja.Cells.Item[7, 5] := 'Fecha';
                    Hoja.Range['E7','E7'].Font.Bold := True;
                    Hoja.Range['E7','E7'].Font.Color := clBlack;
                    Hoja.Range['E7','E7'].Borders.Color := clBlack;
                    Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E7','E7'].WrapText := True;

                    Hoja.Cells.Item[7, 6] := 'Código Artículo';
                    Hoja.Range['F7','F7'].Font.Bold := True;
                    Hoja.Range['F7','F7'].Font.Color := clBlack;
                    Hoja.Range['F7','F7'].Borders.Color := clBlack;
                    Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F7','F7'].WrapText := True;

                    Hoja.Cells.Item[7, 7] := 'Nombre Artículo';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G7','G7'].WrapText := True;

                    Hoja.Cells.Item[7, 8] := 'Cantidad';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['H7','H7'].WrapText := True;

                    Hoja.Cells.Item[7, 9] := 'Unidad';
                    Hoja.Range['I7','I7'].Font.Bold := True;
                    Hoja.Range['I7','I7'].Font.Color := clBlack;
                    Hoja.Range['I7','I7'].Borders.Color := clBlack;
                    Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I7','I7'].WrapText := True;

                    Hoja.Cells.Item[7, 10] := 'Costo c/IVA';
                    Hoja.Range['J7','J7'].Font.Bold := True;
                    Hoja.Range['J7','J7'].Font.Color := clBlack;
                    Hoja.Range['J7','J7'].Borders.Color := clBlack;
                    Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['J7','J7'].WrapText := True;

                    Hoja.Cells.Item[7, 11] := 'Costo Total';
                    Hoja.Range['K7','K7'].Font.Bold := True;
                    Hoja.Range['K7','K7'].Font.Color := clBlack;
                    Hoja.Range['K7','K7'].Borders.Color := clBlack;
                    Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['K7','K7'].WrapText := True;

                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 9;  {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 24; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 24; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 50; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 9;  {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 35; {7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 12; {8}
                    Hoja.Range['I1','I1'].ColumnWidth:= 9;  {9}
                    Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                    Hoja.Range['K1','K1'].ColumnWidth:= 12; {11}

                    ModuloBD.Q1.Close;
                    ModuloBD.Q1.SQL.Clear;
                    ModuloBD.Q1.SQL.Add(s_excel);
                    ModuloBD.Q1.Open;

                    Fila:=8;
                    SubTotal:=0;
                    Total:=0;
                    TotalCostoUnit:=0;
                    TotalCantidad:=0;
                    while Not(ModuloBD.Q1.Eof) do begin
                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       TotalCostoUnit:=(ModuloBD.Q1.FieldByName('costounit').AsFloat*1.19)+TotalCostoUnit;
                       TotalCantidad:=ModuloBD.Q1.FieldByName('cantidad').AsFloat+TotalCantidad;
                       SubTotal:=ModuloBD.Q1.FieldByName('subtotal').AsFloat;
                       Total:=Total+SubTotal;

                       Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('id_transferencia').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('bodega_origen').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('bodega_destino').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('descripcion').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('fecha').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('id_articulo').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('nombre').AsString;
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 8] := ModuloBD.Q1.FieldByName('cantidad').AsString;
                       Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 9] := ModuloBD.Q1.FieldByName('abrev').AsString;
                       Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 10] :=formatfloat('0', ModuloBD.Q1.FieldByName('costounit').AsFloat*1.19);
                       Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 11] := Format('%12.2f', [SubTotal]);
                       Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;


                       ModuloBD.Q1.Next;
                       Fila:=Fila+1;
                    end;

                    Hoja.Cells.Item[fila, 1] := 'TOTALES';
                    Hoja.Cells.Item[fila, 8] := Format('%12.2f', [TotalCantidad]);
                    Hoja.Cells.Item[fila, 10] := Format('%12.2f', [TotalCostoUnit]);
                    Hoja.Cells.Item[fila, 11] := Format('%12.2f', [Total]);

                    Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, 0);

                    Excel.Quit;
                    Excel.Disconnect;
              end;
          end;

       FrmRptTransfer.ADOtable1.open;
       //FrmRptTransfer.quickrep1.preview;
       qrc_RepTransf.Preview;
  end;
  //FrmRptTransfer.QuickRep1.ExportToFilter(TQRAsciiExportFilter.Create('Transferencias.txt'));

  FrmRptTransfer.ADOQuery1.close;
  FrmRptTransfer.ADOTable1.close;
end;

procedure TFrmFiltroTrans.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroTrans.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
if checkbox1.checked=true then
   articulo.Enabled:=true else articulo.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroTrans.checkbox2Click(Sender: TObject);
begin
    if checkbox2.Checked then
      cbx_bodega.Enabled:=True
    else
       cbx_bodega.Enabled:=False;
end;

procedure TFrmFiltroTrans.checkbox3Click(Sender: TObject);
begin
if d=0 then begin
if checkbox3.checked=true then
   begin
     desde.enabled:=true;
      hasta.enabled:=true;
   end else
   begin
     desde.enabled:=false;
     hasta.enabled:=false;
   end;
   checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroTrans.checkbox4Click(Sender: TObject);
begin
//if d=4 then begin
    articulo.Enabled:=false;
    cbx_bodega.Enabled:=false;
    desde.enabled:=false;
    hasta.enabled:=false;
    checkbox1.checked:=false;
    checkbox2.checked:=false;
    checkbox3.checked:=false;
    chk_EntreBodegas.Checked:=False;
//checkbox4.checked:=false;

//end;
end;



procedure TFrmFiltroTrans.FormActivate(Sender: TObject);
var
i:integer;
begin
d:=4;
FrmRptTransfer.ADOTable1.open;
FormatSettings.ShortDateFormat:='DD/MM/YYYY';
end;



procedure TFrmFiltroTrans.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroTrans.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroTrans.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroTrans.FormCreate(Sender: TObject);
begin
Application.CreateForm(TFrmRptTransfer,FrmRptTransfer);
desde.Date:=date;
hasta.date:=date;

end;

procedure TFrmFiltroTrans.hastaExit(Sender: TObject);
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

procedure TFrmFiltroTrans.rbhistClick(Sender: TObject);
begin
FrmRptTransfer.ADOQuery1.SQL.Clear;
FrmRptTransfer.ADOQuery1.SQL.Add('SELECT * '
+'FROM Detalle_Transferencia ,Articulo , '
+'Bodega_tmp , Transferencia , '
+' Bodega, Conversion_Unid C, Unidad U '
+'WHERE ( Articulo.Id_articulo = Detalle_Transferencia.Id_Articulo ) '
+'AND ( Detalle_Transferencia.Id_Transferencia = Transferencia.Id_transferencia ) '
+'AND ( Bodega_tmp.Id_bodega = Transferencia.Id_bdestino ) '
+'AND ( Bodega.Id_bodega = Transferencia.Id_borigen ) '
+'And (C.Id_Articulo=Detalle_Transferencia.Id_Articulo) '
+'And (C.Id_Unid_Inventario=U.Id_Unidad) '
+'order by Transferencia.Id_transferencia ');

FrmRptTransfer.ADOQuery1.open;

end;

procedure TFrmFiltroTrans.HolaClick(Sender: TObject);
begin
//Application.HelpJump('reporte_transferencias');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFiltroTrans.qrc_RepTransfAddReports(Sender: TObject);
begin
  qrc_RepTransf.Reports.add(FrmRptTransfer.quickrep1);
  qrc_RepTransf.Reports.add(FrmFirma.qrp_Firma);

end;

procedure TFrmFiltroTrans.chk_EntreBodegasClick(Sender: TObject);
begin
  checkbox4.checked:=false;
  checkbox2.checked:=false;

  If chk_EntreBodegas.Checked then begin
    cbx_Borigen.enabled:=true;
    cbx_BDestino.enabled:=true;
  end else begin
    cbx_Borigen.enabled:=false;
    cbx_BDestino.enabled:=false;
  end;

end;

end.
