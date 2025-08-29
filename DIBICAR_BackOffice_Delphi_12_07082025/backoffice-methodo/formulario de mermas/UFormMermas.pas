unit UFormMermas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Aligrid, Buttons, Db, DBTables, shared;

type
  TfrmMerma_main = class(TForm)
    txtDescripcion: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txtID: TEdit;
    txtAccion: TEdit;
    GM: TStringAlignGrid;
    btnEditar: TBitBtn;
    btnNuevo: TBitBtn;
    btnGrabar: TBitBtn;
    btnSalir: TBitBtn;
    QMermas: TQuery;
    QMaximo2: TQuery;
    Label4: TLabel;
    GroupBox2: TGroupBox;
    ckComentario: TCheckBox;
    ckActivo: TCheckBox;
    QDetalles: TQuery;
    txtTipo: TEdit;
    procedure btnEditarClick(Sender: TObject);
    procedure btnNuevoClick(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);

  private
    { Private declarations }
  public
    procedure ActualizarGrilla;
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);

    { Public declarations }
  end;

var
  frmMerma_main: TfrmMerma_main;

implementation

{$R *.DFM}

procedure TfrmMerma_main.btnEditarClick(Sender: TObject);
var sql:string;
comentario, activo:integer;
begin
  if QMermas.RecordCount=0 then
  begin
    Application.MessageBox('No hay mermas para editar','Error',
    MB_OK+MB_ICONEXCLAMATION);
    txtDescripcion.SetFocus;
    Exit;
  end;

  if GM.Cells[0,GM.Row]='' then
    Exit;
  txtAccion.Text:='2';

  txtID.Text:=GM.Cells[0,GM.Row];
  txtTipo.Text:=GM.Cells[1,GM.Row];
  txtDescripcion.Text:=GM.Cells[2,GM.Row];

  txtTipo.Enabled:=false;
  txtDescripcion.Enabled:=false;

  sql:='SELECT comentario,activo FROM merma WHERE id_merma="'+trim(txtID.Text)+'"';
  PQuery(QDetalles,sql,'o','Consulta detalle');
  comentario:=QDetalles.FieldByName('comentario').asInteger;
  activo:=QDetalles.FieldByName('activo').asInteger;

  if (comentario=1)   then
        ckComentario.Checked:=true
  else  ckComentario.Checked:=false;

  if (activo=1)   then
        ckActivo.Checked:=true
  else  ckActivo.Checked:=false;

end;

procedure TfrmMerma_main.btnNuevoClick(Sender: TObject);
var sql: string;
begin
  txtAccion.Text:='1';
  txtID.Text:='';
  txtTipo.Text:='';
  txtDescripcion.Text:='';
  ckComentario.Checked:=false;
  ckActivo.Checked:=false;
//  tipo.ItemIndex:=-1;
  //chk_merma.Checked:=false;
  //chk_merma.Enabled:=false;

  sql:='SELECT max(id_merma) AS maximo FROM merma';
  PQuery(QMaximo2,sql,'o','Consulta máximo ID_MERMA');

  if QMaximo2.FieldByName('maximo').AsInteger<>0 then
    txtID.Text:=IntToStr(QMaximo2.FieldByName('maximo').AsInteger+1)
  else
    txtID.Text:='1';

  txtTipo.Enabled:=true;
  txtDescripcion.Enabled:=true;
  {txtTipo.Text:='1';}
  txtTipo.SetFocus;

end;

procedure TfrmMerma_main.btnSalirClick(Sender: TObject);
begin
Close;
end;

procedure TfrmMerma_main.btnGrabarClick(Sender: TObject);
var valor,existe:integer;
sql,comentario,activo:string;
begin
{ 1: nuevo   ; 2: editar ; 3: eliminar }
  if ( (trim(txtDescripcion.Text)='') or (trim(txtTipo.Text)='') ) then
  begin
    Application.MessageBox('Ingrese tipo y descripción de merma','Error',MB_OK+MB_ICONEXCLAMATION);
    txtDescripcion.SetFocus;
    Exit;
  end;

  valor:=strtoint(txtAccion.Text);

  case  valor of
  1: begin
        sql:='SELECT count(*) as existe FROM merma WHERE tipo like "'+txtTipo.Text+'"';
        PQuery(QDetalles,sql,'o','Busca si la merma existe');
        existe:=QDetalles.FieldByName('existe').asInteger;
        if (existe>0) then
          begin
             Application.MessageBox('Ya existe una razon con ese tipo','Error',MB_OK+MB_ICONEXCLAMATION);
             txtTipo.SetFocus;
             exit;
          end;
        sql:='INSERT INTO merma (tipo,descripcion) VALUES("'+txtTipo.Text+'","'+txtDescripcion.Text+'")';
        PQuery(QMermas,sql,'e','Inserta nueva merma');
     end;
  2: begin
        if (ckComentario.Checked) then
                comentario:='1'
        else    comentario:='0';
        if (ckActivo.Checked)  then
                activo:='1'
        else    activo:='0';
        
        sql:='UPDATE merma SET tipo="'+txtTipo.Text+'",descripcion="'+txtDescripcion.Text+'",comentario="'+comentario+'",activo="'+activo+'"'+
        ' WHERE id_merma="'+txtID.Text+'"';
        PQuery(QMermas,sql,'e','Actualiza merma');
     end;
  end;
  ActualizarGrilla;
  btnNuevo.Click;
end;

procedure TfrmMerma_main.btnEliminarClick(Sender: TObject);
var
  sql:string;
begin
  //VERIFICAR QUE HAY UNA RAZON SELECCIONADA
  if GM.Cells[0,GM.Row]='' then
  begin
    Application.MessageBox('Debe seleccionar una merma para eliminar','Error',
    MB_OK+MB_ICONEXCLAMATION);
    GM.SetFocus;
    Exit;
  end;

  sql:='UPDATE merma SET borrado="1"  WHERE id_merma="'+Trim(GM.Cells[0,GM.Row])+'"';
  PQuery(QMermas,sql,'e','Borrando merma');
  ActualizarGrilla;
  btnNuevoClick(Sender);
end;

Procedure TfrmMerma_main.ActualizarGrilla;
var
  sql:string;
begin
  //llenamos la grilla
  sql:='SELECT id_merma as "ID",tipo as "Tipo Merma" ,descripcion as "Descripción" FROM merma '
  +' ORDER BY tipo ASC';
  PQuery(QMermas,sql,'o','Consulta mermas');
  LlenaGrid(GM, QMermas, [50,70,300], []);
end;
procedure TfrmMerma_main.FormActivate(Sender: TObject);
begin
ActualizarGrilla;
btnNuevo.Click;
end;

procedure TfrmMerma_main.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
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


end.
