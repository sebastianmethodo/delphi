unit UFrmUnidades;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db,  shared, Vcl.ExtCtrls;

type
  TFrmUnidades = class(TForm)
    Agregar: TButton;
    Cancelar: TButton;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure CancelarClick(Sender: TObject);
    procedure AgregarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
    function Text2BD(S:String):String;
    procedure DBEdit3Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmUnidades: TFrmUnidades;

implementation

uses ufrmMunidades, DmBD;

{$R *.DFM}

procedure TFrmUnidades.CancelarClick(Sender: TObject);
begin

   ufrmMunidades.FrmMUnidades.tSSunidades.cancel;

   close;

end;

procedure TFrmUnidades.AgregarClick(Sender: TObject);
begin

   if   (Trim(DbEdit2.text) = '') or (Trim(DbEdit3.text) = '')
   then begin

      showmessage('Debe ingresar ambos campos');
      exit;

   end
   else begin

      with ModuloBD.qSS_QUnidad do begin

         //UNIDAD
         sql.clear;
         sql.add('select * from Unidad where upper(nombre) = ''' + UpperCase(DBedit2.text) + '''');
         open;

         if Recordcount > 0 then begin

            showmessage('Unidad existente');
            exit;

         end;

         close;

         //ABREVIATURA
         sql.clear;
         sql.add('select * from Unidad where Upper(Abrev) = ''' + Uppercase(DBedit3.text) + '''');
         open;

         if Recordcount > 0 then begin

            showmessage('Abreviatura existente');
            exit;

         end;

         close;

         FrmMUnidades.tSSunidadesNombre.AsString := DBEdit2.Text;
         FrmMUnidades.tSSunidadesAbrev.AsString  := DBEdit3.Text;

         FrmMUnidades.tSSunidades.post;

      end;

      close;

   end;

end;

procedure TFrmUnidades.FormActivate(Sender: TObject);
begin
 DBEdit1.DataSource:=FrmMunidades.DataSource1;
 DBEdit2.DataSource:=FrmMunidades.DataSource1;
 DBEdit3.DataSource:=FrmMunidades.DataSource1;
 DBEdit2.SetFocus;
end;

function TFrmUnidades.Text2BD(S:String):String;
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

procedure TFrmUnidades.DBEdit2Exit(Sender: TObject);
begin
     DBEdit2.Text:=Trim(Text2BD(DBEdit2.Text));
end;

procedure TFrmUnidades.DBEdit3Exit(Sender: TObject);
begin
    DBEdit3.Text:=Trim(text2bd(DBEdit3.Text));
end;

end.
