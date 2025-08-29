unit UFrmEPerfil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db, checklst, Grids, DBGrids,
  ComCtrls, DecGral, Tabnotbk, ExtCtrls, Menus, Spin, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmEPerfil = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    DBEdit5: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    Grabar: TcxButton;
    Salir: TcxButton;
    Label4: TLabel;
    PopupMenu1: TPopupMenu;
    Modulos1: TMenuItem;
    PDV1: TMenuItem;
    Administradores1: TMenuItem;
    PuntodeVenta1: TMenuItem;
    Datod1: TMenuItem;
    Reportes1: TMenuItem;
    N1: TMenuItem;
    Grabar1: TMenuItem;
    Salir1: TMenuItem;
    Hola: TcxButton;
    Label6: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    DataSource1: TDataSource;
    Modulo: TStringGrid;
    CH: TCheckListBox;
    BSel: TcxButton;
    DBImage1: TDBImage;
    Label7: TLabel;
    Nivel: TDBEdit;
    SpinButton1: TSpinButton;
    NivelCreador: TEdit;
    TipoForm: TEdit;
    tSSpantalla: TADOTable;
    tSSpriv: TADOTable;
    tSSprivID_PRIVILEGIO: TIntegerField;
    tSSprivdescripcion: TWideStringField;
    tSSprivMENU: TIntegerField;
    tSSprivcaption: TWideStringField;
    tSSprivSUBIDA_CLOUD: TIntegerField;
    tSSpantallaID_PANTALLA: TIntegerField;
    tSSpantallaNOMBRE: TWideStringField;
    tSSpantallaDESCRIPCION: TWideStringField;
    tSSpantallaSUBIDA_CLOUD: TIntegerField;
    procedure SalirClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure DataSource3DataChange(Sender: TObject; Field: TField);
    procedure FormActivate(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure ModuloKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ModuloClick(Sender: TObject);
    procedure MostrarDatos;
    procedure BuscayPega(Nombre: String; Menus: Integer; Sw: Boolean);
    function Cuenta(Dato: Integer): Integer;
    function CuentaCuantos(Dato: Integer): Integer;
    procedure ActualizaDatos(Sw: Boolean);
    procedure CHDblClick(Sender: TObject);
    procedure CHClickCheck(Sender: TObject);
    procedure SpinButton1UpClick(Sender: TObject);
    procedure SpinButton1DownClick(Sender: TObject);
    procedure DBEdit5Exit(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
    function Text2BD(S: String): String;
    procedure NivelChange(Sender: TObject);
    procedure NivelExit(Sender: TObject);
  private
    { Private declarations }
  public
    Con, Con1: Integer;
    { Public declarations }
  end;

type
  Privilegios = record
    Cod: Integer;
    Nombre: string;
    Menu: Integer;
    Click: Boolean;
  end;

  Arreglo = Array [1 .. MAX_PRIVILEGIOS] of Privilegios;
  // 90 por la cantidad de registros de la tabla privilegios

var
  FrmEPerfil: TFrmEPerfil;
  Mpdv, Madministradores, MDatos, Mreportes, MPuntosdeVenta,
    MBackOffice: Integer;
  PDeV: Integer;
  BackOffic: Array [1 .. 4] of Integer;
  BackClientes: Array [1 .. 3] of Integer;
  BackReporte: Array [1 .. 5] of Integer;
  P: Arreglo;
  Indice: Integer;

implementation

uses UFrmMperfil, Main, UFrmSelecPrivilegio, UFrmEspera, UFrmAyuda, DmBD;

{$R *.DFM}

function TFrmEPerfil.Text2BD(S: String): String;
var
  I, Largo: Integer;
  M: Char;
  Palabra: String;
begin
  Palabra := '';
  I := 1;
  Largo := Length(S);
  while (I <= Largo) do
  begin
    M := S[I];
    if ((((Ord(M) >= 33) and (Ord(M) <= 41) and (Ord(M) <> 37)) or
      ((Ord(M) >= 58) and (Ord(M) <= 64))) or
      (((Ord(M) >= 91) and (Ord(M) <= 96)) or ((M = '¿') or (M = '¡'))) or
      (((Ord(M) >= 123) and (Ord(M) <= 163)) or ((Ord(M) >= 166) and
      (Ord(M) <= 208)))) or
      ((((Ord(M) >= 210) and (Ord(M) <= 240)) or ((Ord(M) >= 242) and
      (Ord(M) <= 254)))) then

    begin
      Palabra := M + Palabra;
      Delete(S, I, 1); // Borra del String S, la Posicion I un caracter
      Dec(Largo); // Disminuye el Tamaño(Cifra) del String S
    end
    else
      Inc(I);
  end;

  Text2BD := S;
end;

procedure TFrmEPerfil.ActualizaDatos(Sw: Boolean);
var
  Menus, I: Integer;
begin
  if Modulo.Rows[Modulo.Row].Strings[0] = 'PDV' then
    Menus := 0;
  if Modulo.Rows[Modulo.Row].Strings[0] = 'BackOffice' then
  begin
    if CH.Items.Strings[CH.ItemIndex] = 'Administradores' then
      Menus := 1;
    if CH.Items.Strings[CH.ItemIndex] = 'Punto de Venta' then
      Menus := 2;
    if CH.Items.Strings[CH.ItemIndex] = 'Datos' then
      Menus := 3;

    if CH.Items.Strings[CH.ItemIndex] = 'Clientes' then
      Menus := 13;

  end;
  if Modulo.Rows[Modulo.Row].Strings[0] = 'BackClientes' then
  begin
    if CH.Items.Strings[CH.ItemIndex] = 'Administradores' then
      Menus := 5;
    if CH.Items.Strings[CH.ItemIndex] = 'Facturación' then
      Menus := 6;
    if CH.Items.Strings[CH.ItemIndex] = 'Reportes' then
      Menus := 7;
  end;
  if Modulo.Rows[Modulo.Row].Strings[0] = 'BackReportes' then
  begin
    if CH.Items.Strings[CH.ItemIndex] = 'Cierres' then
      Menus := 8;
    if CH.Items.Strings[CH.ItemIndex] = 'Estadísticos' then
      Menus := 9;
    if CH.Items.Strings[CH.ItemIndex] = 'Administrativos' then
      Menus := 10;
    if CH.Items.Strings[CH.ItemIndex] = 'Base de Datos' then
      Menus := 11;
    if CH.Items.Strings[CH.ItemIndex] = 'Delivery' then
      Menus := 12;
  end;
  for I := 1 to Indice - 1 do
    if P[I].Menu = Menus then
    begin
      P[I].Click := Sw;
    end;
end;

function TFrmEPerfil.CuentaCuantos(Dato: Integer): Integer;
var
  Con, I: Integer;
begin
  Con := 0;
  for I := 1 to Indice - 1 do
    if (Dato = P[I].Menu) then
      Con := Con + 1;
  CuentaCuantos := Con;
end;

function TFrmEPerfil.Cuenta(Dato: Integer): Integer;
var
  Con, I: Integer;
begin
  Con := 0;
  for I := 1 to Indice - 1 do
    if (Dato = P[I].Menu) and (P[I].Click) then
      Con := Con + 1;
  Cuenta := Con;
end;

procedure TFrmEPerfil.BuscayPega(Nombre: String; Menus: Integer; Sw: Boolean);
var
  I: Integer;
begin
  I := 1;
  while (I <= Indice - 1) do
    if (P[I].Nombre = Nombre) and (P[I].Menu = Menus) then
    begin
      P[I].Click := Sw;
      I := Indice + 100;
    end
    else
      Inc(I);
end;

procedure TFrmEPerfil.MostrarDatos;
var
  I: Integer;
begin
  Con := 0;
  I := 1;
  if Modulo.Rows[Modulo.Row].Strings[0] = 'BackOffice' then
  begin
    CH.Clear;
    CH.Items.Add('Administradores');
    CH.Items.Add('Punto de Venta');
    CH.Items.Add('Datos');
    CH.Items.Add('Clientes');
    CH.Checked[0] := False;
    CH.Checked[1] := False;
    CH.Checked[2] := False;
    CH.Checked[3] := False;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio Where privilegio.Menu=1');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(1);
    if (Con1 = Con) then
    begin
      BackOffic[1] := 1;
      CH.State[0] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackOffic[1] := 1;
      CH.State[0] := cbGrayed;
    end;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=2');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(2);
    if (Con1 = Con) then
    begin
      BackOffic[2] := 1;
      CH.State[1] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackOffic[2] := 1;
      CH.State[1] := cbGrayed;
    end;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=3');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(3);
    if (Con1 = Con) then
    begin
      BackOffic[3] := 1;
      CH.State[2] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackOffic[3] := 1;
      CH.State[2] := cbGrayed;
    end;

    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=13');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(13);
    if (Con1 = Con) then
    begin
      BackOffic[4] := 1;
      CH.State[3] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackOffic[4] := 1;
      CH.State[3] := cbGrayed;
    end;

  end
  else if Modulo.Rows[Modulo.Row].Strings[0] = 'BackClientes' then
  begin
    CH.Clear;
    CH.Items.Add('Administradores');
    CH.Items.Add('Facturación');
    CH.Items.Add('Reportes');
    CH.Checked[0] := False;
    CH.Checked[1] := False;
    CH.Checked[2] := False;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''5''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(5);
    if (Con1 = Con) then
    begin
      BackClientes[1] := 1;
      CH.State[0] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackClientes[1] := 1;
      CH.State[0] := cbGrayed;
    end;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''6''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(6);
    if (Con1 = Con) then
    begin
      BackClientes[2] := 1;
      CH.State[1] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackClientes[2] := 1;
      CH.State[1] := cbGrayed;
    end;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''7''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(7);
    if (Con1 = Con) then
    begin
      BackClientes[3] := 1;
      CH.State[2] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackClientes[3] := 1;
      CH.State[2] := cbGrayed;
    end;
  end
  else if Modulo.Rows[Modulo.Row].Strings[0] = 'BackReportes' then
  begin
    CH.Clear;
    CH.Items.Add('Cierres');
    CH.Items.Add('Estadísticos');
    CH.Items.Add('Administrativos');
    CH.Items.Add('Base de Datos');
    CH.Items.Add('Delivery');
    CH.Checked[0] := False;
    CH.Checked[1] := False;
    CH.Checked[2] := False;
    CH.Checked[3] := False;
    CH.Checked[4] := False;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''8''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(8);
    if (Con1 = Con) then
    begin
      BackReporte[1] := 1;
      CH.State[0] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackReporte[1] := 1;
      CH.State[0] := cbGrayed;
    end;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''9''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(9);
    if (Con1 = Con) then
    begin
      BackReporte[2] := 1;
      CH.State[1] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackReporte[2] := 1;
      CH.State[1] := cbGrayed;
    end;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''10''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(10);
    if (Con1 = Con) then
    begin
      BackReporte[3] := 1;
      CH.State[2] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackReporte[3] := 1;
      CH.State[2] := cbGrayed;
    end;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''11''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(11);
    if (Con1 = Con) then
    begin
      BackReporte[4] := 1;
      CH.State[3] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackReporte[4] := 1;
      CH.State[3] := cbGrayed;
    end;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''12''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(12);
    if (Con1 = Con) then
    begin
      BackReporte[5] := 1;
      CH.State[4] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      BackReporte[5] := 1;
      CH.State[3] := cbGrayed;
    end;

  end
  else if Modulo.Rows[Modulo.Row].Strings[0] = 'PDV' then
  begin
    CH.Clear;
    CH.Items.Add('PDV');
    CH.Checked[0] := False;
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.sql.Clear;
    ModuloBD.qSS_query2.sql.Add
      ('Select * From privilegio p Where p.Menu=''0''');
    ModuloBD.qSS_query2.Open;
    Con := ModuloBD.qSS_query2.RecordCount;
    Con1 := Cuenta(0);
    if (Con1 = Con) then
    begin
      PDeV := 1;
      CH.State[0] := cbChecked
    end
    else if (Con1 < Con) and (Con1 > 0) then
    begin
      PDeV := 1;
      CH.State[0] := cbGrayed;
    end;
  end;
end;

procedure TFrmEPerfil.NivelChange(Sender: TObject);
begin
  if Nivel.Text = '' then
  begin
    // Nivel.Text:='0';
  end;
end;

procedure TFrmEPerfil.NivelExit(Sender: TObject);
begin
  if Nivel.Text = '' then
  begin
    Nivel.Text := '0';
  end;
end;

procedure TFrmEPerfil.SalirClick(Sender: TObject);
begin
  FrmMperfil.tSSperfil.Cancel;
  Close;
end;

procedure TFrmEPerfil.GrabarClick(Sender: TObject);
var
  I: Integer;
  id_priv: Integer;
  S: string;
  CREA_OPERADOR_NIVEL: Boolean;
  perfil_operador: string;
begin

  If trim(DBEdit5.Text) = '' then
  begin
    showmessage('Debe Ingresar el Nombre del Perfil.');
    DBEdit5.SetFocus;
    exit;
  end;

  If trim(DBLookupComboBox1.Text) = '' then
  begin
    showmessage('Debe Seleccionar un tipo de Pantalla.');
    DBLookupComboBox1.SetFocus;
    exit;
  end;

  if trim(Nivel.Text) = '' then
  begin
    showmessage('Debe indicar un número de nivel');
    Nivel.SetFocus;
    exit;
  end;
  S := 'select a.id_perfil as perfil,b.nivel as nivel from operador a, perfil b '
    + ' where a.id_perfil = b.id_perfil and Upper(a.login) = ''' +
    UpperCase(mainform.login) + '''';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.Clear;
  ModuloBD.qSS_Q1.sql.Add(S);
  ModuloBD.qSS_Q1.Open;
  perfil_operador := ModuloBD.qSS_Q1.FieldByName('perfil').AsString;
  NivelCreador.Text := ModuloBD.qSS_Q1.FieldByName('nivel').AsString;

  S := 'select valor from parametro where codigo=177';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.Clear;
  ModuloBD.qSS_Q1.sql.Add(S);
  ModuloBD.qSS_Q1.Open;

  if ModuloBD.qSS_Q1.FieldByName('valor').AsInteger = 1 then
    CREA_OPERADOR_NIVEL := True
  else
    CREA_OPERADOR_NIVEL := False;

  if TipoForm.Text = 'Edicion' then
  begin
    if (StrToInt(Nivel.Text) < StrToInt(NivelCreador.Text)) and
      (CREA_OPERADOR_NIVEL = False) then
    begin
      Application.Title := 'Aviso';
      showmessage('No puede seleccionar un nivel superior que el actual');
      Nivel.Text := NivelCreador.Text;
      exit;
    end;

    if (perfil_operador <> DBEdit1.Text) and
      (StrToInt(Nivel.Text) = StrToInt(NivelCreador.Text)) and
      (CREA_OPERADOR_NIVEL = False) then
    begin
      Application.Title := 'Aviso';
      showmessage('No puede modificar el nivel del Perfil' + chr(13) +
        'debe ser igual o inferior al que posee');
      Nivel.Text := NivelCreador.Text;
      exit;
    end;

  end;

  if TipoForm.Text = 'Nuevo' then
  begin
    if (StrToInt(Nivel.Text) < StrToInt(NivelCreador.Text)) then
    begin
      Application.Title := 'Aviso';
      showmessage('No puede crear un perfil superior');
      Nivel.Text := NivelCreador.Text;
      exit;
    end;

    if (StrToInt(Nivel.Text) = StrToInt(NivelCreador.Text)) and
      (CREA_OPERADOR_NIVEL = False) then
    begin
      Application.Title := 'Aviso';
      showmessage('No puede un crear un perfil del mismo nivel');
      Nivel.Text := NivelCreador.Text;
      exit;
    end;
  end;

  S := 'select nombre from perfil where Trim(upper(nombre)) = ''' +
    trim(DBEdit5.Text) + '''';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.Clear;
  ModuloBD.qSS_Q1.sql.Add(S);
  ModuloBD.qSS_Q1.Open;

  if (ModuloBD.qSS_Q1.FieldByName('nombre').AsString <> '') and
    (TipoForm.Text = 'Nuevo') then
  begin
    showmessage('Este nombre de perfil ya existe en nuestros registros.' +
      chr(13) + 'Favor Cambiar el nombre.');
    exit;
  end;

  UFrmMperfil.FrmMperfil.tSSperfil.edit;
  UFrmMperfil.FrmMperfil.tSSperfil.Post;
  ModuloBD.qSS_query2.sql.Clear;
  ModuloBD.qSS_query2.sql.Add('Delete from perfil_privilegio where id_perfil=' +
    FrmMperfil.tSSperfilID_Perfil.AsString);
  ModuloBD.qSS_query2.ExecSQL;
  for I := 1 to Indice - 1 do
    if P[I].Click then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('insert into perfil_privilegio (id_privilegio,id_perfil)' + 'values ('
        + inttostr(P[I].Cod) + ',' + FrmMperfil.tSSperfilID_Perfil.
        AsString + ')');
      ModuloBD.qSS_query2.ExecSQL;
    end;

  S := 'update perfil set subida_cloud=0 where id_perfil=' +
    FrmMperfil.tSSperfilID_Perfil.AsString;
  ModuloBD.qSS_QAct.Close;
  ModuloBD.qSS_QAct.sql.Clear;
  ModuloBD.qSS_QAct.sql.Add(S);
  ModuloBD.qSS_QAct.ExecSQL;

  ModuloBD.qSS_query2.Close;
  Close;
end;

procedure TFrmEPerfil.DataSource3DataChange(Sender: TObject; Field: TField);
begin
  UFrmMperfil.FrmMperfil.DBGrid1.Refresh;
end;

procedure TFrmEPerfil.FormActivate(Sender: TObject);
var
  I: Integer;
begin
  FrmEspera.Show;
  FrmEspera.Update;
  FrmEspera.Barra.StepIt;
  with Modulo do
  begin
    Rows[0].Strings[0] := 'PDV';
    Rows[1].Strings[0] := 'BackOffice';
    Rows[2].Strings[0] := 'BackClientes';
    Rows[3].Strings[0] := 'BackReportes';
  end;
  FrmEspera.Barra.StepIt;
  PDeV := 0;
  for I := 1 to 3 do
  begin
    BackOffic[I] := 0;
    BackClientes[I] := 0;
    BackReporte[I] := 0;
    FrmEspera.Barra.StepIt;
  end;
  BackReporte[4] := 0;
  FrmEspera.Barra.StepIt;
  tSSpriv.Open;
  tSSpriv.First;
  I := 0;
  Indice := 1;
  with CH do
    Items.Add('PDV');
  while not tSSpriv.EOF do
  begin
    with P[Indice] do
      if tSSprivMENU.AsInteger <> 4 then
      begin
        Cod := tSSprivID_PRIVILEGIO.AsInteger;
        Nombre := tSSprivdescripcion.AsString;
        Menu := tSSprivMENU.AsInteger;
        Click := False;
        Inc(Indice);
      end;
    FrmEspera.Barra.StepIt;
    if tSSprivMENU.Value = 0 then
    begin
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 0, True);
    end;

    if tSSprivMENU.Value = 1 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 1, True);
    end;

    if tSSprivMENU.Value = 2 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 2, True);
    end;

    if tSSprivMENU.Value = 3 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 3, True);
    end;

    // AGREGADO
    if tSSprivMENU.Value = 4 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;

      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 4, True);
    end;
    // FIN AGREGADO

    if tSSprivMENU.Value = 5 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 5, True);
    end;
    if tSSprivMENU.Value = 6 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 6, True);
    end;
    if tSSprivMENU.Value = 7 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 7, True);
    end;
    if tSSprivMENU.Value = 8 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 8, True);
    end;
    if tSSprivMENU.Value = 9 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion')
          .AsString, 9, True);
    end;
    if tSSprivMENU.Value = 10 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion').AsString,
          10, True);
    end;
    if tSSprivMENU.Value = 11 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion').AsString,
          11, True);
    end;
    if tSSprivMENU.Value = 12 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      // query2.SQL.Text;
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion').AsString,
          12, True);
    end;

    {
      opcion CLIENTES
      30/06/2022
    }
    if tSSprivMENU.Value = 13 then
    begin
      ModuloBD.qSS_query2.Close;
      ModuloBD.qSS_query2.sql.Clear;
      ModuloBD.qSS_query2.sql.Add
        ('Select * From perfil_privilegio F, Privilegio P ' +
        'where F.id_privilegio=' + inttostr(tSSprivID_PRIVILEGIO.Value) +
        ' and F.id_perfil =' + inttostr(FrmMperfil.tSSperfilID_Perfil.Value) +
        ' and F.Id_privilegio=P.Id_privilegio');
      // query2.SQL.Text;
      ModuloBD.qSS_query2.Open;
      if not ModuloBD.qSS_query2.EOF then
        BuscayPega(ModuloBD.qSS_query2.FieldByName('Descripcion').AsString,
          13, True);
    end;


    tSSpriv.Next;
  end; // while
  Modulo.Rows[0];
  //Indice:=299;
  MostrarDatos;

  if not tSSpantalla.Active then
    tSSpantalla.Active := True;

  FrmEspera.Close;
  FrmEspera.Free;
end;

procedure TFrmEPerfil.HolaClick(Sender: TObject);
begin
  // Application.HelpJump('perfiles_de_operadores');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmEPerfil.ModuloKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_UP]) or (Key in [VK_DOWN]) then
    MostrarDatos;
end;

procedure TFrmEPerfil.ModuloClick(Sender: TObject);
begin
  MostrarDatos;
end;

procedure TFrmEPerfil.CHDblClick(Sender: TObject);
var
  I, j, Menus: Integer;
  muestra: Boolean;
begin

  Application.CreateForm(TFrmSelecPrivilegio, FrmSelecPrivilegio);
  Con1 := 0;
  j := 0;
  muestra := True;
  if Modulo.Rows[Modulo.Row].Strings[0] = 'PDV' then
  begin
    with FrmSelecPrivilegio do
      for I := 1 to Indice - 1 do
        if P[I].Menu = 0 then
        begin
          Lista.Items.Add(P[I].Nombre);
          Lista.Checked[j] := P[I].Click;
          Inc(j);
        end;
    Con := CuentaCuantos(0);
    Con1 := Cuenta(0);
  end;
  if Modulo.Rows[Modulo.Row].Strings[0] = 'BackOffice' then
  begin
    if CH.ItemIndex = -1 then
    begin
      showmessage('Favor seleccione un Item valido, en el recuadro derecho');
      muestra := False;
    end
    else
    begin
      if CH.Items.Strings[CH.ItemIndex] = 'Administradores' then
        Menus := 1;
      if CH.Items.Strings[CH.ItemIndex] = 'Punto de Venta' then
        Menus := 2;
      if CH.Items.Strings[CH.ItemIndex] = 'Datos' then
        Menus := 3;
      if CH.Items.Strings[CH.ItemIndex] = 'Clientes' then
        Menus := 13;

      j := 0;
      with FrmSelecPrivilegio do
        for I := 1 to Indice - 1 do
          if P[I].Menu = Menus then
          begin
            Lista.Items.Add(P[I].Nombre);
            Lista.Checked[j] := P[I].Click;
            Inc(j);
          end;
      Con := CuentaCuantos(Menus);
      Con1 := Cuenta(Menus);
    end;
  end;
  if Modulo.Rows[Modulo.Row].Strings[0] = 'BackClientes' then
  begin
    if CH.ItemIndex = -1 then
    begin
      showmessage('Favor seleccione un Item valido, en el recuadro derecho');
      muestra := False;
    end
    else
    begin
      if CH.Items.Strings[CH.ItemIndex] = 'Administradores' then
        Menus := 5;
      if CH.Items.Strings[CH.ItemIndex] = 'Facturación' then
        Menus := 6;
      if CH.Items.Strings[CH.ItemIndex] = 'Reportes' then
        Menus := 7;
      j := 0;
      with FrmSelecPrivilegio do
        for I := 1 to Indice - 1 do
          if P[I].Menu = Menus then
          begin
            Lista.Items.Add(P[I].Nombre);
            Lista.Checked[j] := P[I].Click;
            Inc(j);
          end;
      Con := CuentaCuantos(Menus);
      Con1 := Cuenta(Menus);
    end;
  end;
  if Modulo.Rows[Modulo.Row].Strings[0] = 'BackReportes' then
  begin
    if CH.ItemIndex = -1 then
    begin
      showmessage('Favor seleccione un Item valido, en el recuadro derecho');
      muestra := False;
    end
    else
    begin
      if CH.Items.Strings[CH.ItemIndex] = 'Cierres' then
        Menus := 8;
      if CH.Items.Strings[CH.ItemIndex] = 'Estadísticos' then
        Menus := 9;
      if CH.Items.Strings[CH.ItemIndex] = 'Administrativos' then
        Menus := 10;
      if CH.Items.Strings[CH.ItemIndex] = 'Base de Datos' then
        Menus := 11;
      if CH.Items.Strings[CH.ItemIndex] = 'Delivery' then
        Menus := 12;

      j := 0;
      with FrmSelecPrivilegio do
        for I := 1 to Indice - 1 do
          if P[I].Menu = Menus then
          begin
            Lista.Items.Add(P[I].Nombre);
            Lista.Checked[j] := P[I].Click;
            Inc(j);
          end;
      Con := CuentaCuantos(Menus);
      Con1 := Cuenta(Menus);
    end;
  end;
  if muestra then
  begin
    FrmSelecPrivilegio.Dato.Caption := inttostr(Con1) + ' de ' + inttostr(Con);
    FrmSelecPrivilegio.ShowModal;
    for I := 0 to FrmSelecPrivilegio.Lista.Items.Count - 1 do
      BuscayPega(FrmSelecPrivilegio.Lista.Items.Strings[I], Menus,
        FrmSelecPrivilegio.Lista.Checked[I]);
    FrmSelecPrivilegio.Destroy;
  end;

  // Application.CreateForm(TFrmSelecPrivilegio, FrmSelecPrivilegio);
end;

procedure TFrmEPerfil.CHClickCheck(Sender: TObject);
var
  Menus: Integer;
begin
  if (CH.State[CH.ItemIndex] = cbUnChecked) or
    (CH.State[CH.ItemIndex] = cbGrayed) then
    ActualizaDatos(False)
  else if (CH.State[CH.ItemIndex] = cbChecked) then
    ActualizaDatos(True);
end;

procedure TFrmEPerfil.SpinButton1UpClick(Sender: TObject);
begin
  UFrmMperfil.FrmMperfil.tSSperfil.edit;
  if trim(Nivel.Text) = '' then
    Nivel.Text := '0';

  Nivel.Text := inttostr(StrToInt(Nivel.Text) + 1);
end;

procedure TFrmEPerfil.SpinButton1DownClick(Sender: TObject);
begin
  If (Nivel.Text <> '0') or (Nivel.Text = '') then
  Begin
    UFrmMperfil.FrmMperfil.tSSperfil.edit;
    Nivel.Text := inttostr(StrToInt(Nivel.Text) - 1);
  end;

end;

procedure TFrmEPerfil.DBEdit5Exit(Sender: TObject);
begin
  DBEdit5.Text := trim(Text2BD(DBEdit5.Text));
end;

procedure TFrmEPerfil.DBEdit2Exit(Sender: TObject);
begin
  DBEdit2.Text := trim(Text2BD(DBEdit2.Text));
end;

end.
