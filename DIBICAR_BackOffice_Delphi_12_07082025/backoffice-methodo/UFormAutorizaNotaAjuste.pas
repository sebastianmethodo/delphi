unit UFormAutorizaNotaAjuste;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Data.Win.ADODB;

type
  TFormAutorizaNotaAjuste = class(TForm)
    Label3: TLabel;
    usuario_autoriza: TEdit;
    Label10: TLabel;
    pass_autoriza: TEdit;
    Btn_autoriza: TButton;
    Btn_Cancel: TButton;
    Query3: TADOQuery;
    procedure Btn_CancelClick(Sender: TObject);
    procedure Btn_autorizaClick(Sender: TObject);
  private
    Faut: string;
    Fidoperadroaut: string;
    procedure Setaut(const Value: string);
    procedure Setidoperadroaut(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property aut: string read Faut write Setaut;
    property idoperadroaut: string read Fidoperadroaut write Setidoperadroaut;
  end;

var
  FormAutorizaNotaAjuste: TFormAutorizaNotaAjuste;

implementation

{$R *.dfm}

uses DmBD, Shared, Main;

procedure TFormAutorizaNotaAjuste.Btn_autorizaClick(Sender: TObject);
var
  id_perfil, id_operadorau, s, NombreLog: String;
  json: TextFile;

begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' +
    DateTimeToStr(date) + '.txt';
  AssignFile(json, NombreLog);
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);

  Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));

  if usuario_autoriza.Text = '' then
  begin
    showmessage('El operador no es valido');
    CloseFile(json);
    exit;
  end;

  if pass_autoriza.Text = '' then
  begin
    showmessage('Clave incorrecta');
    CloseFile(json);
    exit;
  end;

  s := 'select id_operador,id_perfil from operador where login=' +
    QuotedStr(usuario_autoriza.Text) + ' and clave=' +
    QuotedStr(pass_autoriza.Text);
  Query3.Close;
  Query3.SQL.Clear;
  Query3.SQL.Add(s);
  Query3.Open;

  id_operadorau := Query3.FieldByName('id_operador').AsString;
  id_perfil := Query3.FieldByName('id_perfil').AsString;

  idoperadroaut := id_operadorau;

  if (id_operadorau = '') or (id_perfil = '') then
  begin
    showmessage('Error con el operador');
    pass_autoriza.Text := '';
    CloseFile(json);
    exit;
  end;

  { s := ' select pp.id_privilegio as privilegio,pf.ID_PERFIL as perfil from perfil_privilegio pp, perfil pf'
    + ' where pf.DESCRIPCION=' + QuotedStr('Autoriza Nota Pedido Interna') +
    ' and pp.id_perfil=pf.id_perfil and ' + 'pf.id_perfil=' + id_perfil +
    ' or pp.ID_PRIVILEGIO=298 and pp.id_perfil=pf.id_perfil and pf.id_perfil=' +
    id_perfil; }

  s := ' select id_privilegio from perfil_privilegio pp where pp.id_perfil=' +
    id_perfil + ' and pp.ID_PRIVILEGIO=298';
  Query3.Close;
  Query3.SQL.Clear;
  Query3.SQL.Add(s);
  Query3.Open;

  if not Query3.Eof then
  begin
    // autoriza_Nota := True;
    // showmessage('Se Autorizo nota de Ajuste, correctamente');
    Writeln(json, 'El operador "' + mainform.login +
      '". Cuenta con Autorizacion para nota de Ajuste');
    CloseFile(json);
    aut := '';
    // FrmSolicituPedido.Estado.caption := 'Autorizada';
    // FrmSolicituPedido.Estado.Invalidate;
    // sprocesar.Click;
    // if Cancelar = True then
    /// exit;
    aut := 'SI';
  end
  else
  begin
    showmessage
      ('El operador no tienen privilegio para la autorizacion de Nota de Ajuste');
    usuario_autoriza.Text := '';
    pass_autoriza.Text := '';
    // sprocesar.Enabled := False;
    Writeln(json, 'El operador "' + mainform.login +
      '", no cuenta con Autorizacion para nota de Ajuste');
    id_operadorau := '';
    // Estado.caption := 'Pendiente';
    CloseFile(json);
    exit;
  end;
  // Imprimir(npedido.Text);
  // GeneroAdjunto(npedido.Text);

  usuario_autoriza.Text := '';
  pass_autoriza.Text := '';
  Close;
end;

procedure TFormAutorizaNotaAjuste.Btn_CancelClick(Sender: TObject);
begin
  Close;
end;

procedure TFormAutorizaNotaAjuste.Setaut(const Value: string);
begin
  Faut := Value;
end;

procedure TFormAutorizaNotaAjuste.Setidoperadroaut(const Value: string);
begin
  Fidoperadroaut := Value;
end;

end.
