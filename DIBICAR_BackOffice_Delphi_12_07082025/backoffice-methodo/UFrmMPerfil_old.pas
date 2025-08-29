unit UFrmMPerfil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db,
  DBTables, DBGrids, UfrmEPerfil, Ufrmbperfil,sndkey32;

type
  TFrmMPerfil = class(TForm)
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    Panel1: TPanel;
    BtnSalir: TBitBtn;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    Borrar: TBitBtn;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    perfil: TTable;
    perfilID_Perfil: TIntegerField;
    perfilNombre: TStringField;
    perfilDescripcion: TStringField;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    Ayuda1: TMenuItem;
    perfilID_Pantalla: TIntegerField;
    perfilNIVEL: TIntegerField;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EditarClick(Sender: TObject);
    procedure DataSource1DataChange(Sender: TObject; Field: TField);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure Ayuda1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMPerfil: TFrmMPerfil;

implementation

uses UFrmEspera;


{$R *.DFM}

procedure TFrmMPerfil.BtnSalirClick(Sender: TObject);
begin
close;
end;

procedure TFrmMPerfil.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
perfil.close;
end;

procedure TFrmMPerfil.EditarClick(Sender: TObject);
begin
Application.CreateForm(Tfrmeperfil,frmeperfil);
Application.CreateForm(TFrmEspera, FrmEspera);
frmeperfil.Caption:='Editar Perfil';
FrmEperfil.showmodal;
FrmEperfil.Destroy;
end;

procedure TFrmMPerfil.DataSource1DataChange(Sender: TObject;
  Field: TField);
begin
dbgrid1.refresh;
end;

procedure TFrmMPerfil.NuevoClick(Sender: TObject);
var
max:integer;
begin
max:=0;
perfil.first;
  while(not perfil.eof)do
    begin
    if (max<perfilid_perfil.value)then max:=perfilid_perfil.value;
    perfil.next;
    end;
perfil.Append;
perfilid_perfil.value:=max+1;
Application.CreateForm(TFrmEspera, FrmEspera);
Application.CreateForm(Tfrmeperfil,frmeperfil);
frmeperfil.Caption:='Agregar Perfil';
frmeperfil.Nivel.text:='1';
frmeperfil.showmodal;
frmeperfil.Destroy;
end;


procedure TFrmMPerfil.BorrarClick(Sender: TObject);
begin
Application.CreateForm(Tfrmbperfil,frmbperfil);
frmbperfil.Edit1.Text:=inttostr(perfilid_perfil.value);
frmbperfil.Edit2.Text:=perfilnombre.value;
frmbperfil.Edit3.Text:=perfildescripcion.value;
frmbperfil.Edit4.Text:=IntToStr(perfilnivel.value);

perfil.edit;
perfil.Delete;
frmbperfil.GroupBox2.visible:=false;
frmbperfil.dbedit1.Visible:=false;
frmbperfil.dbedit2.visible:=false;
frmbperfil.dbedit3.visible:=false;
frmbperfil.dblookupCombobox1.visible:=false;
frmbperfil.label4.visible:=false;
frmbperfil.label5.visible:=false;
frmbperfil.label6.visible:=false;
frmbperfil.label6.visible:=false;

frmBperfil.showmodal;
frmBperfil.Destroy;
end;

procedure TFrmMPerfil.EPatronExit(Sender: TObject);
begin
perfil.Filter:='Nombre='+chr(39)+Epatron.Text+'*'+chr(39);
perfil.Filtered:=true;
if (perfil.eof) then
  begin
  perfil.Filtered:=false;
  epatron.text:='';
  end;
end;

procedure TFrmMPerfil.RadioButton1Click(Sender: TObject);
begin
perfil.IndexFieldNames:='id_perfil';
end;

procedure TFrmMPerfil.RadioButton2Click(Sender: TObject);
begin
perfil.IndexFieldNames:='nombre';
end;


procedure TFrmMPerfil.FormActivate(Sender: TObject);
begin
perfil.open;
end;

procedure TFrmMPerfil.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
   DBGrid1.SetFocus;

end;

procedure TFrmMPerfil.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
if (key=chr(13)) then FrmMPerfil.EditarClick(Sender);
end;

procedure TFrmMPerfil.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

end.
