unit UFrmFiltroArtxrec;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, UFrmRptArtxRec, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls, Data.Win.ADODB, Vcl.OleServer, ExcelXP, Shared, System.Variants;

type
  TFrmFiltroArtxRec = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Button2: TButton;
    Articulo: TDBLookupComboBox;
    receta: TDBLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    rbCod: TRadioButton;
    rbAlf: TRadioButton;
    DataSource1: TDataSource;
    qSS_Articulo: TADOQuery;
    DataSource2: TDataSource;
    qSS_Receta: TADOQuery;
    ProgressBar1: TProgressBar;
    StatusBar1: TStatusBar;
    qSS: TADOQuery;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroArtxRec: TFrmFiltroArtxRec;
  d:integer;
implementation

uses UfrmMenu, DmBD, UFrmUtilitarios;

{$R *.DFM}

procedure TFrmFiltroArtxRec.Button1Click(Sender: TObject);
var
  check1,check2,oby: string;
  s:string;
   {Variables para Exportacion}
    Hoja:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    DestinoFile,NombreFamilia,Fechas:string;
    Total:real;
    GeneroArchivo:Boolean;
    NombreArchivo:string;
   {-}
begin
  check1:='';
  check2:='';

  Button1.Enabled:=False;
  if rbCod.Checked then
    oby:='r.id_receta,a.nombre'
  else
    oby:='r.nombre ,a.nombre';

  if (checkbox1.checked) then
       check1:=' and a.id_articulo='+IntToStr(Articulo.KeyValue);

  if (checkbox2.checked) then
       check2:=' and r.id_receta='+IntToStr(Receta.KeyValue);


  StatusBar1.SimpleText:='PROCESANDO....';
  s:='select r.id_receta, r.nombre, r.descripcion, r.porciones, r.costoporcion, r.precio, i.id_articulo, '
        +'a.nombre as [NomArticulo], i.cantidad, i.unidad, a.descripcion as [DescripArticulo] '
        +'FROM receta r, receta_ingrediente i, Articulo A WHERE  a.Id_articulo = i.Id_Articulo '
        +'and r.id_receta = i.Id_receta '
        +check1
        +check2
        +'order by '+oby;
  FrmRptArtxrec.Query1.Close;
  FrmRptArtxrec.Query1.SQL.Clear;
  FrmRptArtxrec.Query1.SQL.Add(s);
  FrmRptArtxrec.Query1.Open;

  qSS.Close;
  qSS.SQL.Clear;
  qSS.SQL.Add(s);
  qSS.Open;
  StatusBar1.SimpleText:='';
  Button1.Enabled:=True;
  if FrmRptArtxrec.Query1.EOF then
      showmessage('No hay Datos Disponibles!!!')
  else
    begin
          if chk_excel.Checked then begin
              ProgressBar1.max:=qSS.RecordCount;
              ProgressBar1.Position:=0;

              s:='select nombre, direccion,telefono from conf_sistema';
              PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
              NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
              DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
              TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              NombreArchivo:='Recetas_X_Articulos_'+DatetoStr(Date)+'.xls';
              SaveDialog1.FileName:=NombreArchivo;
              if SaveDialog1.Execute then begin
                DestinoFile:=SaveDialog1.FileName;
                GeneroArchivo:=True;
              end
              else
                 GeneroArchivo:=False;

              if GeneroArchivo then begin
                    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                    StatusBar1.SimpleText:=uppercase('GENERANDO ARCHIVO: '+NombreArchivo);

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
                    Hoja.Name := 'Recetas';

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

                    Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
                    Hoja.Range['A4','B4'].MergeCells := True;
                    Hoja.Range['A4','B4'].Font.Bold := True;
                    Hoja.Range['A4','B4'].Font.Color := clBlack;
                    Hoja.Range['A4','B4'].Borders.Color := clBlack;
                    Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

                    // TITULO DEL REPORTE
                    Hoja.Cells.Item[6, 1] := 'LISTADO DE RECETAS POR ARTICULO';
                    Hoja.Range['A6', 'I6'].Font.Bold := true;
                    Hoja.Range['A6', 'I6'].Font.color := clBlack;
                    Hoja.Range['A6', 'I6'].MergeCells := true;
                    Hoja.Range['A6', 'I6'].Borders.color := clBlack;
                    Hoja.Range['A6', 'I6'].Interior.color := clMoneyGreen;
                    Hoja.Range['A6', 'I6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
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

                    Hoja.Cells.Item[7, 8] := 'Cantidad en la Receta';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['H7','H7'].WrapText := True;

                    Hoja.Cells.Item[7, 9] := 'Nombre Unidad';
                    Hoja.Range['I7','I7'].Font.Bold := True;
                    Hoja.Range['I7','I7'].Font.Color := clBlack;
                    Hoja.Range['I7','I7'].Borders.Color := clBlack;
                    Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I7','I7'].WrapText := True;


                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 10; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 49; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 10; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 13; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 13; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 10; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 49; {7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 10; {8}
                    Hoja.Range['I1','I1'].ColumnWidth:= 10; {5}

                    Fila:=8;
                    while Not(qSS.Eof) do begin
                        if (fila mod 2)=0 then
                            color:=clWhite
                        else
                            color:=clSilver;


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
                        Hoja.Cells.Item[fila, 6] := qSS.FieldByName('id_articulo').AsString;
                        Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 7] := qSS.FieldByName('NomArticulo').AsString;
                        Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 8] := qSS.FieldByName('cantidad').AsString;
                        Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 9] := qSS.FieldByName('unidad').AsString;
                        Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;


                       qSS.Next;
                       Fila:=Fila+1;
                    end;

                    StatusBar1.SimpleText:=uppercase('ARCHIVO GENERADO CON EXITO!');
                    ProgressBar1.Position:=0;
                    Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, 0);
                    Excel.Quit;
                    Excel.Disconnect;
              end;
          end;



      FrmRptArtxrec.quickrep1.preview;
  end;
end;

 procedure TFrmFiltroArtxRec.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroArtxRec.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked then begin
     Articulo.Enabled:=True;
     CheckBox4.Checked:=False;
  end
  else
     Articulo.Enabled:=False;
end;

procedure TFrmFiltroArtxRec.CheckBox2Click(Sender: TObject);
begin
  if CheckBox2.Checked then begin
     Receta.Enabled:=True;
     CheckBox4.Checked:=False;
  end
  else
     Receta.Enabled:=False;
end;

procedure TFrmFiltroArtxRec.CheckBox4Click(Sender: TObject);
begin
  if CheckBox4.Checked then begin
    CheckBox1.Checked:=False;
    CheckBox2.Checked:=False;
  end;
end;

end.
