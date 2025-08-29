unit UFrmCashDro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls,
  Data.DB, Vcl.Buttons, Vcl.ExtCtrls, DmBD, shared, Data.Win.ADODB, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmCashDro = class(TForm)
    GroupBox1: TGroupBox;
    DB_Cash: TDBGrid;
    DataCash: TDataSource;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    Panel2: TPanel;
    Txt_PC: TEdit;
    Txt_IP: TEdit;
    Txt_codigo: TEdit;
    Txt_App: TEdit;
    Código: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Button1: TcxButton;
    Button2: TcxButton;
    Txt_accion: TEdit;
    qSS_QCash: TADOQuery;
    qSS_QCashid: TAutoIncField;
    qSS_QCashNOMBRE_PC: TWideStringField;
    qSS_QCashIP_CASHDRO: TWideStringField;
    qSS_QCashNOMBRE_APP: TWideStringField;
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Txt_IPKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_PCKeyPress(Sender: TObject; var Key: Char);
    procedure EditarClick(Sender: TObject);
    procedure DB_CashDblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCashDro: TFrmCashDro;

implementation

{$R *.dfm}

procedure TFrmCashDro.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmCashDro.Button1Click(Sender: TObject);
var
Cadena,s:String;
numero, i : integer;
begin

if Txt_PC.Text='' then
begin
    ShowMessage('Nombre EQUIPO NO ES VALIDO');
    Txt_PC.SetFocus;
    Exit;
end;

if Txt_App.Text='' then
begin
    ShowMessage('APP NO ES VALIDO');
    Txt_PC.SetFocus;
    Exit;
end;

if Txt_codigo.Text='' then
begin
  ShowMessage('Existe un error al asignar un código'
       +chr(13)+'Favor Comuniquese con soporte');
 Panel2.Visible:=False;
 Panel2.SendToBack;
 Exit;
end;

 cadena:=Txt_IP.Text;
 numero := 0;
  for i := 1 to length(cadena) do
    if cadena[i] = '.' then
      inc(numero);

if numero<3 then
  begin
    ShowMessage('LA DIRECCION IP NO ES VÁLIDA');
    Txt_IP.SetFocus;
    Exit;
  end;


s:='select ip_cashdro from cajas_cashdro where id<>'+Txt_codigo.Text+' and  nombre_pc='''+Txt_PC.Text+'''';
ModuloBD.qSS_QUpdate.Close;
ModuloBD.qSS_QUpdate.SQL.Clear;
ModuloBD.qSS_QUpdate.SQL.Add(s);
ModuloBD.qSS_QUpdate.Open;

if Not ModuloBD.qSS_QUpdate.Eof then
begin
    if MessageDlg('EL EQUIPO YA SE ENCUENTRA ASIGANADO'+#13
                +'A LA MAQUINA '+ModuloBD.qSS_QUpdate.fieldbyname('IP_CASHDRO').AsString+#13
                +'PODRIA PRESENTAR ERRORES DE LECTURA'+#13+#13+'¿DESEA CONTINUAR?',mtCustom, [mbYes, mbNo], 0) = mrNo then
        begin
       Txt_PC.SetFocus;
       exit;
     end;
end;

s:='select nombre_pc from cajas_cashdro where id<>'+Txt_codigo.Text+' and id='''+Txt_IP.Text+'''';
ModuloBD.qSS_QUpdate.Close;
ModuloBD.qSS_QUpdate.SQL.Clear;
ModuloBD.qSS_QUpdate.SQL.Add(s);
ModuloBD.qSS_QUpdate.Open;

if Not ModuloBD.qSS_QUpdate.Eof then
begin
    if MessageDlg('LA MAQUINA YA SE ENCUENTRA ASIGANADA'+#13
                +'A LA CAJA '+ModuloBD.qSS_QUpdate.fieldbyname('nombre_pc').AsString+#13
                +'PODRIA PRESENTAR ERRORES DE LECTURA'+#13+#13+'¿DESEA CONTINUAR?',mtCustom, [mbYes, mbNo], 0) = mrNo then
        begin
       Txt_IP.SetFocus;
       exit;
     end;
end;

if Txt_accion.Text='N' then
  s:='Insert into cajas_cashdro (nombre_pc,ip_cashdro,nombre_app) '
    +'values ('''+UpperCase(Txt_PC.text)+''','''+Txt_IP.text+''','''+Txt_App.Text+'.exe'')'
 Else
  s:='Update cajas_cashdro set nombre_pc='''+UpperCase(Txt_PC.Text)
    +''',ip_cashdro='''+Txt_IP.Text+''',nombre_app='''+Txt_App.Text+'.exe'' '
    +'Where id='''+Txt_codigo.Text+'''';

 ShowMessage('Datos actualizados');

ModuloBD.qSS_QUpdate.Close;
ModuloBD.qSS_QUpdate.SQL.Clear;
ModuloBD.qSS_QUpdate.SQL.Add(s);
ModuloBD.qSS_QUpdate.ExecSQL;

Panel2.Visible:=False;
Panel2.SendToBack;

qSS_QCash.Close;
qSS_QCash.Open;

end;

procedure TFrmCashDro.Button2Click(Sender: TObject);
begin
Panel2.Visible:=False;
Panel2.SendToBack;
end;

procedure TFrmCashDro.DB_CashDblClick(Sender: TObject);
begin
Editar.Click;
end;

procedure TFrmCashDro.EditarClick(Sender: TObject);
begin
if NOT qSS_QCash.eof then
begin
   Txt_codigo.Text:=DB_Cash.Fields[0].AsString;
   Txt_PC.Text:=DB_Cash.Fields[1].AsString;
   Txt_IP.Text:=DB_Cash.Fields[2].AsString;
   Txt_App.Text:=DB_Cash.Fields[3].AsString;
   Txt_accion.text:='E';
   Panel2.Visible:=True;
   Panel2.BringToFront;
end;

end;

procedure TFrmCashDro.Txt_PCKeyPress(Sender: TObject; var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),'_','-','A'..'Z','a'..'z','.']) then
          key:=chr(0);
end;

procedure TFrmCashDro.Txt_IPKeyPress(Sender: TObject; var Key: Char);
begin
   If not (key in ['0'..'9','.',chr(8)]) then
          key:=chr(0);
end;

procedure TFrmCashDro.NuevoClick(Sender: TObject);
Var
s:String;
begin
Txt_PC.Text:='';
Txt_IP.Text:='';
Txt_App.Text:='';

s:='select Max(id) as codigo from  cajas_cashdro';
 ModuloBD.qSS_QUpdate.Close;
 ModuloBD.qSS_QUpdate.SQL.Clear;
 ModuloBD.qSS_QUpdate.SQL.Add(s);
 ModuloBD.qSS_QUpdate.Open;

if ModuloBD.qSS_QUpdate.Eof then
  begin
    Txt_codigo.Text:='1';
  end
 Else
  begin
    Txt_codigo.Text:=IntToStr(ModuloBD.qSS_QUpdate.FieldByName('codigo').AsInteger+1);
  end;
Txt_accion.text:='N';
Panel2.Visible:=True;
Panel2.BringToFront;

end;

end.
