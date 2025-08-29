unit uClaveEditarDocumento;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, shared, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmClaveEditarDocumento = class(TForm)
    GroupBox1: TGroupBox;
    btnAceptar: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    txtOperador: TEdit;
    txtClave: TEdit;
    btnSalir: TcxButton;
    procedure btnSalirClick(Sender: TObject);
    procedure btnAceptarClick(Sender: TObject);
    procedure txtClaveKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmClaveEditarDocumento: TfrmClaveEditarDocumento;

implementation

uses Main, DmBD;

{$R *.DFM}

//*******************************************************************************//
procedure TfrmClaveEditarDocumento.btnSalirClick(Sender: TObject);
begin
  PUEDE_EDITAR:=False;
  Close;
end;
//*******************************************************************************//
procedure TfrmClaveEditarDocumento.btnAceptarClick(Sender: TObject);
var
  sql:string;
  operador:string;
  id_perfil:string;
begin
  operador:=txtOperador.Text;

  sql:='select id_perfil from operador where login='''+Trim(operador)+''' and clave='''+txtClave.Text+'''';
  PQueryADO(ModuloBD.qSS_Q1,sql,'o','Consulta id_perfil');
  id_perfil:=ModuloBD.qSS_Q1.FieldByName('id_perfil').AsString;

  sql:='select * from perfil_privilegio where id_perfil='''+Trim(id_perfil)+''' and id_privilegio=140';
  PQueryADO(ModuloBD.qSS_Q1,sql,'o','Consulta privilegio 140 - edicion documentos');

  //SI ES EL USUARIO ACTUAL Y TIENE PRIVILEGIO
  if Not ModuloBD.qSS_Q1.Eof then
    PUEDE_EDITAR:=True
  else
  begin
     Application.MessageBox('¡Clave incorrecta o el operador no tiene privilegio para editar documento!','Error',
       +MB_OK+MB_ICONEXCLAMATION);
     PUEDE_EDITAR:=false;
  end;
  Close;
end;

//*******************************************************************************//
procedure TfrmClaveEditarDocumento.txtClaveKeyPress(Sender: TObject;
  var Key: Char);
begin
  if ord(key)=13 then
    btnAceptarClick(Sender);
end;
//*******************************************************************************//
end.
