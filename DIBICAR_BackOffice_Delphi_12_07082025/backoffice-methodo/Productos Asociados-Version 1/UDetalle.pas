unit UDetalle;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, Grids, DBGrids, Buttons, ExtCtrls;

type
  TfrmDetalle = class(TForm)
    GDetalle: TDBGrid;
    TProductoAsociado: TTable;
    grpProducto: TGroupBox;
    lblIDProducto: TLabel;
    lblNombre: TLabel;
    txtID: TEdit;
    txtNombre: TEdit;
    txtCodigo: TEdit;
    DProductoAsociado: TDataSource;
    btnCancelar: TBitBtn;
    btnEnter: TBitBtn;
    btnBorrar: TBitBtn;
    Label1: TLabel;
    QCodigos: TQuery;
    chkEscanearEscribir: TCheckBox;
    Timer1: TTimer;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEnterClick(Sender: TObject);
    procedure btnBorrarClick(Sender: TObject);
    procedure GDetalleCellClick(Column: TColumn);
    procedure GDetalleKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure chkEscanearEscribirClick(Sender: TObject);
    procedure txtCodigoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GDetalleKeyPress(Sender: TObject; var Key: Char);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
  end;

var
  frmDetalle: TfrmDetalle;

implementation

uses UProductosAsociados;

{$R *.DFM}
//***************************************************************************//
procedure TfrmDetalle.btnCancelarClick(Sender: TObject);
begin
    TProductoAsociado.Active:=False;
    Close;
end;
//***************************************************************************//
procedure TfrmDetalle.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    TProductoAsociado.Active:=False;
    frmConfigProductosAsociados.ActualizarGrilla;
end;
//***************************************************************************//
procedure TfrmDetalle.btnEnterClick(Sender: TObject);
var
   sql:string;
begin
  if txtCodigo.Text='' then
  begin
     txtCodigo.SetFocus;
     Exit;
  end;

  //VERIFICAR QUE NO SE REPITA EL CODIGO
  sql:='SELECT codigo FROM producto_asociado '
      +'WHERE codigo="'+Trim(txtCodigo.Text)+'"';
  PQuery(QCodigos,sql,'o','Consultando si codigo ya está agregado');
  if Not QCodigos.Eof then
  begin
     txtCodigo.SetFocus;
     txtCodigo.SelectAll;
     Exit;
  end;
  //GRABACION
  with TProductoAsociado do
  begin
       Append;
       FieldByName('id_producto').AsInteger := StrToInt(txtID.Text);
       FieldByName('codigo').AsString := Trim(txtCodigo.Text);
       FieldByName('descripcion').AsString := 'Escriba la descripcion';
       Post;
  end;
  //SELECCIONAR UNA CELDA
  if chkEscanearEscribir.Checked=True then
  begin
     with TStringGrid(GDetalle) do
     begin
          Col:=3;
          EditorMode:=True;
          SetFocus;
          Exit;
     end;
  end;
  txtCodigo.SetFocus;
  txtCodigo.SelectAll;
end;
//***************************************************************************//
procedure TfrmDetalle.btnBorrarClick(Sender: TObject);
begin
   if Not TProductoAsociado.Eof then
       TProductoAsociado.Delete;
end;
//***************************************************************************//
Function TfrmDetalle.PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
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
procedure TfrmDetalle.GDetalleCellClick(Column: TColumn);
begin
    if TStringGrid(GDetalle).Col<>3 then
    begin
       TStringGrid(GDetalle).Col:=3;  //Columna
       TStringGrid(GDetalle).SetFocus;
    end;
end;
//***************************************************************************//
procedure TfrmDetalle.GDetalleKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if TStringGrid(GDetalle).Col<>3 then
   begin
     TStringGrid(GDetalle).Col:=3;  //Columna
     TStringGrid(GDetalle).SetFocus;
     Exit;
   end;
end;
//***************************************************************************//
procedure TfrmDetalle.chkEscanearEscribirClick(Sender: TObject);
begin
   txtCodigo.SelectAll;
   txtCodigo.SetFocus;
end;
//***************************************************************************//
procedure TfrmDetalle.txtCodigoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key)=13 then
     btnEnterClick(Sender);
end;
//***************************************************************************//
procedure TfrmDetalle.GDetalleKeyPress(Sender: TObject; var Key: Char);
begin
   if Ord(Key)=13 then
   begin
     txtCodigo.SetFocus;
     txtCodigo.SelectAll;
   end;
end;
//***************************************************************************//
procedure TfrmDetalle.Timer1Timer(Sender: TObject);
begin
    //ARREGLA PROBLEMA DE HACER DOBLE CLIC DESDE EL OTRO FORM
    //PARA QUE NO QUEDE LA GRILLA CON EL FOCO
    GDetalle.Enabled:=True;
    GDetalle.Refresh;
    Timer1.Interval:=0;
    Timer1.Destroy;
end;
//***************************************************************************//
end.
