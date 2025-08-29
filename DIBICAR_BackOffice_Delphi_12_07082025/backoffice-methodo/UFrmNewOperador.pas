unit UFrmNewOperador;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, Db, StdCtrls, shared, dmbd, DecGral, Buttons, ComCtrls,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmNewOperador = class(TForm)
    DS_Perfiles: TDataSource;
    DS_CentrosIngresos: TDataSource;
    DS_Salon: TDataSource;
    GroupBox1: TGroupBox;
    txt_Codigo: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    txt_Nombre: TEdit;
    Label10: TLabel;
    email: TEdit;
    Label3: TLabel;
    cbx_Perfil: TDBLookupComboBox;
    Label4: TLabel;
    txt_Comision: TEdit;
    Label6: TLabel;
    cbx_CentroIngreso: TDBLookupComboBox;
    cbx_Salon: TDBLookupComboBox;
    Label7: TLabel;
    chk_reparto: TCheckBox;
    txt_Login: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    txt_Pass: TEdit;
    Button1: TcxButton;
    Button2: TcxButton;
    Label5: TLabel;
    MRut: TEdit;
    Label11: TLabel;
    Edv: TEdit;
    Label12: TLabel;
    Edit1: TEdit;
    qSS_qPerfiles: TADOQuery;
    qSS_qCentrosIngreso: TADOQuery;
    qSS_qSalones: TADOQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure txt_ComisionKeyPress(Sender: TObject; var Key: Char);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    function Text2BD(S: String): String;
    procedure txt_NombreExit(Sender: TObject);
    procedure txt_LoginExit(Sender: TObject);
    procedure MRutExit(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure MRutKeyPress(Sender: TObject; var Key: Char);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNewOperador: TfrmNewOperador;

implementation

uses UFrmMOperador, Main;

var
  Error_func: boolean;

{$R *.DFM}

function Devuelve(rut: string): string;
var
  largo_rut, cantidad_ceros: integer;
  rut_c_ceros, rut_x: string;
begin
  largo_rut := Length(trim(rut));
  rut_x := rut;
  cantidad_ceros := 9 - largo_rut;
  Case cantidad_ceros of
    9:
      rut_x := '000000000';
    8:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00000000' + rut_c_ceros;
      end;
    7:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0000000' + rut_c_ceros;
      end;
    6:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '000000' + rut_c_ceros;
      end;
    5:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00000' + rut_c_ceros;
      end;
    4:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0000' + rut_c_ceros;
      end;
    3:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '000' + rut_c_ceros;
      end;
    2:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00' + rut_c_ceros;
      end;
    1:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0' + rut_c_ceros;
      end;
  end;
  Devuelve := trim(rut_x);
end;

function Calcula_digito(rut: string): string;
var
  suma, c, resto, digito, i: integer;
  caracter, valor_digito: string;

begin
  suma := 0;
  c := 4;
  for i := 1 to 9 do
  begin
    caracter := copy(trim(rut), i, 1);
    suma := (strtoint(caracter) * c) + suma;
    if c = 2 then
      c := 8;
    c := c - 1;
  end;
  resto := suma mod 11;
  digito := 11 - resto;
  if digito = 10 then
    Calcula_digito := 'K'
  else if digito = 11 then
    Calcula_digito := '0'
  else
    Calcula_digito := inttostr(digito);

end;

Function ValidaMail(email: String): boolean;
var
  S: string;
  ETpos: integer;
  i: integer;
  n: integer;
begin
  Error_func := False;
  n := 0;
  For i := 1 to Length(email) do
  begin
    if email[i] = '@' then
      n := n + 1;
  end;
  if email <> 'email@example.com' then
  Begin
    ETpos := pos('@', email);
    if (ETpos > 3) and (n = 1) then
    begin
      S := copy(email, ETpos + 1, Length(email));
      if (pos('.', S) > 1) and (pos('.', S) < Length(S)) then
        Result := true
      else
        Result := False;
    end
    else
      Result := False;
    Application.Title := 'Aviso';
    if email = '' then
    begin
      if MessageDlg('La casilla Ingresada no es válida' + #13 +
        'No se enviarán las Notas de pedido por mail' + #13 + #13 +
        '¿DESEA CORREGIRLA?', mtCustom, [mbYes, mbNo], 0) = mrNo then
      begin
        Error_func := False;
      end
      Else
      begin
        if (Result = False) then
        begin
          Error_func := true;
        end;
      end;
    End
    ELse
    begin
      if (Result = False) then
      begin
        ShowMessage('Email NO ES VALIDO');
        Error_func := true;
      end;
    end;
  end;
end;

function TfrmNewOperador.Text2BD(S: String): String;
var
  i, Largo: integer;
  M: Char;
  Palabra: String;
begin
  Palabra := '';
  i := 1;
  Largo := Length(S);
  while (i <= Largo) do
  begin
    M := S[i];
    if ((((Ord(M) >= 33) and (Ord(M) <= 41) and (Ord(M) <> 37)) or
      ((Ord(M) >= 58) and (Ord(M) <= 64))) or
      (((Ord(M) >= 91) and (Ord(M) <= 96)) or ((M = '¿') or (M = '¡'))) or
      (((Ord(M) >= 123) and (Ord(M) <= 163)) or ((Ord(M) >= 166) and
      (Ord(M) <= 208)))) or
      ((((Ord(M) >= 210) and (Ord(M) <= 240)) or ((Ord(M) >= 242) and
      (Ord(M) <= 254)))) then
    begin
      Palabra := M + Palabra;
      Delete(S, i, 1); // Borra del String S, la Posicion I un caracter
      Dec(Largo); // Disminuye el Tamaño(Cifra) del String S
    end
    else
      Inc(i);
  end;

  Text2BD := S;
end;

procedure TfrmNewOperador.FormCreate(Sender: TObject);
var
  S: string;
begin

  if CREA_OPERADOR_NIVEL then
  begin
    S := 'select id_perfil, nombre from perfil where nivel >= ' +
      inttostr(Nivel_Operador);
    qSS_qPerfiles.Close;
    qSS_qPerfiles.SQL.Clear;
    qSS_qPerfiles.SQL.Add(S);
    qSS_qPerfiles.Open;
  end
  Else
  begin
    S := 'select id_perfil, nombre from perfil where nivel > ' +
      inttostr(Nivel_Operador);
    qSS_qPerfiles.Close;
    qSS_qPerfiles.SQL.Clear;
    qSS_qPerfiles.SQL.Add(S);
    qSS_qPerfiles.Open;
  end;

  txt_Comision.text := '0';
  S := 'Select comision from conf_sistema';
  PQueryADO(ModuloBD.qSS_qAdd, S, 'o', 'Rescatando Comision.');
  If not ModuloBD.qSS_qAdd.Eof then
    txt_Comision.text := ModuloBD.qSS_qAdd.fields[0].asstring;

  qSS_qCentrosIngreso.Open;

  qSS_qSalones.Open;

  txt_Login.text := '';
  txt_Pass.text := 'ñ' + inttostr(round(random(10000))) + '_';

  txt_Codigo.text := '1';

  S := 'Select max(id_operador) from operador';
  PQueryADO(ModuloBD.qSS_qAdd, S, 'o', 'Maximo id operador.');

  If ModuloBD.qSS_qAdd.RecordCount > 0 then
    txt_Codigo.text := inttostr(ModuloBD.qSS_qAdd.fields[0].AsInteger + 1);

  ModuloBD.qSS_qAdd.Close;

end;

procedure TfrmNewOperador.FormShow(Sender: TObject);
begin
  if not qSS_qPerfiles.Active then
    qSS_qPerfiles.Active := true;

  if not qSS_qCentrosIngreso.Active then
    qSS_qCentrosIngreso.Active := true;

  if not qSS_qSalones.Active then
    qSS_qSalones.Active := true;

end;

procedure TfrmNewOperador.MRutExit(Sender: TObject);
var
  rut_tmp: string;
begin
  rut_tmp := Devuelve(trim(MRut.text));
  Edv.text := Calcula_digito(rut_tmp);
end;

procedure TfrmNewOperador.MRutKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TfrmNewOperador.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  qSS_qPerfiles.Close;
  qSS_qCentrosIngreso.Close;
  qSS_qSalones.Close;
end;

procedure TfrmNewOperador.txt_ComisionKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46)]) then
    Key := chr(0);

end;

procedure TfrmNewOperador.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TfrmNewOperador.Edit1Exit(Sender: TObject);
begin

  if Edit1.text = 'k' then
    Edit1.text := UpperCase(Edit1.text);

  if Edit1.text <> Edv.text then
  begin
    ShowMessage('Rut no valido');
    MRut.SetFocus;
    exit;
  end;

end;

procedure TfrmNewOperador.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), 'K', 'k']) then
    Key := chr(0);
end;

Function ValidaDatos_Operador(): boolean;
var
  S: string;
Begin
  ValidaDatos_Operador := true;

  If trim(frmNewOperador.txt_Codigo.text) = '' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('No hay un Código para el nuevo Operador.');
    exit;
  end;

  If trim(frmNewOperador.txt_Nombre.text) = '' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('Debe ingresar el nombre del Operador.');
    frmNewOperador.txt_Nombre.SetFocus;
    exit;
  end;

  S := 'Select count(*) from operador where trim(nombre)=''' +
    trim(frmNewOperador.txt_Nombre.text) + '''';
  PQueryADO(ModuloBD.qSS_qAdd, S, 'o', 'funcion valida datos.');
  If ModuloBD.qSS_qAdd.fields[0].asstring <> '0' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('El NOMBRE del operador ya existe.');
    frmNewOperador.txt_Nombre.SetFocus;
    exit;
  end;
  ModuloBD.qSS_qAdd.Close;

  If trim(frmNewOperador.cbx_Perfil.text) = '' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('Debe Seleccionar algun Perfil.');
    frmNewOperador.cbx_Perfil.SetFocus;
    exit;
  end;

  If trim(frmNewOperador.txt_Comision.text) = '' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('Debe indicar la Comisión.');
    frmNewOperador.txt_Comision.SetFocus;
    exit;
  end;

  If trim(frmNewOperador.cbx_CentroIngreso.text) = '' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('Debe Seleccionar un Centro de Ingreso.');
    frmNewOperador.cbx_CentroIngreso.SetFocus;
    exit;
  end;

  If trim(frmNewOperador.cbx_Salon.text) = '' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('Debe Seleccionar algun Salón.');
    frmNewOperador.cbx_Salon.SetFocus;
    exit;
  end;

  If trim(frmNewOperador.txt_Login.text) = '' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('Debe Ingresar un LOGIN.');
    frmNewOperador.txt_Login.SetFocus;
    exit;
  end;

  S := 'Select count(*) from operador where trim(login)=''' +
    trim(frmNewOperador.txt_Login.text) + '''';
  PQueryADO(ModuloBD.qSS_qAdd, S, 'o', 'funcion valida datos.');
  If ModuloBD.qSS_qAdd.fields[0].asstring <> '0' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('El LOGIN ya existe.');
    frmNewOperador.txt_Login.SetFocus;
    exit;
  end;
  ModuloBD.qSS_qAdd.Close;

  If trim(frmNewOperador.txt_Pass.text) = '' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('Debe Ingresar una Password.');
    frmNewOperador.txt_Pass.SetFocus;
    exit;
  end;

  S := 'Select count(*) from operador where trim(clave)=''' +
    trim(frmNewOperador.txt_Pass.text) + '''';
  PQueryADO(ModuloBD.qSS_qAdd, S, 'o', 'funcion valida datos.');
  If ModuloBD.qSS_qAdd.fields[0].asstring <> '0' then
  begin
    ValidaDatos_Operador := False;
    ShowMessage('La password ya existe, seleccione otra distinta.');
    frmNewOperador.txt_Pass.SetFocus;
    exit;
  end;
  ModuloBD.qSS_qAdd.Close;

end;

procedure TfrmNewOperador.Button1Click(Sender: TObject);
var
  s1, S, reparte, id_operador: string;
  nivel_operadornew: integer;
  NombreLog, Result: string;
  json: TextFile;
  Buffer: array [0 .. MAX_COMPUTERNAME_LENGTH] of Char;
  Size: Cardinal;
begin
  s1 := 'select conex_cloud from conf_sistema';
  ModuloBD.qSS_QNP.Close;
  ModuloBD.qSS_QNP.SQL.Clear;
  ModuloBD.qSS_QNP.SQL.Add(s1);
  ModuloBD.qSS_QNP.Open;

  if ModuloBD.qSS_QNP.FieldByName('conex_cloud').AsInteger = 1 then
  begin
    Application.Title := 'Aviso';
    ShowMessage('Conexión cloud reestablecida' + chr(13) +
      'Debe crear los OPERADORES en la Web.');
    exit;
  end;

  if MRut.text = '' then
  begin
    ShowMessage('El rut de ser ingresado');
    MRut.SetFocus;
    exit;
  end;

  s1 := 'select id_perfil,id_privilegio from perfil_privilegio where id_privilegio=241 '
    + 'and id_perfil=' + inttostr(cbx_Perfil.KeyValue) + '' +
    ' or id_privilegio=242 and id_perfil=' + inttostr(cbx_Perfil.KeyValue);
  ModuloBD.qSS_QNP.Close;
  ModuloBD.qSS_QNP.SQL.Clear;
  ModuloBD.qSS_QNP.SQL.Add(s1);
  ModuloBD.qSS_QNP.Open;

  if not ModuloBD.qSS_QNP.Eof then
  begin
    S := 'select servidor,puerto,usuario,password,seguridad from conf_correo';
    ModuloBD.qSS_QNP.Close;
    ModuloBD.qSS_QNP.SQL.Clear;
    ModuloBD.qSS_QNP.SQL.Add(S);
    ModuloBD.qSS_QNP.Open;
    if ModuloBD.qSS_QNP.FieldByName('servidor').asstring <> '' then
    Begin
      ValidaMail(email.text);
      if (Error_func = true) then
      begin
        // Application.Title:='Advetencia';
        // showmessage('Formato Correo no es valido.');
        exit;
      end;
    end
    else
    begin
      Application.Title := 'Advetencia';
      ShowMessage('No se enviaran las Notas de pedido por mail');
    end;

  end;

  If ValidaDatos_Operador then
  begin
    S := 'Select max(id_operador) from operador';
    PQueryADO(ModuloBD.qSS_qAdd, S, 'o',
      'Ingresando usuario. sacando el maximo id.');
    txt_Codigo.text := inttostr(ModuloBD.qSS_qAdd.fields[0].AsInteger + 1);

    S := 'Select nivel from perfil where id_perfil=' +
      floattoStr(cbx_Perfil.KeyValue);
    PQueryADO(ModuloBD.qSS_qAdd, S, 'o', 'Validando Nivel del operador');
    nivel_operadornew := ModuloBD.qSS_qAdd.fields[0].AsInteger;

    IF (CREA_OPERADOR_NIVEL = False) then
    begin
      if (Nivel_Operador = nivel_operadornew) then
      begin
        ShowMessage('No Puede Crear operadores con el mismo nivel.');
        exit;
      end
      else
      begin
      end;
    end;

    If chk_reparto.checked then
      reparte := '1'
    else
      reparte := '0';

    S := 'Insert into operador ';
    S := S + '(Nombre,Id_Perfil,Clave,Id_Centroingreso,Login,Id_Salon,Comision,Activo,repartidor,subida_cloud,email,rut) ';
    S := S + 'VALUES (';
    S := S + '''' + trim(txt_Nombre.text) + ''',' +
      inttostr(cbx_Perfil.KeyValue) + ',';
    S := S + '''' + trim(txt_Pass.text) + ''',' +
      inttostr(cbx_CentroIngreso.KeyValue) + ',''' +
      trim(txt_Login.text) + ''',';
    S := S + inttostr(cbx_Salon.KeyValue) + ',' + trim(txt_Comision.text) +
      ',1,' + reparte + ',0,''' + email.text + ''',''' + MRut.text +
      Edit1.text + ''')';

    PQueryADO(ModuloBD.qSS_qAdd, S, 'e', 'Ingresando usuario. insert.');
    ModuloBD.qSS_qAdd.Close;

    FillChar(Buffer, Sizeof(Buffer), 0);
    Size := Sizeof(Buffer);
    if GetComputerName(Buffer, Size) then
      Result := String(PChar(@Buffer))
    else
      Result := '';

    S := 'select * from operador where login =' + #39 + mainform.login + #39;
    PQueryADO(ModuloBD.qSS, S, 'o', 'Ingresando transferencia');
    id_operador := ModuloBD.qSS.FieldByName('id_operador').asstring;

    S := 'insert into operador_transaccion (id_operador,numero_ip,login,id_tipo_registro,fecha,observacion,hora,turno) values '
      + '(' + id_operador + ',' + '''' + Result + ''',' + '''' + mainform.login
      + ''',' + '62' + ',' + '''' + FechaBD(date) + ''',' + '''' +
      ModuloBD.qSS.FieldByName('nombre').asstring + ' Ingresa operador ' +
      trim(txt_Nombre.text) + '  '',' + '''' + TimeToStr(time) + ''',' +
      '1' + ')';
    PQueryADO(ModuloBD.qSS, S, 'e', 'Nuevo operador');

    FrmMOperador.qSS_operador.Close;
    FrmMOperador.qSS_operador.Open;

    Close;
  end;
end;

procedure TfrmNewOperador.txt_NombreExit(Sender: TObject);
begin
  txt_Nombre.text := trim(Text2BD(txt_Nombre.text));
end;

procedure TfrmNewOperador.txt_LoginExit(Sender: TObject);
begin
  txt_Login.text := trim(Text2BD(txt_Login.text));
end;

end.
