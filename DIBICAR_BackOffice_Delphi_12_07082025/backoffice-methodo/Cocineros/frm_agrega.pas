unit frm_agrega;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, Dialogs, StdCtrls, DB, dmBD, shared, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  Tfrmagrega = class(TForm)
    Label1: TLabel;
    Button1: TcxButton;
    Button2: TcxButton;
    txt_nombre: TEdit;
    txt_login: TEdit;
    Button3: TcxButton;
    Label2: TLabel;
    Label3: TLabel;
    Txt_Password: TEdit;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmagrega: Tfrmagrega;

implementation

{$R *.dfm}

procedure Tfrmagrega.Button1Click(Sender: TObject);
var
s:string;
begin
if (txt_nombre.Text = '') or (txt_login.Text = '') or (txt_password.Text = '')  then
begin
  showmessage('Debe ingresar los datos del formulario');
  exit;
end;
s:='insert into cocinero (nombre,login,clave) values ('
    +''''+txt_nombre.Text+''', '
    +''''+txt_login.Text+''','
    +''''+Txt_Password.Text+''')';

showmessage('Registro ingresado correctamente !');
ModuloBD.qSS_query1.Close;
ModuloBD.qSS_query1.SQL.Clear;
ModuloBD.qSS_query1.SQL.Add(s);
ModuloBD.qSS_query1.ExecSQL;

txt_nombre.Text:='';
txt_login.Text:='';
txt_nombre.SetFocus;

end;

procedure Tfrmagrega.Button2Click(Sender: TObject);
begin
    txt_nombre.Text:='';
    txt_login.Text:='';
    Txt_Password.Text:='';
end;

procedure Tfrmagrega.Button3Click(Sender: TObject);
begin
  TXT_NOMBRE.Text:='';
  txt_login.Text:='';
  Txt_Password.Text:='';
  frm_agrega.frmagrega.Close;

end;

end.
