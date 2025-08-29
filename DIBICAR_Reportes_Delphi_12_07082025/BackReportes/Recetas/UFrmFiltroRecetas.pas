unit UFrmFiltroRecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, ExtCtrls, DBCtrls, Calendar, System.Variants,
  Mask, ComCtrls,shared, Data.Win.ADODB, Vcl.OleServer, ExcelXP, Excel2000;

type
  TFrmFiltroRecetas = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Articulo: TDBLookupComboBox;
    receta: TDBLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    ProgressBar1: TProgressBar;
    Panel3: TPanel;
    chk_porcent: TCheckBox;
    Label1: TLabel;
    Txt_desde: TEdit;
    Label2: TLabel;
    Txt_Hasta: TEdit;
    RecetaIng: TADOQuery;
    RecetaIngid: TAutoIncField;
    RecetaIngID_RECETA: TIntegerField;
    RecetaIngID_ARTICULO: TIntegerField;
    RecetaIngCANTIDAD: TFloatField;
    RecetaIngUNIDAD: TWideStringField;
    RecetaIngCOSTO: TFloatField;
    RecetaIngID_SUBRECETA: TIntegerField;
    RecetaIngESTADO: TIntegerField;
    RecetaIngSUBIDA_CLOUD: TIntegerField;
    qSS_Receta: TADOQuery;
    qSS_Articulo: TADOQuery;
    qBusca: TADOQuery;
    qBuscaID_RECETA: TIntegerField;
    qBuscaNOMBRE: TWideStringField;
    qBuscaDESCRIPCION: TWideStringField;
    qBuscaFCREACION: TDateField;
    qBuscaFMODIFICACION: TDateField;
    qBuscaporciones: TBCDField;
    qBuscacostoporcion: TBCDField;
    qBuscaDESC1: TWideStringField;
    qBuscaprecio: TBCDField;
    qBuscaVARIACION_COSTO: TBCDField;
    qBuscaCOSTO_INICIAL: TBCDField;
    qBuscastock: TIntegerField;
    qBuscaPRODUCCION: TIntegerField;
    qBuscasubida_cloud: TIntegerField;
    qBuscaELIMINADO: TIntegerField;
    qBusca2: TADOQuery;
    qBusca2ID_ARTICULO: TAutoIncField;
    qBusca2NOMBRE: TWideStringField;
    qBusca2DESCRIPCION: TWideStringField;
    RptReceta: TADOTable;
    RptRecetaID_ARTICULO: TIntegerField;
    RptRecetaID_RECETA: TIntegerField;
    RptRecetanombre: TWideStringField;
    RptRecetaDESCRIPCION: TWideStringField;
    RptRecetaPORCIONES: TIntegerField;
    RptRecetaCOSTOPORCION: TFloatField;
    RptRecetaPRECIO: TFloatField;
    RptRecetaTIPO: TWideStringField;
    RptRecetaCODIGO: TIntegerField;
    RptRecetaNOMC: TWideStringField;
    RptRecetaDESC1: TWideStringField;
    RptRecetaCANTIDAD: TFloatField;
    RptRecetaUNID: TWideStringField;
    RptRecetaCOSTOART: TFloatField;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    qSS: TADOQuery;
    StatusBar1: TStatusBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Txt_desdeKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_HastaKeyPress(Sender: TObject; var Key: Char);
    procedure chk_porcentClick(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRecetas: TFrmFiltroRecetas;
  d:integer;
implementation

uses UFrmRptRecetas, UfrmMenu, DmBD, UFrmUtilitarios;

{$R *.DFM}

procedure TFrmFiltroRecetas.Button1Click(Sender: TObject);
var

   check1, check2, check3, check4, s, Orden, CodArticulo, NomC, DesC, Cant, Unid, CostoArtReceta, DestinoFile,
   NombreFamilia, Fechas, NombreArchivo, NombreLocal, DireccionLocal, TelefonoLocal : string;

   Porcent, NEW_IVA, Margen, PorcCosto, Total : real;

   Inserta, GeneroArchivo : boolean;

   Hoja:_WorkSheet;

   color:OleVariant;

   Fila:integer;

begin

   Enabled := False;

   check1 := '';
   check2 := '';
   check3 := '';
   check4 := '';

   if (checkbox1.checked) and (Articulo.Text<>'') then begin

      check3 := ' and a.id_articulo='+inttostr(Articulo.KeyValue);

      check1 := ' and R.codigo='+inttostr(Articulo.KeyValue);

   end;

   if (checkbox2.checked) and (receta.Text<>'')then begin

      check2 := ' and R.id_receta='+inttostr(Receta.KeyValue);

      check4 := ' and a.id_receta='+inttostr(Receta.KeyValue);

   end;

   REcetaing.Close;

   REcetaing.Sql.Clear;

   REcetaing.Sql.Add('SELECT * FROM receta R ,receta_ingrediente a WHERE R.id_receta = a.Id_receta '
                   + check3
                   + check4);

   REcetaing.Open;

   if REcetaing.Eof then begin

      ShowMessage('No hay Datos Disponibles!!!');

      exit;

   end;

   QBusca.Close;

   QBusca.Sql.Clear;

   QBusca.Sql.Add('delete from rptrecetas');

   QBusca.execsql;

   RecetaIng.close;

   RecetaIng.Open;

   RecetaIng.First;

   ProgressBar1.max := Recetaing.recordcount;

   while not(RecetaIng.Eof) do begin

      ProgressBar1.StepIt;

      QBusca.Close;

      QBusca.Sql.Clear;

      QBusca.Sql.Add('Select * From Receta Where Id_Receta='+RecetaIngid_Receta.AsString);

      QBusca.Open;

      NEW_IVA := (QBuscaPrecio.AsFloat/((gIVA/100)+1));

      if   NEW_IVA <=0
      then NEW_IVA := 1;

      Porcent := (QbuscaCostoPorcion.AsFloat*100)/NEW_IVA;

      if chk_porcent.Checked then begin

         if   (porcent >= StrToFloat(Txt_Desde.Text)) and (porcent <= StrToFloat(Txt_Hasta.Text))
         then Inserta := True
         else Inserta := False;

      end
      else Inserta := True;

      if Inserta then

      if QBusca.RecordCount>0 then begin

         s := 'insert into rptrecetas (id_receta, nombre, descripcion, porciones, costoporcion, precio, tipo, codigo,'
            + 'nomc, desc1, cantidad, unid, costoart) values ('
            + RecetaIngid_Receta.AsString + ','
            + '''' + QBuscaNombre.AsString + ''','
            + ''''+QBuscaDescripcion.AsString + ''','
            + QBuscaPorciones.AsString + ','
            + QBuscaCostoPorcion.AsString + ','
            + QBuscaPrecio.AsString + ','
            + '''Ingre'',';

         if RecetaIngId_Articulo.AsInteger>0 then begin

            QBusca2.Close;

            QBusca2.Sql.Clear;

            QBusca2.Sql.Add('Select * From Articulo A Where Id_Articulo='+RecetaIngId_Articulo.AsString);

            QBusca2.Open;

            CodArticulo    := QBusca2Id_Articulo.AsString;
            NomC           := QBusca2Nombre.AsString;
            DesC           := QBusca2Descripcion.AsString;
            Cant           := RecetaIngCantidad.AsString;
            Unid           := RecetaIngUnidad.AsString;
            CostoArtReceta := RecetaIngCosto.AsString;

         end;

         s := s + CodArticulo + ','
            + '''' + NomC + ''','
            + '''' + DesC + ''','
            + Cant + ','
            + '''' + Unid + ''','
            + CostoArtReceta + ')';

         PQueryADO(ModuloBD.qSS3, s, 'e', '');

      end;

      RecetaIng.Next;

   end;

   RecetaIng.Close;

   QBusca.Close;

   QBusca2.Close;

   FrmRptRecetas.Close;

   RptReceta.close;

   FrmrptRecetas.query1.sql.clear;

   if   Radiobutton1.Checked
   then Orden:=' Order by R.id_receta'
   else Orden:=' Order by R.nombre';

   s := 'Select R.id_receta, R.NOMBRE, R.descripcion, R.Porciones, R.CostoPorcion, R.precio, R.Codigo, R.nomc, R.cantidad,'
      + 'R.unid, R.Tipo as Tipo, R.costoart as costoa '
      + 'From RptRecetas R WHERE R.codigo IS NOT NULL '
      + check1
      + check2
      + Orden;

   FrmRptRecetas.query1.sql.add(s);

   FrmRptRecetas.query1.Open;

   FrmRptRecetas.QRExpr1.Expression := 'Query1.Precio-(Query1.CostoPorcion*1.19)';

   FrmRptRecetas.QRExpr2.Expression := '((Query1.CostoPorcion*1.19)*100)/(Query1.Precio)';

   if   FrmRptRecetas.query1.EOF
   then showmessage('No hay Datos Disponibles!!!')
   else begin

      if chk_excel.Checked then begin

         qSS.Close;

         qSS.SQL.Clear;

         qSS.SQL.Add(s);

         qSS.Open;

         ProgressBar1.max := qSS.RecordCount;

         ProgressBar1.Position := 0;

         s := 'select nombre, direccion,telefono from conf_sistema';

         PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

         NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
         DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
         TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

         FormatSettings.ShortDateFormat := 'yyyymmdd';

         NombreArchivo := 'Recetas_'+DatetoStr(Date)+'.xls';

         SaveDialog1.FileName := NombreArchivo;

         if SaveDialog1.Execute then begin

           DestinoFile   := SaveDialog1.FileName;
           GeneroArchivo := True;

         end
         else GeneroArchivo := False;

         if GeneroArchivo then begin

            FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
            StatusBar1.SimpleText          := uppercase('GENERANDO ARCHIVO: '+NombreArchivo);

            Excel.Connect;

            Excel.Workbooks.Add( NULL, 0 );

            Excel.Visible[0]:=False;

            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Recetas';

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

            Hoja.Cells.Item[6, 1] := 'LISTADO DE RECETAS';
            Hoja.Range['A6', 'L6'].Font.Bold := true;
            Hoja.Range['A6', 'L6'].Font.color := clBlack;
            Hoja.Range['A6', 'L6'].MergeCells := true;
            Hoja.Range['A6', 'L6'].Borders.color := clBlack;
            Hoja.Range['A6', 'L6'].Interior.color := clMoneyGreen;
            Hoja.Range['A6', 'L6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 1] := 'Código Receta';
            Hoja.Range['A7','A7'].Font.Bold := True;
            Hoja.Range['A7','A7'].Font.Color := clBlack;
            Hoja.Range['A7','A7'].Borders.Color := clBlack;
            Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
            Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;//xlJustify;
            Hoja.Range['A7','A7'].WrapText := True;

            Hoja.Cells.Item[7, 2] := 'Nombre Receta';
            Hoja.Range['B7','B7'].Font.Bold := True;
            Hoja.Range['B7','B7'].Font.Color := clBlack;
            Hoja.Range['B7','B7'].Borders.Color := clBlack;
            Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
            Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 3] := 'Porciones';
            Hoja.Range['C7','C7'].Font.Bold := True;
            Hoja.Range['C7','C7'].Font.Color := clBlack;
            Hoja.Range['C7','C7'].Borders.Color := clBlack;
            Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
            Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 4] := 'Precio Receta';
            Hoja.Range['D7','D7'].Font.Bold := True;
            Hoja.Range['D7','D7'].Font.Color := clBlack;
            Hoja.Range['D7','D7'].Borders.Color := clBlack;
            Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
            Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 5] := 'Costo Porcion';
            Hoja.Range['E7','E7'].Font.Bold := True;
            Hoja.Range['E7','E7'].Font.Color := clBlack;
            Hoja.Range['E7','E7'].Borders.Color := clBlack;
            Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
            Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 6] := 'Margen';
            Hoja.Range['F7','F7'].Font.Bold := True;
            Hoja.Range['F7','F7'].Font.Color := clBlack;
            Hoja.Range['F7','F7'].Borders.Color := clBlack;
            Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
            Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 7] := '% costo';
            Hoja.Range['G7','G7'].Font.Bold := True;
            Hoja.Range['G7','G7'].Font.Color := clBlack;
            Hoja.Range['G7','G7'].Borders.Color := clBlack;
            Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
            Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
            Hoja.Range['G7','G7'].WrapText := True;

            Hoja.Cells.Item[7, 8] := 'Código Artículo';
            Hoja.Range['H7','H7'].Font.Bold := True;
            Hoja.Range['H7','H7'].Font.Color := clBlack;
            Hoja.Range['H7','H7'].Borders.Color := clBlack;
            Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
            Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
            Hoja.Range['H7','H7'].WrapText := True;

            Hoja.Cells.Item[7, 9] := 'Nombre Artículo';
            Hoja.Range['I7','I7'].Font.Bold := True;
            Hoja.Range['I7','I7'].Font.Color := clBlack;
            Hoja.Range['I7','I7'].Borders.Color := clBlack;
            Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
            Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 10] := 'Costo Artículo';
            Hoja.Range['J7','J7'].Font.Bold := True;
            Hoja.Range['J7','J7'].Font.Color := clBlack;
            Hoja.Range['J7','J7'].Borders.Color := clBlack;
            Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
            Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 11] := 'Cantidad en la Receta';
            Hoja.Range['K7','K7'].Font.Bold := True;
            Hoja.Range['K7','K7'].Font.Color := clBlack;
            Hoja.Range['K7','K7'].Borders.Color := clBlack;
            Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
            Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
            Hoja.Range['K7','K7'].WrapText := True;

            Hoja.Cells.Item[7, 12] := 'Nombre Unidad';
            Hoja.Range['L7','L7'].Font.Bold := True;
            Hoja.Range['L7','L7'].Font.Color := clBlack;
            Hoja.Range['L7','L7'].Borders.Color := clBlack;
            Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
            Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
            Hoja.Range['L7','L7'].WrapText := True;

            Hoja.Range['A1','A1'].ColumnWidth:= 10; {1}
            Hoja.Range['B1','B1'].ColumnWidth:= 49; {2}
            Hoja.Range['C1','C1'].ColumnWidth:= 10; {3}
            Hoja.Range['D1','D1'].ColumnWidth:= 13; {4}
            Hoja.Range['E1','E1'].ColumnWidth:= 13; {5}
            Hoja.Range['F1','F1'].ColumnWidth:= 10; {6}
            Hoja.Range['G1','G1'].ColumnWidth:= 10; {7}
            Hoja.Range['H1','H1'].ColumnWidth:= 10; {8}
            Hoja.Range['I1','I1'].ColumnWidth:= 49; {5}
            Hoja.Range['J1','J1'].ColumnWidth:= 13; {6}
            Hoja.Range['K1','K1'].ColumnWidth:= 12; {7}
            Hoja.Range['L1','L1'].ColumnWidth:= 10; {8}

            Fila := 8;

            while not(qSS.Eof) do begin

               if   (fila mod 2) = 0
               then color:=clWhite
               else color:=clSilver;

               Margen := qSS.FieldByName('precio').AsFloat-(qSS.FieldByName('costoporcion').AsFloat*1.19);

               if   qSS.FieldByName('precio').AsFloat = 0
               then PorcCosto := 100
               else PorcCosto := ((qSS.FieldByName('costoporcion').AsFloat*1.19)*100)/qSS.FieldByName('precio').AsFloat;

               ProgressBar1.StepIt;

               Hoja.Cells.Item[fila, 1] := qSS.FieldByName('id_receta').AsString;
               Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 2] := qSS.FieldByName('nombre').AsString;
               Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 3] := qSS.FieldByName('porciones').AsString;
               Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 4] := qSS.FieldByName('precio').AsString;
               Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 5] := qSS.FieldByName('costoporcion').AsString;
               Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 6] := Format('%6.2f',[Margen]);
               Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 7] := Format('%6.2f',[PorcCosto]);
               Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 8] := qSS.FieldByName('codigo').AsString;
               Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 9] := qSS.FieldByName('nomc').AsString;
               Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 10] := qSS.FieldByName('costoa').AsString;
               Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 11] := qSS.FieldByName('cantidad').AsString;
               Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 12] := qSS.FieldByName('unid').AsString;
               Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

               qSS.Next;

               Fila := Fila + 1;

            end;

            StatusBar1.SimpleText := uppercase('ARCHIVO GENERADO CON EXITO!');
            ProgressBar1.Position := 0;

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
                                        0);

            Excel.Quit;

            Excel.Disconnect;

         end;

      end;

      FrmRptRecetas.quickrep1.preview;

   end;

   RptReceta.close;

   Enabled := True;

   FrmRptRecetas.Query1.Close;

   ProgressBar1.Position := 0;

end;

procedure TFrmFiltroRecetas.Button2Click(Sender: TObject);
begin
Close;
end;

procedure TFrmFiltroRecetas.CheckBox1Click(Sender: TObject);
begin
  if checkbox1.Checked then
     articulo.Enabled:=True
  else
     articulo.Enabled:=False;
end;

procedure TFrmFiltroRecetas.CheckBox2Click(Sender: TObject);
begin
  if checkbox2.Checked then
     receta.Enabled:=True
  else
     receta.Enabled:=False;
end;

procedure TFrmFiltroRecetas.Txt_desdeKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmFiltroRecetas.Txt_HastaKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmFiltroRecetas.chk_porcentClick(Sender: TObject);
begin
   if chk_porcent.Checked then begin
        Txt_Desde.Enabled:=True;
        Txt_Hasta.Enabled:=True;
        Txt_Desde.SetFocus;
   end
   else begin
        Txt_Desde.Text:='';
        Txt_Hasta.Text:='';
        Txt_Desde.Enabled:=False;
        Txt_Hasta.Enabled:=False;
   end;
end;

end.
