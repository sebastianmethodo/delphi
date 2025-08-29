unit UfrmMGrupoMayorArt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, DB, DBTables;

type
  TfrmmgrupoMayorart = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Button1: TButton;
    Button2: TButton;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    cbx_grpmayor: TDBLookupComboBox;
    qGrpMayor: TQuery;
    DataSource1: TDataSource;
    Txt_IdGrpMayor: TEdit;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    function Text2BD(S:String):String;
    procedure DBEdit1Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmmgrupoMayorart: TfrmmgrupoMayorart;

implementation
    uses UfrmGMayorArt;
{$R *.DFM}

function TfrmmgrupoMayorart.Text2BD(S:String):String;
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

procedure TfrmmgrupoMayorart.Button2Click(Sender: TObject);
begin
   frmGMayorArt.Table1.cancel;
   close;
end;

procedure TfrmmgrupoMayorart.Button1Click(Sender: TObject);
begin
   If trim(DBEdit1.Text) = '' then begin
     showmessage('Indique el nombre');
     DBEdit1.setfocus;
     exit;
   end;

   if cbx_grpmayor.Text = '' then begin
       ShowMessage('Debe seleccionar el Grupo Mayor');
       cbx_grpmayor.SetFocus;
       Exit;
   end;

   FrmGMayorArt.Table1Nombre.AsString:=trim(DBEdit1.Text);
   FrmGMayorArt.Table1Id_Grupomayor.AsString:=IntToStr(cbx_grpmayor.KeyValue);

   if cbx_grpmayor.KeyValue <> StrToInt(Txt_IdGrpMayor.Text) then
       frmGMayorArt.Table1.Post;
       
   Close;
end;

procedure TfrmmgrupoMayorart.DBEdit1Exit(Sender: TObject);
begin
  dbedit1.Text:=trim(text2bd(dbedit1.Text));
end;

end.
