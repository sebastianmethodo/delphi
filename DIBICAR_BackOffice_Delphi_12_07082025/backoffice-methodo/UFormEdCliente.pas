unit UFormEdCliente;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Menus, Mask;

type
  TFormEdCliente = class(TForm)
    QCliente: TQuery;
    QClienteID_Cliente: TIntegerField;
    QClienteRut: TStringField;
    QClienteApellidos: TStringField;
    QClienteActividad: TStringField;
    QClienteDireccion: TStringField;
    QClienteComuna: TStringField;
    QClienteCiudad: TStringField;
    QClienteTelefono_Casa: TStringField;
    QClienteTelefono_Of: TStringField;
    QClienteObservaciones: TStringField;
    QClienteFecha_Ingreso: TStringField;
    QClienteFecha_Modificacion: TDateField;
    GBoxDaPers: TGroupBox;
    LaNom: TLabel;
    LaRut: TLabel;
    LaDir: TLabel;
    LaComuna: TLabel;
    LaCiu: TLabel;
    LaTelCa: TLabel;
    LaTelOf: TLabel;
    LDesc: TLabel;
    LaDv: TLabel;
    Fecha: TLabel;
    EdDv: TEdit;
    EdNom: TEdit;
    EdDir: TEdit;
    EdCom: TEdit;
    EdCiu: TEdit;
    EdTelCa: TMaskEdit;
    EdTelOf: TMaskEdit;
    EFecha: TMaskEdit;
    MeCliObs: TMemo;
    MainMenu1: TMainMenu;
    Menu2: TMenuItem;
    Guardar1: TMenuItem;
    Borrar2: TMenuItem;
    MEdRut: TEdit;
    BGuardar: TButton;
    BBorrar: TButton;
    GProv: TGroupBox;
    Nombre: TLabel;
    Telefono1: TLabel;
    Telefono2: TLabel;
    RutCon: TLabel;
    DvCon: TLabel;
    Label2: TLabel;
    ENomC: TEdit;
    Fono1: TMaskEdit;
    Fono2: TMaskEdit;
    EDvC: TMaskEdit;
    MRutC: TEdit;
    Qcon: TQuery;
    Qconid_cliente: TIntegerField;
    QconRut: TStringField;
    QconApellidos: TStringField;
    QconActividad: TStringField;
    QconDireccion: TStringField;
    QconComuna: TStringField;
    QconCiudad: TStringField;
    QconTelefono_Casa: TStringField;
    QconTelefono_Of: TStringField;
    QconObservaciones: TStringField;
    QconFecha_Ingreso: TStringField;
    QconFecha_Modificacion: TDateField;
    N1: TMenuItem;
    QClienteNombre: TStringField;
    QconNombre: TStringField;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BBorrarClick(Sender: TObject);
    procedure Salir2Click(Sender: TObject);
    procedure MEdRutExit(Sender: TObject);
    procedure EDvCExit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormEdCliente: TFormEdCliente;

implementation

uses UFormMClientes;

{$R *.DFM}

procedure TFormEdCliente.Button1Click(sender: TObject);

Var
coma:string;
Dest:array[0..11] of Char;
i,code,j,r:integer;
begin

     if MessageDlg('¿Seguro Desea Guardar?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     begin
     coma:=char(39);
          Val(medrut.Text, I, Code);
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
          if dest[r] <> EdDv.Text then
          begin
               Showmessage('Rut cliente invalido');
               exit
          end;
          qcliente.sql.Clear;
          qcliente.sql.Add('select * from clientes where rut ='
          + coma + medrut.text + edDv.Text + coma);
          qcliente.open;
          if qcliente.RecordCount > 0 then
          begin
               Showmessage('Cliente ya existe');
               exit;
          end;
          if  EdNom.text < ' ' Then
          Begin
                MessageDlg('Faltan nombres', mtInformation,[mbOk], 0);
                Exit;
           end;
           Val(mrutc.Text, I, Code);
           if code = 0 then
           begin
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
                Showmessage('Rut contacto invalido');
                exit
           end;
           end;
           QCliente.sql.clear;
           QCliente.sql.add('insert into clientes (rut, Nombre,'
           + 'Direccion,Comuna,Ciudad,Telefono_Casa,Telefono_Of,'
           + 'Observaciones, Fecha_ingreso)'
           +'values('
           + coma + MEdRut.text + EdDv.Text + coma + ','
           + coma + EdNom.Text + coma + ','
           + coma + EdDir.Text + coma + ','
           + coma + EdCom.Text + coma + ','
           + coma + EdCiu.Text + coma + ','
           + coma + EdTelCa.Text + coma + ','
           + coma + EdTelOF.Text + coma + ','
           + coma + MeCliObs.Text + coma + ','
           + coma + Efecha.Text + coma +')');
           Qcliente.execsql;
           QCliente.sql.clear;
           QCliente.sql.add('select * from clientes where rut='
           + coma + medrut.Text + EdDv.Text + coma );
           qcliente.open;
           qcon.close;
           qcon.Params[0].asinteger:=qclienteid_cliente.AsInteger;
           qcon.open;
           qcliente.sql.clear;
           QCliente.sql.add('insert into contactocli(id_cliente,rut,'
           + 'nombre,fono1,fono2)'
           + ' values(' + qconid_cliente.AsString + ','
           + coma + Mrutc.Text + edvc.Text + coma + ','
           + coma + ENomc.Text + coma + ','
           + coma + fono1.Text + coma + ','
           + coma + fono2.Text + coma + ')');
           qcliente.ExecSQL;
           MEdRut.Clear;
           EdDv.Clear;
           EdNom.Clear;
           EdDir.Clear;
           EdCom.Clear;
           EdCiu.Clear;
           EdTelCa.Clear;
           EdTelOf.Clear;
           edvc.Clear;
           MeCliObs.Clear;
           Mrutc.Clear;
           enomc.Clear;
           fono1.Clear;
           fono2.clear;
           FormMclientes.QCli.close;
           FormMclientes.QCli.open;
           modalresult:=1;
           Qcon.close;
           QCliente.close;
     end;

end;

procedure TFormEdCliente.FormActivate(Sender: TObject);
begin
     EFecha.Text:=DateToStr(Date);
     EFecha.Enabled:=False;
     MEdRut.SetFocus;
end;

procedure TFormEdCliente.BBorrarClick(Sender: TObject);
begin

       MEdRut.Clear;
       EdDv.Clear;
       EdNom.Clear;
       EdDir.Clear;
       EdCom.Clear;
       EdCiu.Clear;
       EdTelCa.Clear;
       EdTelOf.Clear;
       MeCliObs.Clear;
       Mrutc.Clear;
       EDvC.Clear;
       ENomc.Clear;
       Fono1.Clear;
       Fono2.Clear;
       modalresult:=1;
       QCliente.close;
       Qcon.close;
end;

procedure TFormEdCliente.Salir2Click(Sender: TObject);
begin
     Modalresult:=1;
end;



procedure TFormEdCliente.MEdRutExit(Sender: TObject);
Var
coma:string;
Dest:array[0..11] of Char;
i,code,j,r:integer;
begin
          Val(medrut.Text, I, Code);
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
          if dest[r] <> EdDv.Text then
          begin
               Showmessage('Rut cliente invalido');
          end;
end;

procedure TFormEdCliente.EDvCExit(Sender: TObject);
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


procedure TFormEdCliente.Button2Click(Sender: TObject);
begin
Application.HelpJump('clientes');
end;

end.
