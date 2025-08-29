unit UFrmGrupoMay;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TFrmgrupMay = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txt_Nombre: TEdit;
    txt_Descripcion: TEdit;
    txt_IdGrupoMayor: TEdit;
    bt_cancelar: TcxButton;
    bt_grabar: TcxButton;
    chk_activo: TCheckBox;
    function Text2BD(S:String):String;
    procedure bt_grabarClick(Sender: TObject);
    procedure bt_cancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    Edicion : boolean;

  end;

var
  FrmgrupMay: TFrmgrupMay;

implementation

uses UfrmMGrupomay, DmBD, Shared;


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

procedure TFrmgrupMay.bt_cancelarClick(Sender: TObject);
begin

   Close;

end;

procedure TFrmgrupMay.bt_grabarClick(Sender: TObject);
var

   s, activo : string;


begin

   if   chk_activo.Checked
   then activo := '1'
   else activo := '0';

   if Trim(txt_Nombre.Text) = '' then begin

      ShowMessage('Debe escribir el nombre del grupo mayor');

      Exit;

   end;

   if not(Edicion) then begin

      s := 'insert into grupomayor (id_grupomayor, nombre, descripcion, subida_cloud, activo) values ('
         + txt_IdGrupomayor.Text + ','
         + '''' + txt_Nombre.Text + ''','
         + '''' + txt_Descripcion.Text + ''','
         + '0,'
         + activo + ')';

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end
   else begin

      s := 'update grupomayor set nombre = ''' + txt_Nombre.Text + ''','
         + 'descripcion = ''' + txt_Descripcion.Text + ''','
         + 'subida_cloud = 0,'
         + 'activo = ' + activo
         + ' where id_grupomayor = ' + txt_IdGrupomayor.Text;

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end;

   FrmMGrupoMay.tSSgrupmay.Close;
   FrmMGrupoMay.tSSgrupmay.Open;

   Close;

end;

end.
