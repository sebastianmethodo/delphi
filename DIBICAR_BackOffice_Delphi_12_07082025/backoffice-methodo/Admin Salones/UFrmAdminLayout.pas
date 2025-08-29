unit UFrmAdminLayout;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBTables, jpeg, ExtCtrls,UFormMConfigSalon,UFrmConfigSalon;

type
  TFrmAdminLayout = class(TForm)
    Panel1: TPanel;
    logomethodo: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    operador: TEdit;
    clave: TEdit;
    BtnSalir: TButton;
    BtnIngresar: TButton;
    Q2: TQuery;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BtnIngresarClick(Sender: TObject);
    Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAdminLayout: TFrmAdminLayout;

implementation

//uses UFormMConfigSalon;

{$R *.dfm}

Function TFrmAdminLayout.PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
{var
arch:textfile;
q:TQuery; }
begin
  Query.SQL.Clear;
  Query.SQL.Add(sql);
  PQuery:=true;
  try
    if tipo='o' then
      Query.Open;
    if tipo='e' then
      Query.ExecSQL;
  except
  end;
end;

procedure TFrmAdminLayout.Button1Click(Sender: TObject);
begin
    Application.CreateForm(TFrmMConfigSalon,FrmMConfigSalon);
    FrmMConfigSalon.ShowModal;
    FrmMConfigSalon.Destroy;
end;

procedure TFrmAdminLayout.Button2Click(Sender: TObject);
begin
      Application.Terminate;
end;

procedure TFrmAdminLayout.BtnIngresarClick(Sender: TObject);
var
s,s2:string;
begin
s:='SELECT a.login,a.clave,a.id_perfil,a.nombre,b.id_perfil,b.id_privilegio'
    +' FROM operador as a,perfil_privilegio as b'
    +' where a.id_perfil=b.id_perfil and b.id_privilegio=195 and'
    +' a.login="'+operador.Text+'" ';

PQuery(Q2,s,'o','');


if (Q2.FieldByName('login').AsString='') then begin
showmessage('Nombre de usuario no encontrado en la base de datos');
operador.Text:='';
clave.Text:='';
end
else begin
    if (Q2.FieldByName('clave').AsString=clave.Text) then begin

          if(Q2.FieldByName('id_privilegio').AsString='') then begin
            showmessage('Su perfil no tiene los permisos para abrir este módulo');
            operador.Text:='';
            clave.Text:='';
          end
          else begin

            s:='select * from mesa';
            PQuery(Q2,s,'o','');

            if (Q2.FieldByName('id_mesa').AsString='') then begin
                Application.CreateForm(TFrmMConfigSalon,FrmMConfigSalon);
                FrmAdminLayout.DestroyWindowHandle;
                FrmMConfigSalon.ShowModal;
            end
            else begin
                showmessage('Existen Ventas actuales por lo cual no se puede modificar ningún salón');
            end;

          end;
    end
    else begin
        showmessage('La clave ingresada no es válida');
        clave.Text:='';
    end
end;
end;

procedure TFrmAdminLayout.BtnSalirClick(Sender: TObject);
begin
Application.Terminate;
end;

procedure TFrmAdminLayout.FormActivate(Sender: TObject);
var
s,s2:string;
begin
    s:='SELECT id_privilegio from privilegio where id_privilegio=195';
    PQuery(Q2,s,'o','');

    if (Q2.FieldByName('id_privilegio').AsString='') then begin
        s:='insert into privilegio (id_privilegio,descripcion,menu,caption)values('
          +'"195",'
          +'"Configuración Salon",'
          +'"2",'
          +'"Configuración Salon")';
        PQuery(Q2,s,'e','');
    end;

end;

end.
