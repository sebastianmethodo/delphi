unit UFormMermas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids,  Buttons, Db, AdvObj, BaseGrid, shared, DmBD,
  AdvGrid, Data.Win.ADODB, AdvUtil, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmMerma_main = class(TForm)
    txtDescripcion: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txtID: TEdit;
    txtAccion: TEdit;
    btnEditar: TcxButton;
    btnNuevo: TcxButton;
    btnGrabar: TcxButton;
    btnSalir: TcxButton;
    Label4: TLabel;
    GroupBox2: TGroupBox;
    ckComentario: TCheckBox;
    ckActivo: TCheckBox;
    txtTipo: TEdit;
    GM: TAdvStringGrid;
    procedure btnEditarClick(Sender: TObject);
    procedure btnNuevoClick(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    function Text2BD(S:String):String;
    procedure txtTipoExit(Sender: TObject);
    procedure txtDescripcionExit(Sender: TObject);


  private
    { Private declarations }
  public
    procedure ActualizarGrilla;
    procedure LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);

    { Public declarations }
  end;

var
  frmMerma_main: TfrmMerma_main;

implementation

{$R *.DFM}

procedure TfrmMerma_main.btnEditarClick(Sender: TObject);
var

sql:string;
comentario, activo:integer;

begin

   if ModuloBD.qSS_QMermas.RecordCount=0 then begin

      Application.MessageBox('No hay mermas para editar','Error',
      MB_OK+MB_ICONEXCLAMATION);
      txtDescripcion.SetFocus;
      Exit;

   end;

   if   GM.Cells[0,GM.Row]=''
   then Exit;

   txtAccion.Text:='2';

   txtID.Text          := GM.Cells[0,GM.Row];
   txtTipo.Text        := GM.Cells[1,GM.Row];
   txtDescripcion.Text := GM.Cells[2,GM.Row];

   txtTipo.Enabled        := true;
   txtDescripcion.Enabled := true;

   sql:='SELECT comentario, activo FROM merma WHERE id_merma='''+trim(txtID.Text)+'''';
   PQueryADO(ModuloBD.qSS_QDetalles,sql,'o','Consulta detalle');

   comentario := ModuloBD.qSS_QDetalles.FieldByName('comentario').asInteger;
   activo     := ModuloBD.qSS_QDetalles.FieldByName('activo').asInteger;

   if   comentario=1
   then ckComentario.Checked:=true
   else ckComentario.Checked:=false;

   if   activo=1
   then ckActivo.Checked:=true
   else ckActivo.Checked:=false;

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

  sql:='SELECT max(id_merma) AS maximo FROM merma';
  PQueryADO(ModuloBD.qSS_QMaximo2,sql,'o','Consulta máximo ID_MERMA');

  if   ModuloBD.qSS_QMaximo2.FieldByName('maximo').AsInteger<>0
  then txtID.Text:=IntToStr(ModuloBD.qSS_QMaximo2.FieldByName('maximo').AsInteger+1)
  else txtID.Text:='1';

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
var

   valor,existe:integer;

   sql,comentario,activo:string;

begin

   { 1: nuevo   ; 2: editar ; 3: eliminar }
   if trim(txtTipo.Text)='' then begin

      Application.MessageBox('Ingrese tipo de merma','Error',MB_OK+MB_ICONEXCLAMATION);
      txtDescripcion.SetFocus;
      Exit;

   end;

   valor:=strtoint(txtAccion.Text);

   if   (ckComentario.Checked)
   then comentario:='1'
   else comentario:='0';

   if   (ckActivo.Checked)
   then activo:='1'
   else activo:='0';

   case  valor of

      1: begin

            sql := 'SELECT count(*) as existe FROM merma WHERE tipo like '''+txtTipo.Text+'''';

            PQueryADO(ModuloBD.qSS_QDetalles,sql,'o','Busca si la merma existe');

            existe := ModuloBD.qSS_QDetalles.FieldByName('existe').asInteger;

            if (existe>0) then begin

               Application.MessageBox('Ya existe una razon con ese tipo','Error',MB_OK+MB_ICONEXCLAMATION);

               txtTipo.SetFocus;

               exit;

            end;

            sql := 'INSERT INTO merma (tipo, descripcion, activo, comentario) VALUES ('
                 + '''' + txtTipo.Text + ''','
                 + '''' + txtDescripcion.Text + ''','
                 + '''' + activo + ''','
                 + '''' + comentario +''')';

            PQueryADO(ModuloBD.qSS_QMermas,sql,'e','Inserta nueva merma');

         end;

      2: begin

            if   ckComentario.Checked
            then comentario:='1'
            else comentario:='0';
            if   ckActivo.Checked
            then activo:='1'
            else activo:='0';

            sql := 'UPDATE merma SET tipo = '''+txtTipo.Text+''',descripcion='''+txtDescripcion.Text+''',comentario='''+comentario+''',activo='''+activo+''''
                 + ' WHERE id_merma='''+txtID.Text+'''';

            PQueryADO(ModuloBD.qSS_QMermas,sql,'e','Actualiza merma');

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
  if GM.Cells[0,GM.Row]='' then begin

    Application.MessageBox('Debe seleccionar una merma para eliminar','Error',
    MB_OK+MB_ICONEXCLAMATION);
    GM.SetFocus;
    Exit;

  end;

  sql:='UPDATE merma SET borrado=''1''  WHERE id_merma='''+Trim(GM.Cells[0,GM.Row])+'''';
  PQueryADO(ModuloBD.qSS_QMermas,sql,'e','Borrando merma');

  ActualizarGrilla;

  btnNuevoClick(Sender);

end;

Procedure TfrmMerma_main.ActualizarGrilla;
var
  sql:string;
begin

  //llenamos la grilla
  sql:='SELECT id_merma as ''ID'',tipo as "Tipo Merma" ,descripcion as ''Descripción'' FROM merma ORDER BY tipo ASC';

  PQueryADO(ModuloBD.qSS_QMermas,sql,'o','Consulta mermas');

  LlenaGrid(GM, ModuloBD.qSS_QMermas, [50,150,300], []);

end;

procedure TfrmMerma_main.FormActivate(Sender: TObject);
begin
ActualizarGrilla;
btnNuevo.Click;
gm.ColWidths[0]:=0;
end;



procedure TfrmMerma_main.LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin

   for i:= 0 to grilla.RowCount
   do  grilla.Rows[i].Clear;


   grilla.RowCount  := 2;
   grilla.ColCount  := Query.FieldCount;
   grilla.FixedRows := 1;
   grilla.Fixedcols := 0;

   for i:=0 to grilla.ColCount-1
   do  grilla.ColWidths[i]:=50;

   for i:=1 to high(medidas)
   do  grilla.ColWidths[i]:=medidas[i];

   for i := 0 to Query.FieldCount - 1
   do  grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));

   agregar := false;
   j := 1;

   while not Query.eof do begin

     for i:=0 to query.FieldCount-1
     do  grilla.Cells[i,j] := query.Fields[i].asstring;

     query.Next;

     if   agregar
     then grilla.RowCount := grilla.RowCount+1;

     j := j+1;

     agregar := true;

   end;

end;

function TfrmMerma_main.Text2BD(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if ((((Ord(M)>=33) and (Ord(M)<=41) and (Ord(M)<>37)) or ((Ord(M)>=58) and (Ord(M)<=64))) or (((Ord(M)>=91) and (Ord(M)<=96)) or ((M='¿') or (M='¡'))) or
         (((Ord(M)>=123) and (Ord(M)<=163)) or ((Ord(M)>=166) and (Ord(M)<=208)))) or ((((Ord(M)>=210) and (Ord(M)<=240)) or ((Ord(M)>=242) and (Ord(M)<=254)))) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;

   Text2BD:=S;
end;

procedure TfrmMerma_main.txtTipoExit(Sender: TObject);
begin
   txttipo.Text:=trim(text2bd(txttipo.Text));
end;

procedure TfrmMerma_main.txtDescripcionExit(Sender: TObject);
begin
    txtdescripcion.Text:=trim(text2bd(txtdescripcion.Text));
end;

end.
