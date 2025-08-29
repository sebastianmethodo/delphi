unit UFrmMantenedorStock;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Vcl.XPMan,
  Vcl.DBLookup, Vcl.DBCtrls, Vcl.Mask, Vcl.ComCtrls,  ComObj, shared,
  Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, Vcl.OleServer, ExcelXP, Excel2000, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TFrmMantenedorStock = class(TForm)
    GroupBox1: TGroupBox;
    Bodega: TDBLookupComboBox;
    DataBodega: TDataSource;
    Articulo: TDBLookupComboBox;
    DataArticulo: TDataSource;
    DBResultado: TDBGrid;
    DataStockBodega: TDataSource;
    Descargar: TcxButton;
    CargaMasiva: TPanel;
    Buscar: TcxButton;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Button2: TcxButton;
    Button3: TcxButton;
    Excel: TExcelApplication;
    OpenDialog1: TOpenDialog;
    Button1: TcxButton;
    Memo1: TMemo;
    Guardar: TSaveDialog;
    LblBodega: TLabel;
    ComboBodega: TDBLookupComboBox;
    AllBodega: TRadioButton;
    XBodega: TRadioButton;
    Button4: TcxButton;
    RBodega: TRadioButton;
    RArticulo: TRadioButton;
    qSS_Bodega: TADOQuery;
    qSS_Articulo: TADOQuery;
    ProgressBar1: TProgressBar;
    procedure FormActivate(Sender: TObject);
    procedure DescargarClick(Sender: TObject);
    procedure BuscarClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure AllBodegaClick(Sender: TObject);
    procedure XBodegaClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure RBodegaClick(Sender: TObject);
    procedure RArticuloClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMantenedorStock: TFrmMantenedorStock;

implementation

{$R *.dfm}
uses
UFrmEdicionStockMinMax, DmBD;
procedure TFrmMantenedorStock.AllBodegaClick(Sender: TObject);
begin
if AllBodega.Checked then
 begin
   LblBodega.Enabled:=False;
   ComboBodega.KeyValue:=-1;
   ComboBodega.Enabled:=False;
   AllBodega.Checked:=True;
 end;
end;

procedure TFrmMantenedorStock.BuscarClick(Sender: TObject);
begin

   if RBodega.Checked then begin

      if Bodega.Text='' then begin

         Application.Title:='Aviso';
         ShowMessage('Debe Seleccionar Bodega');
         Exit;

      end;

      Application.CreateForm(TFrmEdicionStockMinMax,FrmEdicionStockMinMax);
      FrmEdicionStockMinMax.Label1.Caption:='Bodega';
      FrmEdicionStockMinMax.Txt_bodega.Caption:=Bodega.Text;
      FrmEdicionStockMinMax.Txt_Codigo.Caption:=IntToStr(Bodega.KeyValue);
      FrmEdicionStockMinMax.ShowModal;
      FrmEdicionStockMinMax.Destroy;

   end;

   if RArticulo.Checked then begin

      if Articulo.Text='' then begin

         Application.Title:='Aviso';
         ShowMessage('Debe Seleccionar Artículo');
         Exit;

      end;

      Application.CreateForm(TFrmEdicionStockMinMax,FrmEdicionStockMinMax);
      FrmEdicionStockMinMax.Label1.Caption:='Artículo';
      FrmEdicionStockMinMax.Txt_bodega.Caption:=Articulo.Text;
      FrmEdicionStockMinMax.Txt_Codigo.Caption:=IntToStr(Articulo.KeyValue);
      FrmEdicionStockMinMax.ShowModal;
      FrmEdicionStockMinMax.Destroy;

   end;

end;

procedure TFrmMantenedorStock.Button1Click(Sender: TObject);
begin
 CargaMasiva.Visible:=False;
 CargaMasiva.SendToBack;
end;

procedure TFrmMantenedorStock.Button2Click(Sender: TObject);
var

   Excel, WrkS, WrkB : OLEVariant;

   Row, Col : Integer;

   J,I,Rows,Cols, Hojas : Integer;

   Extension,id_bodega,S,nombre_hoja,ruta,stock_min,stock_max,stock_quiebre,id_Articulo : String;

   TodoOK:Boolean;

begin

   TodoOK:=True;

   //Cargo la ruta del archivo a validar
   if OpenDialog1.Execute then begin

      try

         ruta:=OpenDialog1.FileName;

      except

         Exit;

      end;


   end;

   Extension := UpperCase(ExtractFileExt(OpenDialog1.FileName));

   if (Extension<>'.XLS') and (Extension<>'.XLSX') then begin

      Application.Title:='Aviso';
      ShowMessage('Extensión del no es valida');
      Exit;

   end;

   Memo1.Lines.Add('Comienza Carga Archivo ');
   Memo1.Lines.Add(Ruta);

   Excel := CreateOleObject('Excel.Application');
   Excel.Visible :=False;

   WrkB := Excel.Workbooks.Open(ruta);

   Hojas:=WrkB.Sheets.Count;

   // Valido los Stock a Cargar
   for I := 1 to Hojas -1 do begin

      WrkS := WrkB.Worksheets[I];
      Cols := WrkS.UsedRange.Columns.Count;
      Rows := WrkS.UsedRange.Rows.Count;

      nombre_hoja:= WrkS.name;

      for J := 2 to Rows do begin

         // asigno valores de cada celda a una variable
         Stock_min     := WrkS.Cells[J,5].Value;
         Stock_max     := WrkS.Cells[J,6].Value;
         Stock_quiebre := WrkS.Cells[J,4].Value;
         id_Articulo   := WrkS.Cells[J,1].Value;

         if StrToint(Stock_quiebre)<=StrToint(Stock_min) then begin

            Memo1.Lines.Add('Error Stock Reposición '+id_Articulo);
            Memo1.Lines.Add('Hoja '+nombre_hoja);
            Memo1.Lines.Add('Deber ser Mayor al Mínimo');
            Memo1.Lines.Add('---------------------------------');

         end;

         if StrToint(Stock_quiebre)>=StrToint(Stock_max) then begin

            Memo1.Lines.Add('Error Stock Reposición '+id_Articulo);
            Memo1.Lines.Add('Hoja '+nombre_hoja);
            Memo1.Lines.Add('Deber ser Menor al Máximo');
            Memo1.Lines.Add('---------------------------------');

         end;

         if StrToint(Stock_min)>=StrToint(Stock_max) then begin

            Memo1.Lines.Add('Error Stock Mínimo '+id_Articulo+' ');
            Memo1.Lines.Add('Hoja '+nombre_hoja);
            Memo1.Lines.Add('Deber ser Menor al Máximo');
            Memo1.Lines.Add('---------------------------------');

         end;

      end;

   end;

   if TodoOK=False then begin

      Application.Title:='Aviso';
      ShowMessage('Existe un error en la carga'+Chr(13)+'Debe ser corregida');
      Exit;

   end;

   // Recorro cada hojas
   for I := 1 to Hojas -1 do begin

      WrkS := WrkB.Worksheets[I];
      Cols := WrkS.UsedRange.Columns.Count;
      Rows := WrkS.UsedRange.Rows.Count;

      nombre_hoja:= WrkS.name;

      if (Cols>6) or (Cols<6) then begin

         Memo1.Lines.Add('Error Estructura de Columnas No Valida Hoja '+nombre_hoja);
         Memo1.Lines.Add('Se detiene la carga del archivo...');
         Exit;

      end;

      // Obtengo el id_bodega segun nombre de la hoja
      s := 'select id_bodega from bodega where nombre='''+nombre_hoja+'''';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;

      if not ModuloBD.qSS_Query1.Eof then begin

         id_bodega:=Trim(ModuloBD.qSS_Query1.FieldByName('id_bodega').AsString);

         for J := 2 to Rows do begin

            Stock_min     := WrkS.Cells[J,5].Value;
            Stock_max     := WrkS.Cells[J,6].Value;
            Stock_quiebre := WrkS.Cells[J,4].Value;
            id_Articulo   := WrkS.Cells[J,1].Value;

            if StrToInt(stock_min)>=StrToInt(stock_max) then begin

               Memo1.Lines.Add('Error Stock Máximo es menor al Mínimo Código ID Artículo '+id_Articulo+' Hoja '+nombre_hoja);

            end;

            S := 'Update stock_bodega set squiebre='+Stock_quiebre+',smin='+Stock_min
               + ',smax='+Stock_max+', subida_cloud=0 Where id_articulo='+id_articulo
               + ' and id_bodega='+id_bodega;

            ModuloBD.qSS_QInsert.Close;
            ModuloBD.qSS_QInsert.SQL.Clear;
            ModuloBD.qSS_QInsert.SQL.Add(s);

            try

               ModuloBD.qSS_QInsert.ExecSQL;

            except

               Memo1.Lines.Add('No se pudo actualizar Codigo ID '+id_articulo+' Hoja '+nombre_hoja);

            end;

            ProgressBar1.StepBy(1);

         end;

      end
      else Memo1.Lines.Add('Bodega '+nombre_hoja+'. No existe');

   end;

   ProgressBar1.Position := 0;

   Application.Title:='Aviso';
   ShowMessage('Actualización Finalizada');

end;

procedure TFrmMantenedorStock.Button3Click(Sender: TObject);
var

   s, pagina, FileExterno, nombre_pagina : string;

   Hoja, Hoja1, Hoja2, Hoja3, Hoja4, Hoja5, Hoja6, Hoja7 : _WorkSheet;

   color, hojabuenos, hojamalos : OleVariant;

   registros, fila, fila1, fila2, i : integer;

begin

   Application.Title:='Advertencia';

   if MessageDlg('Cierre todos los documentos excel, ya que podría perder información'
               + Chr(13)
               + '¿DESEA CONTINUAR?',mtCustom, [mbYes, mbNo], 0) = mrNo
   then begin

      exit;

   end;

   /// Obentengo la cantidad de regisrstro para generar las hojas
   if   AllBodega.Checked
   then s := 'Select count(id_bodega) as cantidad from bodega where merma = 0'
   else s := 'Select count(id_bodega) as cantidad from bodega where Id_bodega = ' + IntToStr(ComboBodega.KeyValue);

   ModuloBD.qSS_Query1.Close;

   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.Add(s);
   ModuloBD.qSS_Query1.Open;

   registros := ModuloBD.qSS_Query1.FieldByName('cantidad').AsInteger;

   /// Le permito elegit donde desea guardar el archivo
   Guardar.InitialDir:=ExtractFilePath(ParamStr(0));

   if   AllBodega.Checked
   then Guardar.FileName:='Stock_Bodega.xlsx'  /// Nombre por defecto
   else Guardar.FileName:='Stock_Bodega_'+ComboBodega.Text+'.xlsx';  /// Nombre por defecto

   if   Guardar.Execute
   then FileExterno:=Guardar.FileName
   else Exit;

   color := clWhite;

   FILA  := 1;
   FILA1 := 1;
   FILA2 := 1;

   Excel.Connect;

   Excel.Workbooks.Close(0);

   Excel.Workbooks.Add(Null, 0 );

   Excel.Sheets.Add(Null,Null,IntToStr(registros),xlWorksheet,0 );

   if   AllBodega.Checked
   then s := 'Select id_bodega,nombre from bodega where merma=0 order by id_bodega ASC'
   else s := 'Select id_bodega,nombre from bodega where Id_bodega='+IntToStr(ComboBodega.KeyValue);

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.Add(s);
   ModuloBD.qSS_Query1.Open;

   i:=1;

   while not ModuloBD.qSS_Query1.Eof do begin

      // Inicializo las hojas según posición
      Hoja :=Excel.Worksheets.Item[i] as _WorkSheet;
      Excel.Visible[i]:=False;

      // Modifico nombre de la hoja
      Hoja.Name:=Trim(ModuloBD.qSS_Query1.FieldByName('nombre').AsString);

      // Seteo las columnas con los títulos
      Hoja.Cells.Item[1, 1] := 'Código';
      Hoja.Range['A1','A1'].Font.Bold := True;
      Hoja.Range['A1','A1'].Font.Color := clBlack;
      Hoja.Range['A1','A1'].Borders.Color := clBlack;
      Hoja.Range['A1','A1'].Interior.Color := clMoneyGreen;
      Hoja.Range['A1','A1'].HorizontalAlignment := xlCenter;

      Hoja.Cells.Item[1, 2] := 'Nombre';
      Hoja.Range['B1','B1'].Font.Bold := True;
      Hoja.Range['B1','B1'].Font.Color := clBlack;
      Hoja.Range['B1','B1'].Borders.Color := clBlack;
      Hoja.Range['B1','B1'].Interior.Color := clMoneyGreen;
      Hoja.Range['B1','B1'].HorizontalAlignment := xlCenter;

      Hoja.Cells.Item[1,3] := 'Unidad';
      Hoja.Range['C1','C1'].Font.Bold := True;
      Hoja.Range['C1','C1'].Font.Color := clBlack;
      Hoja.Range['C1','C1'].Borders.Color := clBlack;
      Hoja.Range['C1','C1'].Interior.Color := clMoneyGreen;
      Hoja.Range['C1','C1'].HorizontalAlignment := xlCenter;

      Hoja.Cells.Item[1,4] := 'Stock Reposición';
      Hoja.Range['D1','D1'].Font.Bold := True;
      Hoja.Range['D1','D1'].Font.Color := clBlack;
      Hoja.Range['D1','D1'].Borders.Color := clBlack;
      Hoja.Range['D1','D1'].Interior.Color := clMoneyGreen;
      Hoja.Range['D1','D1'].HorizontalAlignment := xlCenter;

      Hoja.Cells.Item[1,5] := 'Stock Mínimo';
      Hoja.Range['E1','E1'].Font.Bold := True;
      Hoja.Range['E1','E1'].Font.Color := clBlack;
      Hoja.Range['E1','E1'].Borders.Color := clBlack;
      Hoja.Range['E1','E1'].Interior.Color := clMoneyGreen;
      Hoja.Range['E1','E1'].HorizontalAlignment := xlCenter;

      Hoja.Cells.Item[1,6] := 'Stock Máximo';
      Hoja.Range['F1','F1'].Font.Bold := True;
      Hoja.Range['F1','F1'].Font.Color := clBlack;
      Hoja.Range['F1','F1'].Borders.Color := clBlack;
      Hoja.Range['F1','F1'].Interior.Color := clMoneyGreen;
      Hoja.Range['F1','F1'].HorizontalAlignment := xlCenter;

      /// Cargo datos en la hoja seleccionada por posición
      s := 'select ar.id_Articulo as id,ar.nombre as nombre,u.ABREV as unidad, sb.squiebre as critico, sb.smin as minimo, sb.smax as maximo '
         + 'from articulo ar,stock_bodega sb,conversion_unid cu,unidad u '
         + 'where sb.ID_ARTICULO=ar.ID_ARTICULO and ar.ID_ARTICULO=cu.ID_ARTICULO '
         + 'and u.ID_UNIDAD=cu.ID_UNID_INVENTARIO and sb.id_bodega = ' + ModuloBD.qSS_Query1.FieldByName('id_bodega').AsString;

      ModuloBD.qSS_QInsert.Close;
      ModuloBD.qSS_QInsert.SQL.Clear;
      ModuloBD.qSS_QInsert.SQL.Add(s);
      ModuloBD.qSS_QInsert.Open;

      fila:=2;

      ProgressBar1.Position := 0;
      ProgressBar1.Min      := 0;
      ProgressBar1.Max      := ModuloBD.qSS_QInsert.RecordCount;

      while not(ModuloBD.qSS_QInsert.Eof) do begin

         Hoja.Cells.Item[fila,1] := ModuloBD.qSS_QInsert.FieldByName('id').AsString;
         Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;
         Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].HorizontalAlignment :=xlRight;

         Hoja.Cells.Item[fila,2] := ModuloBD.qSS_QInsert.FieldByName('nombre').AsString;
         Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;
         Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].HorizontalAlignment :=xlRight;

         Hoja.Cells.Item[fila,3] := ModuloBD.qSS_QInsert.FieldByName('unidad').AsString;
         Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;
         Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].HorizontalAlignment :=xlRight;

         Hoja.Cells.Item[fila,4] := ModuloBD.qSS_QInsert.FieldByName('critico').AsString;
         Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;
         Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].HorizontalAlignment :=xlRight;

         Hoja.Cells.Item[fila,5] := ModuloBD.qSS_QInsert.FieldByName('minimo').AsString;
         Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;
         Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].HorizontalAlignment :=xlRight;

         Hoja.Cells.Item[fila,6] := ModuloBD.qSS_QInsert.FieldByName('maximo').AsString;
         Hoja.Range['E'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;
         Hoja.Range['E'+inttostr(fila),'F'+inttostr(fila)].HorizontalAlignment :=xlRight;

         fila:=Fila+1;

         ProgressBar1.StepBy(1);

         ModuloBD.qSS_QInsert.Next;

      end;

      // seteo el ancho de las columnas segun informacion de la celda Autosize
      Hoja.Range['A1','A1'].EntireColumn.AutoFit;
      Hoja.Range['B1','B1'].EntireColumn.AutoFit;
      Hoja.Range['C1','C1'].EntireColumn.AutoFit;
      Hoja.Range['D1','D1'].EntireColumn.AutoFit;
      Hoja.Range['E1','E1'].EntireColumn.AutoFit;
      Hoja.Range['F1','F1'].EntireColumn.AutoFit;

      Inc(i);

      ModuloBD.qSS_Query1.Next

   end;

   Excel.ActiveWorkbook.SaveAs( FileExterno,
                                EmptyParam,
                                EmptyParam,
                                EmptyParam,
                                EmptyParam,
                                EmptyParam,
                                xlNoChange,
                                EmptyParam,
                                EmptyParam,
                                EmptyParam,
                                EmptyParam, 0
                              );

   Excel.Quit;

   Excel.Disconnect;

   ProgressBar1.Position := 0;

   Application.Title:='Aviso';

   ShowMessage('Proceso finalizado');

end;

procedure TFrmMantenedorStock.Button4Click(Sender: TObject);
begin
 Close;
end;

procedure TFrmMantenedorStock.DescargarClick(Sender: TObject);
begin

   CargaMasiva.Visible:=True;
   CargaMasiva.BringToFront;

end;

procedure TFrmMantenedorStock.FormActivate(Sender: TObject);
begin

   CargaMasiva.Visible:=False;
   CargaMasiva.SendToBack;
   AllBodega.Checked:=True;
   Memo1.Clear;

end;

procedure TFrmMantenedorStock.RArticuloClick(Sender: TObject);
begin

   if RArticulo.Checked then begin

      Bodega.Enabled   := False;

      Bodega.KeyValue  := -1;

      Articulo.Enabled := True;

   end;

end;

procedure TFrmMantenedorStock.RBodegaClick(Sender: TObject);
begin

   if RBodega.Checked then begin

     Articulo.Enabled  := False;

     Articulo.KeyValue := -1;

     Bodega.Enabled    := True;

   end;

end;

procedure TFrmMantenedorStock.XBodegaClick(Sender: TObject);
begin

   if XBodega.Checked then begin

      LblBodega.Enabled:=True;
      ComboBodega.Enabled:=True;
      AllBodega.Checked:=False;

   end;

end;

end.
