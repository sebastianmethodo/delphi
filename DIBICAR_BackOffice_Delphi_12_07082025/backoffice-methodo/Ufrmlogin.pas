unit Ufrmlogin;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DBCtrls, ExtCtrls, Db,  Ulicencia, jpeg,
  Encryp, Vcl.Imaging.pngimage, Data.Win.ADODB;

type
  TFrmLogin = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label4: TLabel;
    Login: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    password: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Image1: TImage;
    LogoCliente: TImage;
    Encrip: TTomEncryption;
    Label5: TLabel;
    Label6: TLabel;
    SS_Query1: TADOQuery;
    procedure Button1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    Procedure CargaImagenCliente;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmLogin: TFrmLogin;
  Salir: integer;

implementation

uses main, DecGral, shared, DmBD, UFrmRegistra;

{$R *.DFM}

procedure TFrmLogin.Button1Click(Sender: TObject);
begin
  close;
end;

procedure TFrmLogin.BitBtn1Click(Sender: TObject);
Var
  t1, t2: TTimeStamp;
  sqlUpdate, s: String;
begin

  SS_Query1.close;
  SS_Query1.Parameters[0].Value := Login.Text;
  SS_Query1.Parameters[1].Value := password.Text;

  MainForm.Login := Login.Text;
  SS_Query1.Open;
  if not SS_Query1.EOF then
  begin
    if SS_Query1.fieldbyname('activo').asinteger = 1 then
    begin
      Operador := SS_Query1.fieldbyname('id_operador').asinteger;
      NOMBRE_USUARIO := SS_Query1.fieldbyname('nombre').AsString;
      SetPrivilegioBO(Login.Text, password.Text);
      LOGIN_USUARIO := Login.Text;
      SS_Query1.close;
      SS_Query1.sql.clear;
      SS_Query1.sql.add
        ('select perfil.nivel from perfil,operador where perfil.id_perfil=operador.id_perfil and operador.id_operador = '
        + IntToStr(Operador));
      SS_Query1.Open;
      Nivel_Operador := SS_Query1.fieldbyname('nivel').asinteger;
      SS_Query1.close;
      Salir := 2; // Flag para no botar el BackOffice
      LOGEO := False;
      close;
    end
    else
    begin
      showmessage('Usuario Inactivo!!!');
      LOGEO := True;
      Login.clear;
      password.clear;
      Login.SetFocus;
    end;
  end
  else
  begin
    showmessage('Clave Incorrecta!!!');
    password.clear;
    password.SetFocus;
  end;

end;

procedure TFrmLogin.BitBtn2Click(Sender: TObject);
begin

  Salir := 1;

  Application.terminate;

  Halt(0);

end;

procedure TFrmLogin.FormActivate(Sender: TObject);
begin
  Login.SetFocus;
  Salir := 0;
  ModuloBD.SS_Sistema.Open;
end;

Procedure TFrmLogin.CargaImagenCliente;
begin
  with ModuloBD.SS_Sistema do
  begin
    Open;
    FrmLogin.LogoCliente.picture.assign(ModuloBD.SS_SistemaLogo);
    if (fileexists('logo.bmp')) then
      FrmLogin.LogoCliente.picture.loadfromfile('logo.bmp');

    close;
  end;
end;

procedure TFrmLogin.FormCreate(Sender: TObject);
var
  sinc_on: integer;
begin
  LOGEO := True;

  { Si el sincronizador está ejecutándose, no levanta el sistema }
  ModuloBD.qSS.close;
  ModuloBD.qSS.sql.clear;
  ModuloBD.qSS.sql.add('SELECT sincronizador,nombre FROM conf_sistema');
  ModuloBD.qSS.Open;

  sinc_on := ModuloBD.qSS.fieldbyname('sincronizador').asinteger;
  LOCALETIQUETA := ModuloBD.qSS.fieldbyname('nombre').AsString;
  if (sinc_on = 1) then
  begin
    showmessage
      ('No se puede abrir el BackOffice porque el sincronizador está activo.');
    Halt;
  end;

  CargaImagenCliente;

end;

procedure TFrmLogin.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (CanClose) and (Salir <> 2) then
  begin
    // Application.Title:='METHODO S.A';
    showmessage('Favor, cierre el BackOffice de forma correcta.' + chr(13) +
      '                   ¡¡Muchas Gracias!!');
    CanClose := False;
  end;
end;

end.
