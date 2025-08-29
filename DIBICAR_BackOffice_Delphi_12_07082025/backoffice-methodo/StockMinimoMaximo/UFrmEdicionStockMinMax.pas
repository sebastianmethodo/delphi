unit UFrmEdicionStockMinMax;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.StdCtrls, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB;

type
  TFrmEdicionStockMinMax = class(TForm)
    Detalle_Bodega: TGroupBox;
    GridBodega: TStringGrid;
    Label1: TLabel;
    Txt_bodega: TLabel;
    Button2: TButton;
    Button1: TButton;
    DataStockBodega: TDataSource;
    Label2: TLabel;
    Txt_Codigo: TLabel;
    qSS_QFiltro: TADOQuery;
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure GridBodegaSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure GridBodegaKeyPress(Sender: TObject; var Key: Char);
    procedure Button2Click(Sender: TObject);
    procedure GridBodegaSetEditText(Sender: TObject; ACol, ARow: Integer;
      const Value: string);
    procedure GridBodegaDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmEdicionStockMinMax: TFrmEdicionStockMinMax;

implementation

{$R *.dfm}
uses
UFrmMantenedorStock, DmBD;
var
  FilPinta,ColPinta:integer;

procedure TFrmEdicionStockMinMax.Button1Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmEdicionStockMinMax.Button2Click(Sender: TObject);
Var
I:Integer;
Validado:Boolean;
S,smin,smax,id_bodega,critico,id_articulo:String;
minimo,maximo,scritico:Real;
begin

   Application.Title:='Aviso';
   Validado:=True;

   for I :=1  to GridBodega.RowCount -1 do begin

      minimo:=StrToFloat(GridBodega.Cells[4,I]);
      maximo:=StrToFloat(GridBodega.Cells[5,I]);
      scritico:=StrToFloat(GridBodega.Cells[3,I]);

      if (minimo>=maximo) or (minimo>=scritico) or (scritico<=minimo)
      or (scritico>=maximo) then begin

         GridBodega.Repaint;
         Validado:=False;

      end;

   end;

{
   se comenta esta validacion a solicitud de Esteba, para que no sea obligatorio cambiar
   todas las filas de la grilla. 17/06/2025

   if Validado=False then begin

      Application.Title:='Aviso';
      ShowMessage('Existen Stock Erróneos,'+Chr(13)+'Están resaltados en amarillo'+Chr(13)+'Deben ser ingresados o corregidos');
      Exit;

   end;
}
   Application.Title:='Aviso';

   if MessageDlg('SE MODIFICARÁN LOS PARÁMETROS DE LA BODEGA '+Txt_bodega.Caption+#13+#13+'¿ESTÁ SEGURO?',mtCustom, [mbYes, mbNo], 0) = mrNo
   then exit;

   id_bodega:=Txt_Codigo.Caption;

   for I :=1 to GridBodega.RowCount-1 do begin

      id_articulo:=GridBodega.Cells[0,i];
      critico:=GridBodega.Cells[3,i];
      smin:=GridBodega.Cells[4,i];
      smax:=GridBodega.Cells[5,i];

      if   critico=''
      then critico:='0.00';

      if   smin=''
      then smin:='0.00';

      if   smax=''
      then smax:='0.00';

      if label1.caption='Bodega' then

         S := 'Update stock_bodega set smin='+smin+',smax='+smax+',squiebre='+critico+', subida_cloud=0 '
             +'Where id_bodega='+id_bodega+' and id_articulo='+id_articulo

      else

         S := 'Update stock_bodega set smin='+smin+',smax='+smax+',squiebre='+critico+', subida_cloud=0 '
            + 'Where id_Articulo='+id_bodega+' and id_bodega='+id_articulo;

      qSS_QFiltro.Close;
      qSS_QFiltro.SQL.Clear;
      qSS_QFiltro.SQL.Add(s);
      qSS_QFiltro.ExecSQL;

   end;

   Application.Title:='Aviso';

   ShowMessage('Datos Actualizados');

   Close;

end;

procedure TFrmEdicionStockMinMax.FormActivate(Sender: TObject);
var
 Sg2,sg:TStringList;
 S:String;
 i:Integer;
begin

   if FrmMantenedorStock.RBodega.Checked then begin

      GridBodega.ColWidths[0]:=45;
      GridBodega.ColWidths[1]:=165;
      GridBodega.ColWidths[2]:=53;
      GridBodega.ColWidths[3]:=73;
      GridBodega.ColWidths[4]:=73;
      GridBodega.ColWidths[5]:=75;

      Sg2 := TStringList.Create;

      with sg2 do begin

         Add('Código');
         Add('Artículo');
         Add('Unidad');
         Add('Stock Reposición');
         Add('Stock Mínimo');
         Add('Stock Máximo');

      end;

      GridBodega.Rows[0]:=sg2;

      s := 'Select ar.id_articulo,ar.nombre,u.ABREV,sb.Smin,sb.smax,sb.Squiebre '
          +'from articulo ar,stock_bodega sb ,conversion_unid cu,unidad u '
          +'where sb.ID_ARTICULO=ar.ID_ARTICULO and cu.ID_ARTICULO=ar.ID_ARTICULO '
          +'and u.ID_UNIDAD=cu.ID_UNID_INVENTARIO '
          +'and sb.id_bodega='+Txt_Codigo.Caption;

      qSS_QFiltro.Close;
      qSS_QFiltro.SQL.Clear;
      qSS_QFiltro.SQL.Add(s);
      qSS_QFiltro.Open;
      i:=1;

      while not qSS_QFiltro.Eof do begin

         Sg := TStringList.Create;

         with sg do begin

            Add(qSS_QFiltro.fieldbyname('id_articulo').AsString);
            Add(qSS_QFiltro.fieldbyname('nombre').AsString);
            Add(qSS_QFiltro.fieldbyname('Abrev').AsString);
            Add(FloatToStr(StrToFloat(qSS_QFiltro.fieldbyname('Squiebre').AsString)));
            Add(FloatToStr(StrToFloat(qSS_QFiltro.fieldbyname('Smin').AsString)));
            Add(qSS_QFiltro.fieldbyname('Smax').AsString);

         end;

         GridBodega.Rows[i]:=sg;
         sg.free;
         GridBodega.RowCount:= GridBodega.RowCount+1;

         i:=i+1;

         qSS_QFiltro.Next;

      end;

      GridBodega.RowCount:= GridBodega.RowCount-1;

   end;

   if FrmMantenedorStock.RArticulo.Checked then begin

      GridBodega.ColWidths[0]:=45;
      GridBodega.ColWidths[1]:=165;
      GridBodega.ColWidths[2]:=53;
      GridBodega.ColWidths[3]:=73;
      GridBodega.ColWidths[4]:=73;
      GridBodega.ColWidths[5]:=75;

      Sg2 := TStringList.Create;

      with sg2 do begin

         Add('Código');
         Add('Bodega');
         Add('Unidad');
         Add('S Reposición');
         Add('S Mínimo');
         Add('S Máximo');

      end;

      GridBodega.Rows[0]:=sg2;

      s := 'Select bo.ID_BODEGA,bo.nombre,u.ABREV,sb.Smin,sb.smax,sb.Squiebre '
          +'from articulo ar,stock_bodega sb ,conversion_unid cu,unidad u,bodega bo '
          +'where sb.ID_ARTICULO=ar.ID_ARTICULO and sb.ID_BODEGA=bo.ID_BODEGA '
          +'and cu.ID_ARTICULO=ar.ID_ARTICULO and u.ID_UNIDAD=cu.ID_UNID_INVENTARIO '
          +'and sb.id_articulo='+Txt_Codigo.Caption;

      qSS_QFiltro.Close;
      qSS_QFiltro.SQL.Clear;
      qSS_QFiltro.SQL.Add(s);
      qSS_QFiltro.Open;

      i:=1;

      while NOT qSS_QFiltro.Eof do begin

         Sg := TStringList.Create;

         with sg do begin

            Add(qSS_QFiltro.fieldbyname('id_bodega').AsString);
            Add(qSS_QFiltro.fieldbyname('nombre').AsString);
            Add(qSS_QFiltro.fieldbyname('Abrev').AsString);
            Add(FloatToStr(StrToFloat(qSS_QFiltro.fieldbyname('Squiebre').AsString)));
            Add(FloatToStr(StrToFloat(qSS_QFiltro.fieldbyname('Smin').AsString)));
            Add(qSS_QFiltro.fieldbyname('Smax').AsString);

         end;

         GridBodega.Rows[i]:=sg;

         sg.free;

         GridBodega.RowCount:= GridBodega.RowCount+1;

         i:=i+1;

         qSS_QFiltro.Next;

      end;

      GridBodega.RowCount:= GridBodega.RowCount-1;

   end;

end;


procedure TFrmEdicionStockMinMax.GridBodegaDrawCell(Sender: TObject; ACol,
  ARow: Integer; Rect: TRect; State: TGridDrawState);
Var

  S:String;
  Col3: Integer;
  max,min,critico:Real;
  RectForText: TRect;

begin

   Col3:=-1;

   if ARow>0 then begin

      if   (Sender as TStringGrid).Cells[4, ARow]= ''
      then min:=0.0
      else min:=StrToFloat((Sender as TStringGrid).Cells[4, ARow]);

      if   (Sender as TStringGrid).Cells[5, ARow]= ''
      then max:=0.0
      else max:=StrToFloat((Sender as TStringGrid).Cells[5, ARow]);

      if   (Sender as TStringGrid).Cells[3, ARow]= ''
      then critico:=0.0
      else critico:=StrToFloat((Sender as TStringGrid).Cells[3, ARow]);

      if (critico<=min) or (critico>=max) or (min>=max) or (max<=min) then begin

         FilPinta:=ARow;
         GridBodega.Canvas.Brush.Color := ClYellow;
         GridBodega.Canvas.Font.Color := clBlack;
         GridBodega.Canvas.FillRect(GridBodega.CellRect(ACol,ARow));
         GridBodega.Canvas.TextOut(Rect.Left + 3, Rect.Top + 5, GridBodega.Cells[ACol,ARow]);

      end
      else begin

         GridBodega.Canvas.Brush.Color := ClWhite;
         GridBodega.Canvas.Font.Color := clBlack;
         GridBodega.Canvas.FillRect(GridBodega.CellRect(ACol,ARow));
         GridBodega.Canvas.TextOut(Rect.Left + 3, Rect.Top + 5, GridBodega.Cells[ACol,ARow]);

      end;

   end;


end;

procedure TFrmEdicionStockMinMax.GridBodegaKeyPress(Sender: TObject;
  var Key: Char);
begin

   if   GridBodega.Row=0
   then exit;

    if GridBodega.col=3 then begin

       if   not (key in ['0'..'9','.',chr(8),chr(46)])
       then key:=chr(0);

    end
    else
    if GridBodega.col=4 then begin

       if   not (key in ['0'..'9','.',chr(8),chr(46)])
       then key:=chr(0);

    end
    else
    if GridBodega.col=5 then begin

       if   not (key in ['0'..'9','.',chr(8),chr(46)])
       then key:=chr(0);


    end;

end;

procedure TFrmEdicionStockMinMax.GridBodegaSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin

   case ACol of

      0: GridBodega.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
      1: GridBodega.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
      2: GridBodega.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
      3: GridBodega.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
      4: GridBodega.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
      5: GridBodega.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];

   end;

end;

procedure TFrmEdicionStockMinMax.GridBodegaSetEditText(Sender: TObject; ACol,
  ARow: Integer; const Value: string);
Var
  critico,minimo,maximo:Real;
begin

   if (GridBodega.Col=3) and (GridBodega.Cells[3,GridBodega.Row]<>'') then begin

      try

        critico:=StrToFloat(GridBodega.Cells[3,GridBodega.Row]);

      except

        Application.Title:='Aviso';
        ShowMessage('Formato no valido');
        GridBodega.Cells[3,GridBodega.Row]:='0.0';

      end;

   end;

   if (GridBodega.Col=4) and (GridBodega.Cells[4,GridBodega.Row]<>'') then begin

      try

        minimo:=StrToFloat(GridBodega.Cells[4,GridBodega.Row]);

      except

        Application.Title:='Aviso';
        ShowMessage('Formato no valido');
        GridBodega.Cells[4,GridBodega.Row]:='0.0';

      end;

   end;

   if (GridBodega.Col=5) and (GridBodega.Cells[5,GridBodega.Row]<>'') then begin

      try

        maximo:=StrToFloat(GridBodega.Cells[5,GridBodega.Row]);

      except

        Application.Title:='Aviso';
        ShowMessage('Formato no valido');
        GridBodega.Cells[5,GridBodega.Row]:='0.0';

      end;

   end;

   GridBodega.Repaint;

end;

end.

