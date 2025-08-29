unit FrmMantenedorMensajes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Bde.DBTables, MAIN,FrmMensajesTablet, DmBD,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TUFrmMantenedorMensajes = class(TForm)
    accion: TGroupBox;
    tabletmensaje: TEdit;
    Label1: TLabel;
    Button1: TcxButton;
    Button2: TcxButton;
    Mensaje_Activo: TRadioButton;
    Mensaje_Inactivo: TRadioButton;
    id_mensaje: TEdit;
    Label2: TLabel;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Mensaje_ActivoClick(Sender: TObject);
    procedure Mensaje_InactivoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tabletmensajeKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmMantenedorMensajes: TUFrmMantenedorMensajes;

implementation

{$R *.dfm}

procedure TUFrmMantenedorMensajes.Button1Click(Sender: TObject);
var
s,id_operador:String;
estado:Integer;
begin

 Application.Title:='Aviso';
 ModuloBD.qSS_QMensaje.sql.Clear;
 ModuloBD.qSS_QMensaje.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
 ModuloBD.qSS_QMensaje.open;
  id_operador:=ModuloBD.qSS_QMensaje.fieldbyname('id_operador').asstring;

if tabletmensaje.Text='' then
 begin

  ShowMessage('El mensaje no es válido');
  exit;
 end;


if Mensaje_Activo.Checked=True then
   estado:=1
  Else
   estado:=0;


if accion.Caption='NUEVO' then
begin
 s:='Insert into mensajes (mensaje,estado,idCreador) values'
 +' ('''+tabletmensaje.Text+''','+IntToStr(estado)+','+id_operador+')';
 ModuloBD.qSS_QMensaje.Close;
 ModuloBD.qSS_QMensaje.SQL.Clear;
 ModuloBD.qSS_QMensaje.SQL.Add(s);
try
  ModuloBD.qSS_QMensaje.ExecSQL;
  ShowMessage('Se agrego registro exitosamente');
except
  ShowMessage('Existe un problema con la inserción');
  exit;
end;

end
else
begin
 s:='update mensajes set mensaje='''+tabletmensaje.Text+''',estado='+IntToStr(estado)
    +',idCreador='+id_operador+' where id='+id_mensaje.Text;
 ModuloBD.qSS_QMensaje.Close;
 ModuloBD.qSS_QMensaje.SQL.Clear;
 ModuloBD.qSS_QMensaje.SQL.Add(s);
try
  ModuloBD.qSS_QMensaje.ExecSQL;
  ShowMessage('Se modificó registro exitosamente');
except
  ShowMessage('Existe un problema con la edición');
  exit;
end;

end;
Close;
UFrmMensajesTablet.qSS_QMenTablet.Close;
UFrmMensajesTablet.qSS_QMenTablet.Open;

end;

procedure TUFrmMantenedorMensajes.Button2Click(Sender: TObject);
begin
close;
end;

procedure TUFrmMantenedorMensajes.FormCreate(Sender: TObject);
begin
Mensaje_Activo.Checked:=True;
end;

procedure TUFrmMantenedorMensajes.Mensaje_ActivoClick(Sender: TObject);
begin
if Mensaje_Activo.Checked=True then
 Mensaje_Inactivo.Checked:=False;
end;

procedure TUFrmMantenedorMensajes.Mensaje_InactivoClick(Sender: TObject);
begin
if Mensaje_Inactivo.Checked=True then
   Mensaje_activo.Checked:=False;
end;

procedure TUFrmMantenedorMensajes.tabletmensajeKeyPress(Sender: TObject;
  var Key: Char);
begin
 If not (key in (['a'..'z','A'..'Z','ñ','Ñ','1'..'9','0',',','.',#32,'á','í','é','ó','ú','Á','É','Í','Ó','Ú',#8])) then
   key:=chr(0);
end;

end.

