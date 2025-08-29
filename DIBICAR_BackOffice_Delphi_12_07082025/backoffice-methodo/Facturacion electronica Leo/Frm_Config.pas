unit Frm_Config;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBCtrls, Buttons, Grids, DBGrids, jpeg,
  ExtCtrls, DmBD, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFRMconfiguracion = class(TForm)
    cbocajas: TDBLookupComboBox;
    DataSource1: TDataSource;
    Label1: TLabel;
    cbohora: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    Edit1: TEdit;
    BitBtn1: TcxButton;
    DataSource2: TDataSource;
    DBGrid1: TDBGrid;
    Label4: TLabel;
    VOLVER: TcxButton;
    Image1: TImage;
    GroupBox1: TGroupBox;
    Button1: TcxButton;
    Label5: TLabel;
    Edit2: TEdit;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    qSS_Query1: TADOQuery;
    qSS_Query3: TADOQuery;
    procedure FormActivate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure VOLVERClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMconfiguracion: TFRMconfiguracion;

implementation

{$R *.dfm}

function GetPCName: string;
var
  Buffer: array[0..MAX_COMPUTERNAME_LENGTH] of Char;
  Size: Cardinal;
begin
  FillChar(Buffer,Sizeof(Buffer),0);
  Size:= Sizeof(Buffer);
  if GetComputerName(Buffer,Size) then
    Result:= String(PChar(@Buffer))
  else
    Result:= '';
end;

procedure TFRMconfiguracion.FormActivate(Sender: TObject);
begin
edit1.Text:=GetPCName;
end;

procedure TFRMconfiguracion.BitBtn1Click(Sender: TObject);
VAR
s:string;
hora:string;
begin
if(cbohora.ItemIndex < 0) or (cbocajas.KeyValue < 0 ) then
begin
showmessage('FALTAN DATOS!!');
exit;
end;
s:='select * from hora_envio';
  ModuloBD.qSS_Query2.Close;
  ModuloBD.qSS_Query2.SQL.Clear;
  ModuloBD.qSS_Query2.SQL.Add(s);
  ModuloBD.qSS_Query2.Open;

while ModuloBD.qSS_query2.Eof = false do
begin
if (cbohora.Text = ModuloBD.qSS_query2.FieldByName('hora').AsString) and (cbocajas.KeyValue = ModuloBD.qSS_query2.FieldByName('id_facturacion').AsInteger ) then
begin
showmessage('LA HORA DE ENVÍO YA ESTA CONFIGURADA EN LA CAJA SELECCIONADA !');
exit;
end;
ModuloBD.qSS_query2.Next;
end;

s:='insert into hora_envio(id_facturacion, hora, carpeta) value('
+''+inttostr(cbocajas.KeyValue)+', '
+''''+cbohora.Text+''', '
+''''+cbocajas.Text+''');';
  ModuloBD.qSS_Query2.Close;
  ModuloBD.qSS_Query2.SQL.Clear;
  ModuloBD.qSS_Query2.SQL.Add(s);
  ModuloBD.qSS_Query2.ExecSQL;

qSS_query3.Active:=false;
qSS_query3.Active:=true;
  end;

procedure TFRMconfiguracion.CheckBox1Click(Sender: TObject);
begin
if(checkbox1.Checked = true)then
begin
checkbox2.Checked:= false;
end;
end;

procedure TFRMconfiguracion.CheckBox2Click(Sender: TObject);
begin
if(checkbox2.Checked = true)then
begin
checkbox1.Checked:= false;
end;
end;

procedure TFRMconfiguracion.Button1Click(Sender: TObject);
var s:string;
begin
if (checkbox1.Checked = true)then
begin
  if (cbohora.ItemIndex < 0) or (edit1.Text = '') then
  begin
  showmessage('Debe ingresar todos los datos!');
  exit;
end;
s:='UPDATE hora_envio SET hora = '''+cbohora.Text+''' where id_envio = '+edit2.Text;
ModuloBD.qSS_query2.Close;
ModuloBD.qSS_query2.SQL.Clear;
ModuloBD.qSS_query2.SQL.Add(s);
ModuloBD.qSS_query2.ExecSQL;
end;
if (checkbox2.Checked = true)then
begin
  if (edit1.Text = '') then
  begin
  showmessage('Debe ingresar todos los datos!');
  exit;
end;

s:='delete from hora_envio where id_envio = '+edit2.Text;
ModuloBD.qSS_query2.Close;
ModuloBD.qSS_query2.SQL.Clear;
ModuloBD.qSS_query2.SQL.Add(s);
ModuloBD.qSS_query2.ExecSQL;
end;
qSS_query3.Active:=false;
qSS_query3.Active:=true;
edit2.Text:='';
checkbox1.Checked:=false;
checkbox2.Checked:=false;
end;

procedure TFRMconfiguracion.VOLVERClick(Sender: TObject);
begin
   Close;
end;

end.
