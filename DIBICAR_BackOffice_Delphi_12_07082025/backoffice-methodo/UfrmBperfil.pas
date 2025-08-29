unit UfrmBperfil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Db,  DmBD, Data.Win.ADODB;

type
  TFrmBperfil = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Borrar: TButton;
    Cancelar: TButton;
    DBLookupComboBox1: TDBLookupComboBox;
    DataSource1: TDataSource;
    Hola: TButton;
    Label7: TLabel;
    Edit4: TEdit;
    DBEdit3: TDBEdit;
    Label8: TLabel;
    tSSoperador: TADOTable;
    tSSoperadorID_OPERADOR: TAutoIncField;
    tSSoperadorID_PERFIL: TIntegerField;
    procedure CancelarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBperfil: TFrmBperfil;

implementation
uses UFrmMPerfil;
{$R *.DFM}


procedure TFrmBperfil.CancelarClick(Sender: TObject);
begin
frmMperfil.tSSperfil.Append;
frmMperfil.tSSperfilid_perfil.value:=strtoint(edit1.text);
frmMperfil.tSSperfilnombre.value:=edit2.text;
frmMperfil.tSSperfildescripcion.value:=edit3.text;
frmMperfil.tSSperfilnivel.value:=strtoint(edit4.text);
frmMperfil.tSSperfil.post;
close;
end;

procedure TFrmBperfil.BorrarClick(Sender: TObject);
begin
tSSoperador.first;
while (not tSSoperador.eof)do
  begin
  tSSoperador.edit;
  if (tSSoperadorid_perfil.value=strtoint(edit1.text))then
      tSSoperadorid_perfil.value:=strtoint(dbedit1.text);
  tSSoperador.next;
  end;
close;
end;

procedure TFrmBperfil.FormActivate(Sender: TObject);
begin
tSSoperador.open;
 tSSoperador.first;
while (not tSSoperador.eof)do
begin
 if tSSoperadorid_Perfil.value=strtoint(edit1.text) then
   begin
   GroupBox2.visible:=true;
   dbedit1.Visible:=true;
   dbedit2.visible:=true;
   dblookupCombobox1.visible:=true;
   label4.visible:=true;
   label5.visible:=true;
   label6.visible:=true;
   end;
 tSSoperador.Next;
end;
 tSSoperador.first;
end;

procedure TFrmBperfil.FormClose(Sender: TObject; var Action: TCloseAction);
begin
tSSoperador.close;
end;


procedure TFrmBperfil.HolaClick(Sender: TObject);
begin
Application.HelpJump('perfiles_de_operadores');
end;

end.
