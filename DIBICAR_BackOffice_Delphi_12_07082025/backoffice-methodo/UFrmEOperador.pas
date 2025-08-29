unit UFrmEOperador;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db,  DecGral, shared, Buttons, ComCtrls,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmEOperador = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Salir: TcxButton;
    Grabar: TcxButton;
    txt_codigo: TEdit;
    txt_nombre: TEdit;
    cbx_Perfil: TDBLookupComboBox;
    txt_Comision: TEdit;
    cbx_CentroIngreso: TDBLookupComboBox;
    cbx_Salon: TDBLookupComboBox;
    txt_Login: TEdit;
    txt_Pass: TEdit;
    chk_activo: TCheckBox;
    chk_Repartos: TCheckBox;
    email: TEdit;
    DS_Perfiles: TDataSource;
    DS_CentroIngreso: TDataSource;
    DS_Salon: TDataSource;
    Label12: TLabel;
    MRut: TEdit;
    Label11: TLabel;
    Edit1: TEdit;
    Edv: TEdit;
    qSS_qPerfiles: TADOQuery;
    qSS_qCentrosIngreso: TADOQuery;
    qSS_qSalones: TADOQuery;
    procedure SalirClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure DataSource3DataChange(Sender: TObject; Field: TField);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    function Text2BD(S:String):String;
    procedure txt_nombreExit(Sender: TObject);
    procedure txt_LoginExit(Sender: TObject);
    procedure MRutKeyPress(Sender: TObject; var Key: Char);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit1Exit(Sender: TObject);
    procedure MRutExit(Sender: TObject);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    ClaveOrg:String;
  end;

var
  FrmEOperador: TFrmEOperador;

implementation
uses UFrmMOperador, DmBD,Main;
var
Error_func:boolean;

{$R *.DFM}

function Devuelve (rut:string): string;
var
    largo_rut, cantidad_ceros: integer;
    rut_c_ceros, rut_x: string;
begin
   largo_rut:=Length(trim(rut));
   rut_x:=rut;
   cantidad_ceros:=9-largo_rut;
   Case cantidad_ceros of
      9 :
          rut_x:='000000000';
      8 :
         begin
           rut_c_ceros:=Trim(rut_x);
           rut_x:='00000000' + rut_c_ceros;
         end;
      7 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='0000000' + rut_c_ceros;
         end;
      6 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='000000' + rut_c_ceros;
         end;
      5 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='00000' + rut_c_ceros;
         end;
      4 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='0000' + rut_c_ceros;
         end;
      3 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='000' + rut_c_ceros;
         end;
      2 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='00' + rut_c_ceros;
         end;
      1 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='0' + rut_c_ceros;
         end;
   end;
   Devuelve:=Trim(rut_x);
end;

function Calcula_digito(rut:string):string;
var
    suma,c,resto,digito,i: integer;
    caracter,valor_digito:string;

begin
    suma:=0;
    c:=4;
    for i:=1 to 9 do
      begin
        caracter:=copy(trim(rut),i,1);
        suma:=(strtoint(caracter) * c) + suma;
        if c=2 then
           c:=8;
        c:=c - 1;
      end;
    resto:=suma mod 11;
    digito:=11 - resto;
    if digito = 10 then
       Calcula_digito:='K'
    else
       if digito = 11 then
          Calcula_digito:='0'
       else
          Calcula_digito:=inttostr(digito);

end;


Function ValidaMail(email: String): Boolean;
   var
     s: string;
     ETpos: Integer;
     i:Integer;
     n:Integer;
   begin
Error_func:=False;
n:=0;
For i:=1 to Length(EMail) do
 begin
  if EMail[i]= '@' then
    n:=n+1;
  end;
if EMail<>'email@example.com' then
Begin
       ETpos := pos('@', EMail);
     if (ETpos > 3) and (n=1) then
     begin
       s := copy(EMail, ETpos + 1, Length(EMail));
       if (pos('.', s) > 1) and (pos('.', s) < length(s)) then
         Result := true
       else
         Result := false;
     end
     else
       Result := false;
End;
Application.Title:='Aviso';
if EMail='' then
begin
 if MessageDlg('La casilla Ingresada no es válida'+#13+'No se enviarán las Notas de pedido por mail'+#13+#13+'¿DESEA CORREGIRLA?',mtCustom, [mbYes, mbNo], 0) = mrNo then
    begin
          Error_func:=False;
    end
   Else
    begin
       if (Result=False) then
          begin
             Error_func:=True;
          end;
    end;
 End
ELse
 begin
    if (Result=False) then
          begin
           ShowMessage('Email NO ES VALIDO');
           Error_func:=True;
          end;
 end;
end;

procedure TFrmEOperador.SalirClick(Sender: TObject);
begin
  FrmMOperador.qSS_operador.Cancel;
  close;
end;

Function ValidaDatos_Operador(): boolean;
var s:string;
Begin
  ValidaDatos_Operador:=true;

  If trim(frmEOperador.txt_codigo.text) = '' then begin
    ValidaDatos_Operador := false;
    showmessage('No hay un Código para el nuevo Operador.');
    exit;
  end;

  If trim(frmEOperador.txt_nombre.text) = '' then begin
    ValidaDatos_Operador := false;
    showmessage('Debe ingresar el nombre del Operador.');
    frmEOperador.txt_Nombre.SetFocus;
    exit;
  end;

  If trim(frmEOperador.cbx_perfil.Text) = '' then begin
    ValidaDatos_Operador := false;
    showmessage('Debe Seleccionar algun Perfil.');
    frmEOperador.cbx_Perfil.SetFocus;
    exit;
  end;

  If trim(frmEOperador.txt_comision.Text) = '' then begin
    ValidaDatos_Operador := false;
    showmessage('Debe indicar la Comisión.');
    frmEOperador.txt_Comision.SetFocus;
    exit;
  end;

  If trim(frmEOperador.cbx_CentroIngreso.Text) = '' then begin
    ValidaDatos_Operador := false;
    showmessage('Debe Seleccionar un Centro de Ingreso.');
    frmEOperador.cbx_CentroIngreso.SetFocus;
    exit;
  end;

  If trim(frmEOperador.cbx_Salon.Text) = '' then begin
    ValidaDatos_Operador := false;
    showmessage('Debe Seleccionar algun Salón.');
    frmEOperador.cbx_Salon.SetFocus;
    exit;
  end;

  If trim(frmEOperador.txt_login.Text) = '' then begin
    ValidaDatos_Operador := false;
    showmessage('Debe Ingresar un LOGIN.');
    frmEOperador.txt_login.SetFocus;
    exit;
  end;

  If trim(frmEOperador.txt_pass.Text) = '' then begin
    ValidaDatos_Operador := false;
    showmessage('Debe Ingresar una Password.');
    frmEOperador.txt_pass.SetFocus;
    exit;
  end;              

  s:='Select count(*) from operador where trim(clave)='''+trim(frmEOperador.txt_Pass.Text)+''''
     +' and id_operador not in('+frmEOperador.txt_codigo.text+')';
  PQueryADO(ModuloBD.qSS_qAdd,s,'o','funcion valida datos.');
  If ModuloBD.qSS_qAdd.fields[0].asstring <> '0' then begin
    ValidaDatos_Operador := false;
    showmessage('La password ya existe, seleccione otra distinta.');
    frmEOperador.txt_pass.SetFocus;
    exit;
  end;

  s:='Select count(*) from operador where Upper(login)='''+UpperCase(trim(frmEOperador.txt_Login.Text))+''''
     +' and id_operador not in('+frmEOperador.txt_codigo.text+')';
  PQueryADO(ModuloBD.qSS_qAdd,s,'o','funcion valida datos.');
  If ModuloBD.qss_qAdd.fields[0].asstring <> '0' then begin
    ValidaDatos_Operador := false;
    showmessage('Login ya existe, seleccione otra distinta.');
    frmEOperador.txt_Login.SetFocus;
    exit;
  end;
  ModuloBD.qSS_qAdd.Close;

end;

procedure TFrmEOperador.GrabarClick(Sender: TObject);
var s,s1,result,id_operador:string;
 Buffer: array[0..MAX_COMPUTERNAME_LENGTH] of Char;
  Size: Cardinal;
begin
/// VALIDO CONEXION A LA WEB
 s1:='select conex_cloud from conf_sistema';
   ModuloBD.qSS_QNP.Close;
   ModuloBD.qSS_QNP.SQL.Clear;
   ModuloBD.qSS_QNP.SQL.Add(s1);
   ModuloBD.qSS_QNP.Open;

 if ModuloBD.qSS_QNP.FieldByName('conex_cloud').AsInteger=1 then
  begin
    Application.Title:='Aviso';
    ShowMessage('Conexión cloud reestablecida'+chr(13)+'Debe crear los OPERADORES en la Web.');
    Exit;
  end;

if MRut.Text='' then
begin
  ShowMessage('El rut de ser ingresado');
  MRut.SetFocus;
  Exit;
end;


s1:='select id_perfil,id_privilegio from perfil_privilegio where id_privilegio=241 '
+'and id_perfil='+IntToStr(cbx_perfil.KeyValue)+''
+' or id_privilegio=242 and id_perfil='+IntToStr(cbx_perfil.KeyValue);
ModuloBD.qSS_QNP.Close;
ModuloBD.qSS_QNP.SQL.Clear;
ModuloBD.qSS_QNP.SQL.Add(s1);
ModuloBD.qSS_QNP.Open;

if not ModuloBD.qSS_QNP.Eof then
begin
  s :='select servidor,puerto,usuario,password,seguridad from conf_correo';
    ModuloBD.qSS_QNP.close;
    ModuloBD.qSS_QNP.sql.Clear;
    ModuloBD.qSS_QNP.sql.Add(s);
    ModuloBD.qSS_QNP.open;
 if ModuloBD.qSS_QNP.FieldByName('servidor').AsString<>'' then
   Begin
  ValidaMail(email.Text);
  if Error_func=True then
  begin
    Exit;
  end;

  end
else
  begin
     Application.Title:='Advetencia';
     Showmessage('No se enviaran las Notas de pedido por mail');
  end;
  end;

If ValidaDatos_Operador then begin
    s := 'Update operador SET ';
    s := s + 'Nombre='''+trim(txt_nombre.text)+''',';
    s := s + 'Email='''+trim(email.text)+''',';
    s := s + 'Id_Perfil='+IntToStr(cbx_perfil.KeyValue)+',';
    s := s + 'Clave='''+trim(txt_pass.text)+''',';
    s := s + 'Id_Centroingreso='+IntToStr(cbx_centroingreso.KeyValue)+',';
    s := s + 'Login='''+trim(txt_login.text)+''',';
    s := s + 'Id_Salon='+IntToStr(cbx_salon.KeyValue)+',';
    s := s + 'Subida_cloud=0,';
    s := s + 'rut='''+MRut.Text+Edv.Text+''',';
    s := s + 'Comision='''+trim(txt_comision.text)+''',';

    If chk_activo.checked then
      s := s + 'Activo=1, '
    else
      s := s + 'Activo=0, ';

    If chk_Repartos.checked then
      s := s + 'repartidor=1 '
    else
      s := s + 'repartidor=0 ';

    s := s + 'WHERE id_operador='+txt_codigo.text;

    PQueryADO(ModuloBD.qSS_qAdd,s,'e','Ingresando usuario. insert.');
    ModuloBD.qSS_qAdd.close;

  FillChar(Buffer,Sizeof(Buffer),0);
  Size:= Sizeof(Buffer);
  if GetComputerName(Buffer,Size) then
    Result:= String(PChar(@Buffer))
  else
    Result:= '';

    s:='select * from operador where login =' + #39 + mainform.login + #39;
     PQueryADO(ModuloBD.qSS,s,'o','Ingresando transferencia');
    id_operador:=ModuloBD.qSS.fieldbyname('id_operador').asstring;



   s:='insert into operador_transaccion (id_operador,numero_ip,login,id_tipo_registro,fecha,observacion,hora,turno) values '
      + '('+id_operador+','
      +''''+result+''','
      + '''' + mainform.login + ''','
      + '61'+','
      + ''''+ FechaBD(date)+ ''','
      + ''''+ModuloBD.qSS.fieldbyname('nombre').asstring+' Edita operador '+trim(txt_nombre.text)+'  '','
      + ''''+ TimeToStr(time)+ ''','
      +'1'+')';
      PQueryADO(ModuloBD.qSS,s,'e','Edicion de operadores');

    FrmMOperador.qSS_operador.close;
    FrmMOperador.qSS_operador.open;


    close;
end;

end;

procedure TFrmEOperador.MRutExit(Sender: TObject);
var
   rut_tmp:string;
begin
 rut_tmp:=Devuelve(Trim(MRut.Text));
    Edv.Text:=Calcula_digito(rut_tmp);
end;

procedure TFrmEOperador.MRutKeyPress(Sender: TObject; var Key: Char);
begin
If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TFrmEOperador.DataSource3DataChange(Sender: TObject;
  Field: TField);
begin
 UFrmMOperador.FrmMOperador.DBGrid1.Refresh;
end;

procedure TFrmEOperador.Edit1Exit(Sender: TObject);
begin
  if Edit1.Text='k' then
   Edit1.Text:=UpperCase(Edit1.Text);

if Edit1.Text<>Edv.Text then
 begin
   ShowMessage('Rut no valido');
   MRut.SetFocus;
   exit;
 end;


end;

procedure TFrmEOperador.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
If not (key in ['0'..'9',chr(8),'K','k']) then key:=chr(0);
end;

procedure TFrmEOperador.FormCreate(Sender: TObject);
var
  s,id_operador,rut:string;
  largo_rut:Integer;
begin

  s:='select * from operador where login='''+mainform.login+''' ';
     PQueryADO(ModuloBD.qSS,s,'o','Ingresando transferencia');
    id_operador:=ModuloBD.qSS.fieldbyname('id_operador').asstring;



if (frmMOperador.DBGrid1.Fields[0].asstring<>id_operador) and (CREA_OPERADOR_NIVEL=False) then
begin
    s:='select id_perfil, nombre from perfil where nivel > '+IntToStr(Nivel_Operador);
    qSS_qPerfiles.Close;
    qSS_qPerfiles.SQL.Clear;
    qSS_qPerfiles.SQL.Add(s);
    qSS_qPerfiles.Open;
    qSS_qCentrosIngreso.open;
    qSS_qSalones.open;
end;

if (frmMOperador.DBGrid1.Fields[0].asstring<>id_operador) and (CREA_OPERADOR_NIVEL=True) then
begin
    s:='select id_perfil, nombre from perfil where nivel >= '+IntToStr(Nivel_Operador);
    qSS_qPerfiles.Close;
    qSS_qPerfiles.SQL.Clear;
    qSS_qPerfiles.SQL.Add(s);
    qSS_qPerfiles.Open;
    qSS_qCentrosIngreso.open;
    qSS_qSalones.open;
end;


if (frmMOperador.DBGrid1.Fields[0].asstring=id_operador) and (CREA_OPERADOR_NIVEL=True)
     or (frmMOperador.DBGrid1.Fields[0].asstring=id_operador) and (CREA_OPERADOR_NIVEL=False) then
begin
    s:='select id_perfil, nombre from perfil where nivel >= '+IntToStr(Nivel_Operador);
    qSS_qPerfiles.Close;
    qSS_qPerfiles.SQL.Clear;
    qSS_qPerfiles.SQL.Add(s);
    qSS_qPerfiles.Open;
    qSS_qCentrosIngreso.open;
    qSS_qSalones.open;
end;


  txt_codigo.text:=trim(frmMOperador.DBGrid1.Fields[0].asstring);

  s:='select * from operador where id_operador='+txt_codigo.text;
  PQueryADO(ModuloBD.qSS_qAdd,s,'o','Editar Operador.');

  rut:=ModuloBD.qSS_qAdd.fieldbyname('rut').asstring;
  largo_rut:=Length(rut);
  largo_rut:=largo_rut-1;
  MRut.Text:=Copy(rut,1,largo_rut);
  Edit1.Text:=Copy(rut,largo_rut+1,1);

  txt_nombre.text:=ModuloBD.qSS_qAdd.fieldbyname('Nombre').asstring;
  cbx_Perfil.keyvalue:=ModuloBD.qSS_qAdd.fieldbyname('Id_perfil').asInteger;
  txt_comision.text:=ModuloBD.qSS_qAdd.fieldbyname('Comision').asstring;
  cbx_CentroIngreso.keyvalue:=ModuloBD.qSS_qAdd.fieldbyname('Id_CentroIngreso').asInteger;
  cbx_Salon.keyvalue:=ModuloBD.qSS_qAdd.fieldbyname('Id_Salon').asInteger;
  txt_login.text:=ModuloBD.qSS_qAdd.fieldbyname('login').asstring;
  txt_pass.text:=ModuloBD.qSS_qAdd.fieldbyname('Clave').asstring;
  email.text:=ModuloBD.qSS_qAdd.fieldbyname('email').asstring;

  If ModuloBD.qSS_qAdd.fieldbyname('activo').asinteger = 1 then
    chk_activo.checked := true
  else
    chk_activo.checked := false;

  If ModuloBD.qSS_qAdd.fieldbyname('repartidor').asinteger = 1 then
    chk_repartos.checked := true
  else
    chk_repartos.checked := false;



end;

procedure TFrmEOperador.FormShow(Sender: TObject);
begin
  if not qSS_qPerfiles.Active then
    qSS_qPerfiles.Active := true;

  if not qSS_qCentrosIngreso.Active then
    qSS_qCentrosIngreso.Active := true;

  if not qSS_qSalones.Active then
    qSS_qSalones.Active := true;
end;

procedure TFrmEOperador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  qSS_qPerfiles.Close;
  qSS_qCentrosIngreso.Close;
  qSS_qSalones.Close;
end;

function TFrmEOperador.Text2BD(S:String):String;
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

procedure TFrmEOperador.txt_nombreExit(Sender: TObject);
begin
    txt_nombre.Text:=trim(text2bd(txt_nombre.Text));
end;

procedure TFrmEOperador.txt_LoginExit(Sender: TObject);
begin
    txt_login.Text:=trim(text2bd(txt_login.Text));
end;

end.





