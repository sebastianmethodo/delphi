unit URazones;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DmBD,
  Data.DB, Vcl.Grids, AdvObj, BaseGrid, AdvGrid, Vcl.StdCtrls,
  Vcl.Buttons, shared, Data.Win.ADODB, AdvUtil, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmRazones = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txtID: TEdit;
    txtDescripcion: TEdit;
    btnEditar: TcxButton;
    btnEliminar: TcxButton;
    btnNuevo: TcxButton;
    btnGrabar: TcxButton;
    btnCancelar: TcxButton;
    txtTipo: TEdit;
    lbl_Item: TLabel;
    tipo: TComboBox;
    chk_merma: TCheckBox;
    G: TAdvStringGrid;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnNuevoClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure GDblClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure txtDescripcionKeyPress(Sender: TObject; var Key: Char);
    procedure GKeyPress(Sender: TObject; var Key: Char);
    procedure tipoClick(Sender: TObject);
    function Text2BD(S:String):String;
    procedure txtDescripcionExit(Sender: TObject);
  private
    { Private declarations }
  public
    procedure ActualizarGrilla;
    procedure LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);

    { Public declarations }
  end;

var
  frmRazones: TfrmRazones;

implementation

{$R *.DFM}
//***********************************************************//
procedure TfrmRazones.LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
    dato:string;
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
    grilla.ColWidths[i]:=150;
    //grilla.CellFont[i,0].Style:=[fsBold];
  end;

 // BY HSB da error esta linea, el for de arriba es el correcto
{  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end; }
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
   // grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    //grilla.AlignCol[cols_derecha[i]]:=alRight;
    //grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to Query.FieldCount-1 do begin
       case i of
         1: begin
              if Query.Fields[i].asstring = '1' then
                 dato:='Eliminación'
              else
                 dato:='Delivery';
            end;
         3: begin
              if Query.Fields[i].asstring = '0' then
                 dato:='NO'
              else
                 dato:='SI';
            end;
         else
           dato:=Query.Fields[i].asstring;
       end;
       grilla.Cells[i,j]:=dato;
     //  grilla.CellFont[i,j].Style:=[];
    end;
    Query.Next;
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
  tipo.items.add('RAZÓN DE ELIMINACIÓN');
  tipo.items.Add('ACCESORIOS PARA DELIVERY');
  btnNuevoClick(Sender);
end;
//***********************************************************//
Procedure TfrmRazones.ActualizarGrilla;
var
  sql:string;
begin
  //llenamos la grilla
  sql:='SELECT id_razon as ''ID'',tipo as "Tipo Razón" ,descripcion as ''Descripción'',produce_merma as ''Merma?'' FROM razones '
  +' WHERE borrado=0  ORDER BY id_razon';
  PQueryADO(ModuloBD.qSS_QRazones,sql,'o','Consulta razones');
  LlenaGrid(G, ModuloBD.qSS_QRazones, [50,70,300,-1], []);
end;
//***********************************************************//
procedure TfrmRazones.btnNuevoClick(Sender: TObject);
var
  sql:string;
begin
  txtID.Text:='';
  txtTipo.Text:='';
  txtDescripcion.Text:='';
  tipo.ItemIndex:=0;
  chk_merma.Checked:=false;
  chk_merma.Enabled:=false;

  sql:='SELECT max(id_razon) AS maximo FROM razones';
  PQueryADO(ModuloBD.qSS_QMaximo,sql,'o','Consulta máximo ID_RAZON');

  if ModuloBD.qSS_QMaximo.FieldByName('maximo').AsInteger<>0 then
    txtID.Text:=IntToStr(ModuloBD.qSS_QMaximo.FieldByName('maximo').AsInteger+1)
  else
    txtID.Text:='1';

  txtTipo.Text:='1';
  //tipo.SetFocus;

  txtDescripcion.SetFocus;
end;
//***********************************************************//
procedure TfrmRazones.btnEditarClick(Sender: TObject);
begin
  if ModuloBD.qSS_QRazones.RecordCount=0 then
  begin
    Application.MessageBox('¡No hay "razones" para editar!','Error',
    MB_OK+MB_ICONEXCLAMATION);
    txtDescripcion.SetFocus;
    Exit;
  end;

  if G.Cells[0,G.Row]='' then
    Exit;

  txtID.Text:=G.Cells[0,G.Row];
  if uppercase(G.Cells[1,G.Row]) = 'DELIVERY' then begin
     txtTipo.Text:='2';
     tipo.ItemIndex:=1;
     chk_merma.Checked:=false;
     chk_merma.Enabled:=false;
  end
  else begin
     txtTipo.Text:='1';
     tipo.ItemIndex:=0;
     chk_merma.Enabled:=true;
     if uppercase(G.Cells[3,G.Row]) = 'SI' then
         chk_merma.Checked:=true
     else
         chk_merma.Checked:=false;
  end;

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

 if MessageDlg('Va a eliminar la Razon. ¿Desea continuar?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then
  begin

      sql:='UPDATE razones SET borrado=''1''  WHERE id_razon='''+Trim(G.Cells[0,G.Row])+'''';
      PQueryADO(ModuloBD.qSS_QRazones,sql,'e','Borrando razón');
      ActualizarGrilla;
      btnNuevoClick(Sender);

  end;

end;
//***********************************************************//
procedure TfrmRazones.btnGrabarClick(Sender: TObject);
var
  sql:string;
  fila,merma:integer;
begin

  if tipo.ItemIndex = -1 then begin
    Application.MessageBox('¡Ingrese el tipo de razón (Eliminación o Delivery)!','Error',
    MB_OK+MB_ICONEXCLAMATION);
    tipo.SetFocus;
    Exit;
  end;

  if trim(txtDescripcion.Text) = '' then begin
    Application.MessageBox('¡Ingrese la descripción!','Error',
    MB_OK+MB_ICONEXCLAMATION);
    txtDescripcion.SetFocus;
    Exit;
  end;

  txtDescripcion.Text:=UpperCase(txtDescripcion.Text);

  if chk_merma.Checked then
       merma:=1
  else
       merma:=0;

  sql:='SELECT id_razon FROM razones WHERE id_razon='''+Trim(txtID.Text)+'''';
  PQueryADO(ModuloBD.qSS_QRazones,sql,'o','Consulta id_razon');

  if ModuloBD.qSS_QRazones.RecordCount<>0 then begin //ACTUALIZAMOS
    sql:='UPDATE razones SET '
       +' tipo = '+txtTipo.Text+','
       +' descripcion = '''+txtDescripcion.Text+''','
       +' produce_merma = '+IntToStr(merma)
       +' WHERE id_razon = '+txtID.Text;
  end
  else begin //INSERTAMOS
    sql:='INSERT INTO razones(id_razon, tipo, descripcion, borrado,produce_merma)'
    +' VALUES ('+txtID.Text+','+txttipo.Text+','''+txtDescripcion.Text+''',0,'+IntToStr(merma)+')';
  end;
  PQueryADO(ModuloBD.qSS_QRazones,sql,'e','Insertando / Actualizando Razones');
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
procedure TfrmRazones.tipoClick(Sender: TObject);
begin
   //showmessage(IntToStr(tipo.itemindex));
   if tipo.ItemIndex = 0 then begin
      chk_merma.Enabled:=true;
      txttipo.Text:='1';
   end
   else begin
      txttipo.text:='2';
      chk_merma.Checked:=false;
      chk_merma.Enabled:=false;
   end;

end;



function TfrmRazones.Text2BD(S:String):String;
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


procedure TfrmRazones.txtDescripcionExit(Sender: TObject);
begin
    txtdescripcion.Text:=trim(text2bd(txtdescripcion.Text));
end;

end.
