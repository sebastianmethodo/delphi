unit UFrmMGrupoMay;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids,Sndkey32, Db,
  DBTables, DBGrids, UFrmgrupoMay, UFrmBgrupoMay;

type
  TFrmMGrupoMay = class(TForm)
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
    grupmay: TTable;
    DataSource1: TDataSource;
    grupmayId_GrupoMayor: TIntegerField;
    grupmayNombre: TStringField;
    grupmayDescripcion: TStringField;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    Ayuda1: TMenuItem;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditarClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure Ayuda1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMGrupoMay: TFrmMGrupoMay;

implementation


{$R *.DFM}

procedure TFrmMGrupoMay.BtnSalirClick(Sender: TObject);
begin
close;
end;

procedure TFrmMGrupoMay.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
grupmay.Close;
end;

procedure TFrmMGrupoMay.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
   DBGrid1.SetFocus;

end;


procedure TFrmMGrupoMay.EditarClick(Sender: TObject);
begin
if grupmayId_GrupoMayor.Value = 0 then
     showmessage('Grupo de sistema')
else
begin
Application.CreateForm(Tfrmgrupmay,frmgrupmay);
frmgrupmay.Caption:='Editar Grupo Mayor';
Frmgrupmay.showmodal;
Frmgrupmay.Destroy;
end;
end;

procedure TFrmMGrupoMay.NuevoClick(Sender: TObject);
var
max:integer;
begin
max:=0;
grupmay.first;
while (not grupmay.eof)do
  begin
  if (grupmayid_grupomayor.value>max) then max:=grupmayid_grupomayor.value;
  grupmay.next;
  end;
grupmay.Append;
grupmayid_grupomayor.value:=max+1;
Application.CreateForm(Tfrmgrupmay,frmgrupmay);
frmgrupmay.Caption:='Agregar Grupo Mayor';
frmgrupmay.ShowModal;
Frmgrupmay.Destroy;
end;

procedure TFrmMGrupoMay.BorrarClick(Sender: TObject);
begin
Application.CreateForm(Tfrmbgrupmay,frmbgrupmay);
frmbgrupmay.Edit1.text:=inttostr(grupmayid_grupomayor.value);
if frmbgrupmay.Edit1.text<>'0' then
begin
     frmbgrupmay.Edit2.text:=grupmaynombre.value;
     frmbgrupmay.Edit3.text:=grupmaydescripcion.value;
     grupmay.delete;
     frmbgrupmay.GroupBox2.visible:=false;
     frmbgrupmay.dbedit1.Visible:=false;
     frmbgrupmay.dbedit2.visible:=false;
     frmbgrupmay.dblookupCombobox1.visible:=false;
     frmbgrupmay.label4.visible:=false;
     frmbgrupmay.label5.visible:=false;
     frmbgrupmay.label6.visible:=false;
     frmbgrupmay.showmodal;
end else
MessageDlg('Este Grupo Pertenece al Sistema!!!',mtwarning,[mbok],0);
frmbgrupmay.Destroy;
end;

procedure TFrmMGrupoMay.EPatronExit(Sender: TObject);
begin
grupmay.Filter:='Nombre='+chr(39)+Epatron.Text+'*'+chr(39);
grupmay.Filtered:=true;
if (grupmay.eof) then
  begin
  Grupmay.Filtered:=false;
  epatron.text:='';
  end;
end;

procedure TFrmMGrupoMay.RadioButton1Click(Sender: TObject);
begin
grupmay.IndexFieldNames:='id_grupomayor';
end;

procedure TFrmMGrupoMay.RadioButton2Click(Sender: TObject);
begin
grupmay.IndexFieldNames:='Nombre';
end;


procedure TFrmMGrupoMay.FormActivate(Sender: TObject);
begin
grupmay.open;
end;

procedure TFrmMGrupoMay.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
if key=chr(13) then FrmMGrupoMay.EditarClick(Sender);
end;

procedure TFrmMGrupoMay.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

end.
