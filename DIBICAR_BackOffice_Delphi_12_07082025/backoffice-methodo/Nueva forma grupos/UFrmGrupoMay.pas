unit UFrmGrupoMay;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls;

type
  TFrmgrupMay = class(TForm)
    Grabar: TButton;
    Cancelar: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    procedure CancelarClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    function Text2BD(S:String):String;
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmgrupMay: TFrmgrupMay;

implementation
uses UfrmMGrupomay;
{$R *.DFM}

function TFrmgrupMay.Text2BD(S:String):String;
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

procedure TFrmgrupMay.CancelarClick(Sender: TObject);
begin
UfrmMGrupomay.FrmMgrupomay.grupmay.cancel;
close;
end;

procedure TFrmgrupMay.GrabarClick(Sender: TObject);
begin
  If Trim(DBEdit2.text)='' then begin
    showmessage('Indique el Nombre');
    DBEdit2.SetFocus;
    exit;
  end;


UfrmMGrupomay.FrmMgrupomay.grupmay.post;
close;
end;

procedure TFrmgrupMay.DBEdit2Exit(Sender: TObject);
begin
   dbedit2.Text:=trim(text2bd(dbedit2.Text));
end;

procedure TFrmgrupMay.DBEdit3Exit(Sender: TObject);
begin
    dbedit3.Text:=trim(text2bd(dbedit3.Text));
end;

end.
