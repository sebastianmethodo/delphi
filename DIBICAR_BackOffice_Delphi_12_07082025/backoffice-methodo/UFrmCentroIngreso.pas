unit UFrmCentroIngreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, dmBd, shared, Db, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmCentroIngreso = class(TForm)
    Grabar: TcxButton;
    Cancelar: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    Centro_Id: TLabel;
    Centro_Nombre: TEdit;
    Label3: TLabel;
    Caja_asociada: TComboBox;
    Label4: TLabel;
    procedure CancelarClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    function Text2BD(S:String):String;
    procedure Centro_NombreExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCentroIngreso: TFrmCentroIngreso;

implementation
uses UFrmMCentroIngreso;
{$R *.DFM}


function TFrmCentroIngreso.Text2BD(S:String):String;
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

procedure TFrmCentroIngreso.CancelarClick(Sender: TObject);
begin
  close;
end;

procedure TFrmCentroIngreso.GrabarClick(Sender: TObject);
var s:string;
    aux:integer;
begin
{UFrmMCentroIngreso.FrmMCentroIngreso.cingreso.post; }
  if trim(centro_nombre.Text) = '' then begin
     Showmessage('Debe ingresar el nombre del Centro de Ingreso');
     centro_nombre.SetFocus;
     Exit;
  end;
  if caja_asociada.Text = '' then begin
     ShowMessage('Debe indicar que caja esta asociado el Centro de Ingreso');
     caja_asociada.SetFocus;
     Exit;
  end;

  s:='Insert into centro_ingreso (id_centroingreso,nombre,caja_asociada,subida_cloud) values ('
         + centro_id.Caption
         +','''+centro_nombre.Text+''','
         +''''+caja_asociada.Text+''',0)';
  PQueryADO(ModuloBD.qSS_qAdd,s,'e','Ingresar C Ingreso.');

  ModuloBD.qSS_qAdd.close;
  close;
end;

procedure TFrmCentroIngreso.FormCreate(Sender: TObject);
var s:string;
begin
  Centro_Nombre.text:='';
  Centro_Id.caption:='1';

  s:='select max(id_centroingreso) from centro_ingreso';
  PQueryADO(ModuloBD.qSS_qAdd,s,'o','PTransferArtBodega');

  If trim(modulobd.qSS_qadd.Fields[0].AsString) <>'' then
    Centro_Id.caption:=trim(IntToStr(modulobd.qSS_qadd.Fields[0].AsInteger + 1));

  ModuloBD.qSS_qAdd.close;

  s:='select SUBSTRING(DOCUMENTO,8,50) as NOMBRE from tipo_docto where upper(documento) LIKE ''BOLETA%'' order by nombre';
  ModuloBD.qSS_Q3.Close;
  ModuloBD.qSS_Q3.SQL.Clear;
  ModuloBD.qSS_Q3.SQL.Add(s);
  ModuloBD.qSS_Q3.Open;
  caja_asociada.Clear;
  While not ModuloBD.qSS_Q3.Eof do begin
      caja_asociada.Items.Add(ModuloBD.qSS_Q3.FieldByName('nombre').AsString);
      ModuloBD.qSS_Q3.Next;
  end;
end;

procedure TFrmCentroIngreso.FormActivate(Sender: TObject);
begin
  Centro_Nombre.setfocus;
end;

procedure TFrmCentroIngreso.Centro_NombreExit(Sender: TObject);
begin
   centro_nombre.Text:=trim(text2bd(centro_nombre.Text));
end;

end.
