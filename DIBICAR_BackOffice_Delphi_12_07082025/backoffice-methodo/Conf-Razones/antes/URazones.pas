unit URazones;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Aligrid, Db, DBTables, shared;

type
  TfrmRazones = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txtID: TEdit;
    txtDescripcion: TEdit;
    btnEditar: TBitBtn;
    btnEliminar: TBitBtn;
    btnNuevo: TBitBtn;
    btnGrabar: TBitBtn;
    btnCancelar: TBitBtn;
    G: TStringAlignGrid;
    QRazones: TQuery;
    txtTipo: TEdit;
    QMaximo: TQuery;
    lbl_Item: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnNuevoClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure GDblClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure txtDescripcionKeyPress(Sender: TObject; var Key: Char);
    procedure GKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    procedure ActualizarGrilla;
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);

    { Public declarations }
  end;

var
  frmRazones: TfrmRazones;

implementation

{$R *.DFM}
//***********************************************************//
procedure TfrmRazones.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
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
//***********************************************************//
procedure TfrmRazones.btnCancelarClick(Sender: TObject);
begin
  Close;
end;
//***********************************************************//
procedure TfrmRazones.FormActivate(Sender: TObject);
begin
  ActualizarGrilla;
  btnNuevoClick(Sender);
end;
//***********************************************************//
Procedure TfrmRazones.ActualizarGrilla;
var
  sql:string;
begin
  //llenamos la grilla
  sql:='SELECT id_razon,tipo,descripcion FROM razones '
  +' WHERE tipo="1" and (borrado="0" OR borrado="") ORDER BY id_razon';
  PQuery(QRazones,sql,'o','Consulta razones');
  LlenaGrid(G, QRazones, [70,50,345], []);
end;
//***********************************************************//
procedure TfrmRazones.btnNuevoClick(Sender: TObject);
var
  sql:string;
begin
  txtID.Text:='';
  txtTipo.Text:='';
  txtDescripcion.Text:='';

  sql:='SELECT max(id_razon) AS maximo FROM razones';
  PQuery(QMaximo,sql,'o','Consulta máximo ID_RAZON');

  if QMaximo.FieldByName('maximo').AsInteger<>0 then
    txtID.Text:=IntToStr(QMaximo.FieldByName('maximo').AsInteger+1)
  else
    txtID.Text:='1';

  txtTipo.Text:='1';
  txtDescripcion.SetFocus;
end;
//***********************************************************//
procedure TfrmRazones.btnEditarClick(Sender: TObject);
begin
  if QRazones.RecordCount=0 then
  begin
    Application.MessageBox('¡No hay "razones" para editar!','Error',
    MB_OK+MB_ICONEXCLAMATION);
    txtDescripcion.SetFocus;
    Exit;
  end;

  if G.Cells[0,G.Row]='' then
    Exit;

  txtID.Text:=G.Cells[0,G.Row];
  txtTipo.Text:=G.Cells[1,G.Row];
  txtDescripcion.Text:=G.Cells[2,G.Row];
end;
//***********************************************************//
procedure TfrmRazones.GDblClick(Sender: TObject);
begin
  btnEditarClick(Sender);
end;
//***********************************************************//
procedure TfrmRazones.btnEliminarClick(Sender: TObject);
var
  sql:string;
begin
  //VERIFICAR QUE HAY UNA RAZON SELECCIONADA
  if G.Cells[0,G.Row]='' then
  begin
    Application.MessageBox('¡Primero debe seleccionar la "razón de eliminación"!','Error',
    MB_OK+MB_ICONEXCLAMATION);
    G.SetFocus;
    Exit;
  end;

  sql:='UPDATE razones SET borrado="1"  WHERE id_razon="'+Trim(G.Cells[0,G.Row])+'"';
  PQuery(QRazones,sql,'e','Borrando razón');
  ActualizarGrilla;
  btnNuevoClick(Sender);
end;
//***********************************************************//
procedure TfrmRazones.btnGrabarClick(Sender: TObject);
var
  sql:string;
  fila:integer;
begin
  if txtDescripcion.Text='' then
  begin
    Application.MessageBox('¡Ingrese la descripción!','Error',
    MB_OK+MB_ICONEXCLAMATION);
    txtDescripcion.SetFocus;
    Exit;
  end;

  txtDescripcion.Text:=UpperCase(txtDescripcion.Text);

  sql:='SELECT id_razon FROM razones WHERE id_razon="'+Trim(txtID.Text)+'"';
  PQuery(QRazones,sql,'o','Consulta id_razon');
  if QRazones.RecordCount<>0 then //ACTUALIZAMOS
  begin
    sql:='UPDATE razones SET '
       +' descripcion="'+Trim(UpperCase(txtDescripcion.Text))+'" WHERE id_razon="'+Trim(txtID.Text)+'"';
  end
  else //INSERTAMOS
  begin
    sql:='INSERT INTO razones(id_razon, tipo, descripcion, borrado)'
    +' VALUES ("'+txtID.Text+'","1","'+Trim(UpperCase(txtDescripcion.Text))+'","0")';
  end;
  PQuery(QRazones,sql,'e','Insertando / Actualizando Razones');
  fila:=G.Row;
  ActualizarGrilla;

  //POSICIONARSE EN LA FILA CORRESPONDIENTE
  if Copy(sql,1,1)='U' then
    G.Row:=Fila
  else
    G.Row:=G.RowCount-1;

  btnNuevoClick(Sender);

end;
//***********************************************************//
procedure TfrmRazones.txtDescripcionKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Ord(Key)=13 then
    btnGrabarClick(Sender);
end;
//***********************************************************//
procedure TfrmRazones.GKeyPress(Sender: TObject; var Key: Char);
begin
  if Ord(Key)=13 then
    GDblClick(Sender);
end;
//***********************************************************//
end.
