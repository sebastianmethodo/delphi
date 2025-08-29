unit UFrmFiltroListaArt;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Vcl.OleServer, ExcelXP, Data.DB, Data.Win.ADODB, Shared,
  Vcl.ComCtrls;

type
  TFrmFiltroListaArt = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Panel3: TPanel;
    Label1: TLabel;
    rdb_alfabetico: TRadioButton;
    rdb_codigo: TRadioButton;
    qSS: TADOQuery;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    StatusBar1: TStatusBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroListaArt: TFrmFiltroListaArt;

implementation

uses FrmListadoArt, DmBD;

{$R *.dfm}

procedure TFrmFiltroListaArt.Button1Click(Sender: TObject);
var
  s,Orden:string;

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

      if rdb_alfabetico.Checked then
          Orden:=' ORDER by a.nombre '
      else
          Orden:=' ORDER by a.id_articulo ';


      s:='SELECT a.id_articulo, a.nombre,  a.precio, b.nombre as bod, u1.nombre as comp, '
           +'u2.nombre as inv, u3.nombre as rec, cu1.invxcompra, cu1.recetaxinv, g.nombre as grup '
           +'FROM articulo a left join bodega b on (a.id_bodega=b.id_bodega) '
           +'left join conversion_unid cu1 on (cu1.id_articulo=a.id_articulo) '
           +'left join unidad u1 on (cu1.id_unid_compra=u1.id_unidad) '
           +'left join unidad u2 on (cu1.id_unid_inventario=u2.id_unidad) '
           +'left join unidad u3 on (cu1.id_unid_receta=u3.id_unidad) '
           +'left join grupo_articulos g on (g.id_grupo=a.id_grupo) '
           +' where a.activo=1 '
           +Orden;

      FrmListaArt.Query1.Close;
      FrmListaArt.Query1.SQL.Clear;
      FrmListaArt.Query1.SQL.Add(s);
      FrmListaArt.Query1.Open;

      if FrmListaArt.Query1.Eof then
          ShowMessage('No Existen Datos que mostrar')
      else begin
          if chk_excel.Checked then begin
              qSS.Close;
              qSS.SQL.Clear;
              qSS.SQL.Add(s);
              qSS.Open;

              s:='select nombre, direccion,telefono, diafiscal from conf_sistema';
              PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
              NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
              DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
              TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;
              Fechas:=ModuloBD.Q1.fieldbyname('diafiscal').asstring;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              NombreArchivo:='ListaArticulos_'+DatetoStr(Date)+'.xls';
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
                    Hoja.Name := 'Articulos';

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
                    Hoja.Cells.Item[6, 1] := 'LISTADO DE ARTICULOS';
                    Hoja.Range['A6', 'G6'].Font.Bold := true;
                    Hoja.Range['A6', 'G6'].Font.color := clBlack;
                    Hoja.Range['A6', 'G6'].MergeCells := true;
                    Hoja.Range['A6', 'G6'].Borders.color := clBlack;
                    Hoja.Range['A6', 'G6'].Interior.color := clMoneyGreen;
                    Hoja.Range['A6', 'G6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'Código';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 2] := 'Nombre';
                    Hoja.Range['B7','B7'].Font.Bold := True;
                    Hoja.Range['B7','B7'].Font.Color := clBlack;
                    Hoja.Range['B7','B7'].Borders.Color := clBlack;
                    Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 3] := 'Costo';
                    Hoja.Range['C7','C7'].Font.Bold := True;
                    Hoja.Range['C7','C7'].Font.Color := clBlack;
                    Hoja.Range['C7','C7'].Borders.Color := clBlack;
                    Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 4] := 'Bodega';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 5] := 'Unidad Compra';
                    Hoja.Range['E7','E7'].Font.Bold := True;
                    Hoja.Range['E7','E7'].Font.Color := clBlack;
                    Hoja.Range['E7','E7'].Borders.Color := clBlack;
                    Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 6] := 'Unidad Inventario';
                    Hoja.Range['F7','F7'].Font.Bold := True;
                    Hoja.Range['F7','F7'].Font.Color := clBlack;
                    Hoja.Range['F7','F7'].Borders.Color := clBlack;
                    Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F7','F7'].WrapText := True;

                    Hoja.Cells.Item[7, 7] := 'Grupo Artículo';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;

                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 8; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 45; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 12; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 25; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 15;  {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 15; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 25; {7}

                    Fila:=8;
                    while Not(qSS.Eof) do begin
                        if (fila mod 2)=0 then
                            color:=clWhite
                        else
                            color:=clSilver;

                        Hoja.Cells.Item[fila, 1] := qSS.FieldByName('id_articulo').AsString;
                        Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 2] := qSS.FieldByName('nombre').AsString;
                        Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 3] := qSS.FieldByName('precio').AsString;
                        Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 4] := qSS.FieldByName('bod').AsString;
                        Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 5] := qSS.FieldByName('comp').AsString;
                        Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 6] := qSS.FieldByName('inv').AsString;
                        Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;
                        Hoja.Cells.Item[fila, 7] := qSS.FieldByName('grup').AsString;
                        Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;


                       qSS.Next;
                       Fila:=Fila+1;
                    end;

                    StatusBar1.SimpleText:=uppercase('ARCHIVO GENERADO CON EXITO!');
                    Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, 0);
                    Excel.Quit;
                    Excel.Disconnect;
              end;
          end;

          FrmListaArt.lista_art.preview;

      end;

end;

procedure TFrmFiltroListaArt.Button2Click(Sender: TObject);
begin
   Close;
end;

end.
