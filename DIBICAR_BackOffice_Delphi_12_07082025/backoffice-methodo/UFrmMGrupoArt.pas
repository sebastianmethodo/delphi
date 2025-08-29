unit UFrmMGrupoArt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Sndkey32, Db,
   DBGrids, UFrmgrupart, UFrmBgrupart, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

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
    BtnSalir: TcxButton;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    Ayuda1: TMenuItem;
    tSSgrupart: TADOQuery;
    tSSgrupartID_GRUPO: TIntegerField;
    tSSgrupartNOMBRE: TWideStringField;
    tSSgrupartDESCRIPCION: TWideStringField;
    tSSgrupartID_GRUPOMAYOR: TIntegerField;
    tSSgrupartID_GMAYOR_ART: TIntegerField;
    tSSgrupartcodigo_softland: TWideStringField;
    tSSgrupartSUBIDA_CLOUD: TIntegerField;
    tSSgrupartELIMINADO: TIntegerField;
    procedure BtnSalirClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure Ayuda1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMGrupoArt: TFrmMGrupoArt;

implementation

uses UFrmIngArt, UFrmEArticulos, DmBD;

{$R *.DFM}

procedure TFrmMGrupoArt.BtnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmMGrupoArt.EditarClick(Sender: TObject);
begin

   if (frmEArticulos.visible) then begin

      frmEArticulos.id_grupo := FrmMGrupoArt.tSSgrupart.fieldbyname('id_grupo').asInteger;

      close;

      exit;

   end
   else
   if (frmArticulos.visible) then begin

      frmArticulos.id_grupo := FrmMGrupoArt.tSSgrupart.fieldbyname('id_grupo').asInteger;

      close;

      exit;

   end;

   Application.CreateForm(Tfrmgrupart, frmgrupart);
   frmgrupart.Caption := 'Editar Grupo Artículos';
   frmgrupart.Txt_MayorArt.Text := FrmMGrupoArt.tSSgrupartID_GRUPO.AsString;
   tSSgrupart.edit;
   frmgrupart.showmodal;

end;

procedure TFrmMGrupoArt.NuevoClick(Sender: TObject);
var
  max: integer;
begin
  max := 0;
  tSSgrupart.first;
  while (not tSSgrupart.eof) do
  begin
    if (tSSgrupartID_GRUPO.value > max) then
      max := tSSgrupartID_GRUPO.value;
    tSSgrupart.next;
  end;
  tSSgrupart.Append;
  tSSgrupartID_GRUPO.value := max + 1;
  Application.CreateForm(Tfrmgrupart, frmgrupart);
  frmgrupart.Caption := 'Agregar Grupo Artículos';
  if (frmArticulos.visible) or (frmEArticulos.visible) then
    frmgrupart.FormStyle := fsStayOnTop;

  frmgrupart.showmodal;
  frmgrupart.Destroy;
end;

procedure TFrmMGrupoArt.BorrarClick(Sender: TObject);
begin
  Application.CreateForm(Tfrmbgrupart, frmbgrupart);
  frmbgrupart.Edit1.Text := inttostr(tSSgrupartID_GRUPO.value);
  frmbgrupart.Edit2.Text := tSSgrupartNOMBRE.value;
  frmbgrupart.Edit3.Text := tSSgrupartDESCRIPCION.value;

  tSSgrupart.delete;
  frmbgrupart.GroupBox2.visible := false;
  frmbgrupart.dbedit1.visible := false;
  frmbgrupart.dbedit2.visible := false;
  frmbgrupart.dblookupCombobox1.visible := false;
  frmbgrupart.label4.visible := false;
  frmbgrupart.label5.visible := false;
  frmbgrupart.label6.visible := false;
  frmbgrupart.showmodal;
  frmbgrupart.Destroy;
end;

procedure TFrmMGrupoArt.EPatronChange(Sender: TObject);
var
   s : string;
begin

   s := 'select * from grupo_articulos WHERE nombre LIKE ''%' + Trim(EPatron.Text) + '%''';

   tSSgrupart.Close;
   tSSgrupart.SQL.Clear;
   tSSgrupart.SQL.Add(s);
   tSSgrupart.Open;

   DBGrid1.Refresh;

end;

procedure TFrmMGrupoArt.RadioButton1Click(Sender: TObject);
begin
  tSSgrupart.close;
  tSSgrupart.sql.Text := 'select * from grupo_articulos order by id_grupo';
  tSSgrupart.open;
end;

procedure TFrmMGrupoArt.RadioButton2Click(Sender: TObject);
begin
  tSSgrupart.close;
  tSSgrupart.sql.Text := 'select * from grupo_articulos order by Nombre';
  tSSgrupart.open;
end;

procedure TFrmMGrupoArt.FormShow(Sender: TObject);
begin
  tSSgrupart.open;
  if (frmArticulos.visible = True) then
  begin
    EPatron.Text := frmArticulos.Cbx_Grupo.Text;
    if (EPatron.Text <> '') then
    begin

      tSSgrupart.close;
      tSSgrupart.sql.Text := 'select * from grupo_articulos where Nombre=' + #39
        + EPatron.Text + '*' + #39;
      tSSgrupart.open;
    end;
    FrmMGrupoArt.DBGrid1.Refresh;
    FrmMGrupoArt.DBGrid1.SetFocus;
  end;
  if (frmEArticulos.visible = True) then
  begin
    EPatron.Text := frmEArticulos.Cbx_Grupo.Text;
    if (EPatron.Text <> '') then
    begin
      tSSgrupart.close;
      tSSgrupart.sql.Text := 'select * from grupo_articulos where Nombre=' + #39
        + EPatron.Text + '*' + #39;
      tSSgrupart.open;
    end;
    FrmMGrupoArt.DBGrid1.Refresh;
    FrmMGrupoArt.DBGrid1.SetFocus;
  end;

end;

procedure TFrmMGrupoArt.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
{
  if Key = chr(13) then
    FrmMGrupoArt.EditarClick(Sender);
}
end;

procedure TFrmMGrupoArt.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

end.
