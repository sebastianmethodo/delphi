unit UProductosAsociados;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Aligrid, Db, DBTables;

type
  TfrmConfigProductosAsociados = class(TForm)
    G: TStringAlignGrid;
    btnEliminar: TBitBtn;
    btnCancelar: TBitBtn;
    QProductos: TQuery;
    lbl_Item: TLabel;
    grpSeleccion: TGroupBox;
    optAsociados: TRadioButton;
    optTodos: TRadioButton;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure optAsociadosClick(Sender: TObject);
    procedure optTodosClick(Sender: TObject);
    procedure GDblClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure ActualizarGrilla;
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);

    Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
    { Public declarations }
  end;

var
  frmConfigProductosAsociados: TfrmConfigProductosAsociados;

implementation

uses UDetalle;

{$R *.DFM}

//***************************************************************************//
procedure TfrmConfigProductosAsociados.btnCancelarClick(Sender: TObject);
begin
    Close;
end;
//***************************************************************************//
Function TfrmConfigProductosAsociados.PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
var
 arch:textfile;
// q:TQuery;
begin
  Query.SQL.Clear;
  Query.SQL.Add(sql);
  PQuery:=true;
  try
    if tipo='o' then
      Query.Open;
    if tipo='e' then

      Query.ExecSQL;
//    Writeln(arch,'Fecha: '+DateTimeToStr(Now)+' SQL: '+sql);
  except
    on E:EDBEngineError do begin
                                {MessageDlg('El programa ha realizado una operación no válida. Por Favor, notifique a su distribuidor'+chr(VK_RETURN)+
                                           'NO SE PODRÁ REALIZAR CIERRE', mtWarning, [mbOk], 0);}
                                AssignFile(arch,'vigilante.txt');
                                {$i-}
                                append(arch);
                                {$i+}
                                if IOResult<>0 then
                                    Rewrite(arch);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'Fecha: '+DateTimeToStr(Now));
                                Writeln(arch,'Nombre Query: '+query.name);
                                Writeln(arch,'Sentencia: '+sql);
                                Writeln(arch,'');
                                Writeln(arch,'Mensaje Error: ');
                                Writeln(arch,E.message);
                                Writeln(arch,'');
                                Writeln(arch,'Acción Realizada: '+encasodeerror);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'');
                                CloseFile(arch);
                                Pquery:=false;
                               { Query.sql.clear;
                                Query.sql.add('update Conf_sistema set error=true');
                                Query.execsql;}
                               Query.sql.clear;
                               Query.sql.add('insert into Bitacora (fecha,hora,descripcion) values ('
                                 +'"'+ DateToStr(date)+'",'
                                 +'"'+ TimeToStr(time)+'","'
                                 +   EncasodeError+' '+(sql)+'")');
                               //showmessage(query.sql.text);
                               try
                               Query.execsql;
                               except
                               end;

                           end;
  end;

end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 0 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
    grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    grilla.AlignCol[cols_derecha[i]]:=alRight;
    grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;
      grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.FormActivate(Sender: TObject);
begin
    ActualizarGrilla;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.ActualizarGrilla;
var sql : string;
begin
    if optAsociados.Checked=True then   //MOSTRAR SOLO PRODUCTOS ASOCIADOS
    begin
    sql:='SELECT '
                  +'producto_asociado.id_producto, '
                  +'producto.descripcion, '
                  +'COUNT(producto_asociado.id_producto) AS "Productos Asociados" '
        +'FROM '
                  +'producto_asociado '
        +'INNER JOIN '
                  +'producto '
        +'ON '
                  +'producto_asociado.id_producto=producto.id_producto '
        +'GROUP BY '
                  +'producto_asociado.id_producto';
    end;
    if optTodos.Checked=True then       //MOSTRAR TODOS LOS PRODUCTOS
    begin
    sql:='SELECT '
                  +'producto.id_producto, '
                  +'producto.descripcion, '
                  +'COUNT(producto_asociado.id_producto) AS "Productos Asociados" '
        +'FROM '
                  +'producto '
        +'LEFT JOIN '
                  +'producto_asociado '
        +'ON '
                  +'(producto.ID_PRODUCTO = producto_asociado.ID_PRODUCTO) '
        +'GROUP BY '
                  +'producto.DESCRIPCION';
    end;

   PQuery(QProductos,sql,'o','Consulta productos');
   LlenaGrid(G, QProductos, [80,200,130], [0]);
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.optAsociadosClick(Sender: TObject);
begin
   ActualizarGrilla;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.optTodosClick(Sender: TObject);
begin
   ActualizarGrilla;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.GDblClick(Sender: TObject);
begin
  if QProductos.Recordcount=0 then
      Exit;
   Application.CreateForm(TfrmDetalle, frmDetalle);
   //PARAMETROS QUE PASAMOS AL OTRO FORMULARIO
   frmDetalle.txtID.Text:=G.Cells[0,G.Row];
   frmDetalle.txtNombre.Text:=G.Cells[1,G.Row];
   frmDetalle.TProductoAsociado.Filter:='id_producto='+Trim(frmDetalle.txtID.Text);
   frmDetalle.TProductoAsociado.Filtered:=True;
   frmDetalle.TProductoAsociado.Active:=True;
   frmDetalle.ShowModal;
   frmDetalle.Destroy;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.btnEliminarClick(Sender: TObject);
var
   sql:string;
begin
   //SI NO HAY REGISTROS PARA ELIMINAR SALIMOS
   if QProductos.RecordCount=0 then
      Exit;

   if Application.MessageBox('¿Está seguro de eliminar los productos asociados?','Pregunta', MB_YESNO+MB_ICONQUESTION)=IdNo then
      exit;
   sql:='delete from producto_asociado where id_producto="'+G.Cells[0,G.Row]+'"';
   Pquery(QProductos,sql,'e','Tratando de borrar');
   ActualizarGrilla;
end;
//***************************************************************************//
end.
