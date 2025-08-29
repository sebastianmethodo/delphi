unit UFrmAcClientes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Mask, StdCtrls, Db, DBTables;

type
  TFormAcClientes = class(TForm)
    GBoxDaPers: TGroupBox;
    Label2: TLabel;
    LaRut: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Opcion1: TLabel;
    Label9: TLabel;
    LDesc: TLabel;
    Label11: TLabel;
    EdDv: TEdit;
    EdNom: TEdit;
    EdDire: TEdit;
    EdCom: TEdit;
    EdCiu: TEdit;
    MeObs: TMemo;
    MRut: TMaskEdit;
    MCasa: TMaskEdit;
    MOf: TMaskEdit;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Actualizar1: TMenuItem;
    Salir1: TMenuItem;
    QAct: TQuery;
    FIngreso: TEdit;
    Ingreso: TLabel;
    Modificacion: TLabel;
    FMod: TEdit;
    BActualizar: TButton;
    GProv: TGroupBox;
    Nombre: TLabel;
    Telefono1: TLabel;
    Telefono2: TLabel;
    RutCon: TLabel;
    DvCon: TLabel;
    Label1: TLabel;
    ENomC: TEdit;
    Fono1: TMaskEdit;
    Fono2: TMaskEdit;
    EDvC: TMaskEdit;
    MRutC: TEdit;
    BBorrar: TButton;
    QActID_Cliente: TIntegerField;
    QActRut: TStringField;
    QActApellidos: TStringField;
    QActActividad: TStringField;
    QActDireccion: TStringField;
    QActComuna: TStringField;
    QActCiudad: TStringField;
    QActTelefono_Casa: TStringField;
    QActTelefono_Of: TStringField;
    QActObservaciones: TStringField;
    QActFecha_Ingreso: TStringField;
    QActFecha_Modificacion: TDateField;
    QCon: TQuery;
    QConId_contacto: TIntegerField;
    QConId_cliente: TIntegerField;
    QConRut: TStringField;
    QConFono1: TStringField;
    QConFono2: TStringField;
    N1: TMenuItem;
    QActNombre: TStringField;
    QConNombre: TStringField;
    Qlee: TQuery;
    Button1: TButton;
    procedure Salir1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Actualizar1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BBorrarClick(Sender: TObject);
    procedure EDvCExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

end;

var
  FormAcClientes: TFormAcClientes;

implementation
  uses UFrmMArticulos,UFormMClientes;
{$R *.DFM}





procedure TFormAcClientes.Salir1Click(Sender: TObject);
begin

modalresult:=1;
end;

procedure TFormAcClientes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

modalresult:=1;
end;

procedure TFormAcClientes.Actualizar1Click(Sender: TObject);
var
busca,Coma:string;
i,code:integer;
begin
     Busca:= MRut.text + EdDv.Text;
     Coma:=char(39);

      QAct.SQL.Clear;
      QAct.SQL.Add('Update Clientes set '
      + 'Nombre =' + coma + Ednom.Text + coma + ','
      + 'Direccion =' + coma + EdDire.Text +coma + ','
      + 'Comuna=' + coma + EdCom.Text +coma + ','
      + 'Ciudad=' + coma + EdCiu.Text +coma + ','
      + 'Telefono_Casa =' + coma +Mcasa.Text +coma + ','
      + 'Telefono_Of=' + coma +MOf.Text +coma + ','
      + 'Observaciones=' + coma +MeObs.Text +coma + ','
      + 'Fecha_Ingreso=' + coma + Fingreso.Text +coma
      + 'Where Rut=' + Coma + formmclientes.QCliRut.AsString + Coma );
      Qact.ExecSQL;
      val(mrutc.Text,i,code);
      Qlee.sql.Clear;
      Qlee.sql.Add('Select * from contactocli where id_cliente =' + formmclientes.QCliid_cliente.AsString);
      Qlee.open;
      if Qlee.RecordCount = 0 then
      begin
           qact.sql.Clear;
           qact.sql.Add('insert into  contactocli(id_cliente,rut,Nombre,fono1,fono2)  '
           + ' values('
           + formmclientes.QCliid_cliente.AsString + ','
           + coma + mrutc.Text + edvc.Text + coma + ','
           + coma + enomc.Text + coma + ','
           + coma + fono1.Text + coma + ','
           +  coma + fono2.Text + coma + ')');
           qact.ExecSQL;
      end
      else
      begin
      qact.sql.Clear;
      qact.sql.Add('Update contactocli set '
      + 'rut='      + coma + mrutc.Text + edvc.Text + coma + ','
      + 'Nombre = ' + coma + enomc.Text + coma + ','
      + 'fono1= '   + coma + fono1.Text + coma + ','
      + 'fono2= '   + coma + fono2.Text + coma
      + ' where id_cliente = ' + formmclientes.QCliid_cliente.AsString);
      qact.ExecSQL;
      FormMclientes.QCli.close;
      FormMclientes.QCli.open;
      end;
      modalresult:=1;
      QAct.close;
      QCon.close;
      Qlee.close;

end;

procedure TFormAcClientes.FormActivate(Sender: TObject);
var
  Dest,dest1,dest2:array[0..9] of Char;
  coma,rut:string;
begin
  coma:=char(39);
  EdNom.Clear;
  rut:=formmclientes.QClirut.AsString;
  StrLCopy(Dest, Pchar(rut) , 9);
  StrLCopy(Dest2, Pchar(formmclientes.QClirut.AsString) , length(formmclientes.QClirut.AsString)-1);
  MRut.Text:=dest2;
  EdDv.Text:=dest[Length(formmclientes.QClirut.AsString)-1];
  MRut.Enabled:=false;
  EdDv.Enabled:=false;
  EdNom.Text:=formmclientes.QClirazonsocial.AsString;
  EdDire.Text:=formmclientes.QCliDireccion.AsString;
  EdCom.Text:=formmclientes.QCliComuna.AsString;
  Edciu.Text:=formmclientes.QCliCiudad.AsString;
  MCasa.Text:=formmclientes.QCliTelefono_casa.AsString;
  MOf.Text:=formmclientes.QClitelefono_Of.AsString;
  MeObs.Text:=formmclientes.QCliObservaciones.AsString;
  fIngreso.Text:=formmclientes.QCliFecha_ingreso.AsString;
  Fingreso.Enabled:=false;
  Fmod.Text:=formmclientes.QCliFecha_modificacion.AsString;
  Fmod.Enabled:=false;
  qact.sql.Clear;
  qact.sql.Add('Select * from clientes where rut='
  + coma + formmclientes.QClirut.AsString + coma);
  qact.open;
  qcon.sql.Clear;
  qcon.sql.Add('Select * from contactocli where id_cliente = '
  + qactid_cliente.AsString);
  qcon.open;
  StrLCopy(Dest1, Pchar(qconrut.AsString) , length(qconrut.AsString)-1);
  mrutc.Text:=dest1;
  StrLCopy(Dest, Pchar(qconrut.AsString) , 9);
  edvc.Text:=dest[Length(qconrut.AsString)-1];
  enomc.Text:=qconnombre.AsString;
  fono1.Text:=qconfono1.AsString;
  fono2.Text:=qconfono2.AsString;
end;

procedure TFormAcClientes.BBorrarClick(Sender: TObject);
begin
modalresult:=1;
end;

procedure TFormAcClientes.EDvCExit(Sender: TObject);
Var
coma:string;
Dest:array[0..11] of Char;
i,code,j,r:integer;
begin
          Val(mrutc.Text, I, Code);
          if code <> 0 then
          begin
               showmessage('Escriba  rut cliente sin espacios ');
               exit;
          end;
          dest[1]:='1';
          dest[2]:='2';
          dest[3]:='3';
          dest[4]:='4';
          dest[5]:='5';
          dest[6]:='6';
          dest[7]:='7';
          dest[8]:='8';
          dest[9]:='9';
          dest[10]:='k';
          dest[11]:='0';
          j:= (i div 1) mod 10 * 2;
          j:= j + (i div 10) mod 10 * 3;
          j:= j + (i div 100) mod 10 * 4;
          j:= j + (i div 1000) mod 10 * 5;
          j:= j + (i div 10000) mod 10 * 6;
          j:= j + (i div 100000) mod 10 * 7;
          j:= j + (i div 1000000) mod 10 * 2;
          j:= j + (i div 10000000) mod 10 * 3;
          r:= 11 - (j mod 11);
          if dest[r] <> EDvc.Text then
          begin
               Showmessage('Rut cliente invalido');
          end;
end;


procedure TFormAcClientes.Button1Click(Sender: TObject);
begin
Application.HelpJump('clientes');
end;

end.
