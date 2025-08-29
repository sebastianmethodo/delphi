unit Ufrmlogin;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DBCtrls, ExtCtrls, Db, Ulicencia, Decgral,
  jpeg, Encryp, shared, Vcl.Imaging.pngimage, LbButton, ShellAPI, Data.Win.ADODB;

type
  TFrmLogin = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label4: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Edit2: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Image1: TImage;
    LogoCliente: TImage;
    Encrip: TTomEncryption;
    Label5: TLabel;
    Label6: TLabel;
    btn_abrelector: TLbButton;
    SS_Query1: TADOQuery;
    procedure Button1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    Procedure CargaImagenCliente;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btn_abrelectorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmLogin: TFrmLogin;
  Salir:integer;

  procedure SetPrivilegioBR(User,Pass:String);
  
implementation

uses UfrmMenu, UFrmRegistra, DmBD;

{$R *.DFM}

procedure TFrmLogin.Button1Click(Sender: TObject);
begin
close;
end;

procedure TFrmLogin.BitBtn1Click(Sender: TObject);
begin
        SS_Query1.Close;
        SS_Query1.Parameters[0].Value:=edit1.Text;
        SS_Query1.Parameters[1].Value:=edit2.Text;
        MainForm.login:=edit1.Text;
        SS_Query1.Open;
        if not SS_Query1.EOF then begin
                if SS_Query1.fieldbyname('activo').asinteger = 1 then begin
                    SetPrivilegioBR(edit1.text,edit2.text);
                    ID_OPERADOR_GLOBAL:=SS_Query1.FieldByName('id_operador').AsString;
                    Salir:=2;
                    LOGEO:=False;
                    FrmLogin.Close;
                end
                else begin
                     showmessage('Usuario Inactivo!!!');
                     LOGEO:=False;
                     edit1.Clear;
                     edit2.Clear;
                     edit1.SetFocus;
                end;
        end
        else begin
                showmessage('Clave Incorrecta!!!');
                LOGEO:=False;
                Edit2.Clear;
                Edit2.SetFocus;
        end;
end;

procedure TFrmLogin.BitBtn2Click(Sender: TObject);
begin
    salir:=1;
    Application.terminate;
    Halt;
end;


procedure TFrmLogin.btn_abrelectorClick(Sender: TObject);
begin
    ShellExecute(FrmLogin.Handle, nil, PChar(RUTA_LECTOR),nil, nil, SW_SHOWNORMAL);
end;

procedure TFrmLogin.FormActivate(Sender: TObject);
begin
Edit1.SetFocus;
salir:=0;
ModuloBD.SS_Sistema.Open;
end;

procedure SetPrivilegioBR(User,Pass:String);
var
 i,j:Integer;
 Nom,PerfilO:String;
 s:string;
begin
    for j:=0 to MainForm.ComponentCount-1 do
       if (MainForm.Components[j] is TButton) and  (TButton(MainForm.Components[j]).Caption<>'Salir')
           and (TButton(MainForm.Components[j]).Caption<>'Abrir Carpeta de Manuales') then
              TButton(MainForm.Components[j]).Enabled:=False;

    s:='select id_perfil, nombre, id_operador from operador where login='''+User+''' and clave='''+Pass+'''';
    PQueryADO(ModuloBD.qSS1,s,'o','');

    PerfilO:=ModuloBD.qSS1.FieldByName('Id_Perfil').AsString;
    NOmbreOperador:=ModuloBD.qSS1.FieldByName('Nombre').AsString;
    id_Operador:=ModuloBD.qSS1.FieldByName('id_operador').AsInteger;

    s:='Select * From Perfil_Privilegio T,Privilegio R Where T.Id_Perfil='+PerfilO
          +' And T.id_privilegio=R.id_privilegio And R.Menu>7 And R.Menu<13 '
          +' Order by Menu,R.Id_Privilegio';
    PQueryADO(ModuloBD.qSS1,s,'o','');
    while Not(ModuloBD.qSS1.Eof) do begin
      for j:=0 to MainForm.ComponentCount-1 do
         if (MainForm.Components[j] is TButton) then
          begin
            if (TButton(MainForm.Components[j]).Caption<>'') then
             begin
               if StrComp(pchar(TButton(MainForm.Components[j]).Caption),pchar(ModuloBD.qSS1.FieldByName('Caption').AsString))=0 then
                 begin

                  TButton(MainForm.Components[j]).Enabled:=True;
                 end;
             end;
          end;
      ModuloBD.qSS1.Next;
     end;
end;
procedure TFrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   BitBtn1.Click;
end;

Procedure TFrmLogin.CargaImagenCliente;
begin
 with ModuloBD.SS_Sistema do begin
   open;
   FrmLogin.LogoCliente.picture.assign(ModuloBD.SS_SistemaLogo);
   if (fileexists('logo.bmp')) then
        FrmLogin.LogoCliente.picture.loadfromfile('logo.bmp');

   close;
 end;
end;


procedure TFrmLogin.FormCreate(Sender: TObject);
var
    sinc_on : Integer;
    s:string;
begin
  LOGEO:=True;

  {Si el sincronizador está ejecutándose, no levanta el sistema}
  ModuloBD.qSS.Close;
  ModuloBD.qSS.sql.Clear;
  ModuloBD.qSS.SQL.Add('SELECT sincronizador,nombre FROM conf_sistema');
  ModuloBD.qSS.Open;

  sinc_on:=ModuloBD.qSS.fieldbyname('sincronizador').asInteger;
  LOCALETIQUETA:=ModuloBD.qSS.fieldbyname('nombre').AsString;
  if (sinc_on=1) then
  begin
    showmessage('No se puede abrir el BackOffice porque el sincronizador está activo.');
    Halt;
  end;

//USA LECTOR BIOMETRICO NUEVO MODELO
  s:='select valor,valor_str from parametro where codigo=161';
  PQueryADO(ModuloBD.qSS,s,'o','');
  try
    if ModuloBD.qSS.fieldbyname('valor').asinteger = 1 then begin
        USA_BIOMETRICO_NUEVO:=True;
        FLAG_BIOMETRICO:=True;
        RUTA_LECTOR:=ModuloBD.qSS.fieldbyname('valor_str').AsString;
        RUTA_LECTOR:=StringReplace(RUTA_LECTOR,'&','\',[rfReplaceAll]);
        RUTA_LECTOR:=RUTA_LECTOR+'LeeHuella.exe';
    end
    else begin
        USA_BIOMETRICO_NUEVO:=False;
        FLAG_BIOMETRICO:=False;
        RUTA_LECTOR:='';
    end;
  except
      USA_BIOMETRICO_NUEVO:=False;
  end;
//--------------------------------------------------------------------------------

CargaImagenCliente;

end;

procedure TFrmLogin.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin

    if (CanClose) and (Salir <> 2) then begin
         Application.Title:='METHODO S.A';
         ShowMessage('Favor, cierre el Sistema de Reportes de forma correcta.'+chr(13)
                      +'                         ¡¡Muchas Gracias!!');
         CanClose:=False;
     end;

end;

end.
