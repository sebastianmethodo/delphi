unit UFrmMGrupoArt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids,Sndkey32, Db,
  DBTables, DBGrids, UFrmgrupart, UFrmBgrupart;

type
  TFrmMGrupoArt = class(TForm)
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
    grupart: TTable;
    DataSource1: TDataSource;
    grupartId_grupo: TIntegerField;
    grupartNombre: TStringField;
    grupartDescripcion: TStringField;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    Ayuda1: TMenuItem;
    grupartId_grupoMayor: TIntegerField;
    grupartid_gMayor_Art: TIntegerField;
    procedure BtnSalirClick(Sender: TObject);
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
  FrmMGrupoArt: TFrmMGrupoArt;

implementation

uses UFrmIngArt, UFrmEArticulos;


{$R *.DFM}

procedure TFrmMGrupoArt.BtnSalirClick(Sender: TObject);
begin
close;
end;

procedure TFrmMGrupoArt.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
   DBGrid1.SetFocus;

end;


procedure TFrmMGrupoArt.EditarClick(Sender: TObject);
begin
  if (frmEArticulos.visible) then begin
    FrmEArticulos.id_grupo:=FrmMgrupoart.grupart.fieldbyname('id_grupo').asInteger;
    close;
    exit;
  end
  else

  if (frmArticulos.visible) then begin
    FrmArticulos.id_grupo:=FrmMgrupoart.grupart.fieldbyname('id_grupo').asInteger;
    close;
    exit;
  end;

  Application.CreateForm(Tfrmgrupart,frmgrupart);
  frmgrupart.Caption:='Editar Grupo Artículos';
  frmgrupart.Txt_MayorArt.Text:=FrmMgrupoart.grupartId_Gmayor_Art.AsString;
  grupart.edit;
  Frmgrupart.showmodal;
end;

procedure TFrmMGrupoArt.NuevoClick(Sender: TObject);
var
  max:integer;
begin
  max:=0;
  grupart.first;
  while (not grupart.eof)do begin
        if (grupartid_grupo.value>max) then max:=grupartid_grupo.value;
        grupart.next;
  end;
  grupart.Append;
  grupartid_grupo.value:=max+1;
  Application.CreateForm(Tfrmgrupart,frmgrupart);
  frmgrupart.Caption:='Agregar Grupo Artículos';
  if (FrmArticulos.Visible) or (FrmEArticulos.Visible) then
      FrmGrupArt.FormStyle:=fsStayOnTop;

  frmgrupart.ShowModal;
  frmgrupart.Destroy;
end;

procedure TFrmMGrupoArt.BorrarClick(Sender: TObject);
begin
Application.CreateForm(Tfrmbgrupart,frmbgrupart);
frmbgrupart.Edit1.text:=inttostr(grupartid_grupo.value);
frmbgrupart.Edit2.text:=grupartnombre.value;
frmbgrupart.Edit3.text:=grupartdescripcion.value;
grupart.delete;
frmbgrupart.GroupBox2.visible:=false;
frmbgrupart.dbedit1.Visible:=false;
frmbgrupart.dbedit2.visible:=false;
frmbgrupart.dblookupCombobox1.visible:=false;
frmbgrupart.label4.visible:=false;
frmbgrupart.label5.visible:=false;
frmbgrupart.label6.visible:=false;
frmbgrupart.showmodal;
frmbgrupart.Destroy;
end;

procedure TFrmMGrupoArt.EPatronExit(Sender: TObject);
begin
grupart.Filter:='Nombre='+chr(39)+Epatron.Text+'*'+chr(39);
grupart.Filtered:=true;
if (grupart.eof) then
  begin
  Grupart.Filtered:=false;
  epatron.text:='';
  end;
end;

procedure TFrmMGrupoArt.RadioButton1Click(Sender: TObject);
begin
grupart.IndexFieldNames:='id_grupo';
end;

procedure TFrmMGrupoArt.RadioButton2Click(Sender: TObject);
begin
grupart.IndexFieldNames:='Nombre';
end;


procedure TFrmMGrupoArt.FormActivate(Sender: TObject);
begin
  grupart.open;
  if (FrmArticulos.Visible = True) then
    begin
       EPatron.text:=FrmArticulos.Cbx_Grupo.Text;
       if (EPatron.text <> '')  then
         begin
           grupart.Filter:='Nombre='+#39+EPatron.text+'*'+#39;
           grupart.Filtered:=True;
         end;
       FrmMGrupoArt.DBGrid1.Refresh;
       FrmMGrupoArt.DBGrid1.setfocus;
    end;
  if (FrmEArticulos.Visible = True) then
    begin
       EPatron.text:=FrmEArticulos.Cbx_Grupo.Text;
       if (EPatron.text <> '')  then
         begin
           grupart.Filter:='Nombre='+#39+EPatron.text+'*'+#39;
           grupart.Filtered:=True;
         end;
       FrmMGrupoArt.DBGrid1.Refresh;
       FrmMGrupoArt.DBGrid1.setfocus;
    end;
end;

procedure TFrmMGrupoArt.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
if key=chr(13) then FrmMGrupoArt.EditarClick(sender);
end;

procedure TFrmMGrupoArt.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

end.
