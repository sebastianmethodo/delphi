unit UFrmMPerfil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db,
  DBGrids, UfrmEPerfil, Ufrmbperfil, sndkey32, Vcl.Imaging.pngimage,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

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
    NivelUsuario: TEdit;
    Image1: TImage;
    tSSperfil: TADOTable;
    tSSperfilID_PERFIL: TIntegerField;
    tSSperfilNOMBRE: TWideStringField;
    tSSperfilDESCRIPCION: TWideStringField;
    tSSperfilID_PANTALLA: TIntegerField;
    tSSperfilnivel: TIntegerField;
    tSSperfilsubida_cloud: TIntegerField;
    tSSperfilELIMINADO: TIntegerField;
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
    procedure Image1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMPerfil: TFrmMPerfil;

implementation

uses UFrmEspera, Main, DmBD;

{$R *.DFM}

procedure TFrmMPerfil.BtnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmMPerfil.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  tSSperfil.close;
end;

procedure TFrmMPerfil.Image1Click(Sender: TObject);
var
  s: String;
begin
  if MessageDlg('¿DESEA SINCRONIZAR PERFILES?', mtCustom, [mbYes, mbNo], 0) = mrNo
  then
  begin
    exit;
  end;
  s := 'Update perfil set subida_cloud=0';
  ModuloBD.qSS_QAct.close;
  ModuloBD.qSS_QAct.SQL.Clear;
  ModuloBD.qSS_QAct.SQL.Add(s);
  ModuloBD.qSS_QAct.ExecSQL;

  Application.Title := 'Aviso';
  ShowMessage('Actualización finalizada');

end;

procedure TFrmMPerfil.EditarClick(Sender: TObject);
begin
  Application.CreateForm(Tfrmeperfil, frmeperfil);
  Application.CreateForm(TFrmEspera, FrmEspera);
  frmeperfil.Caption := 'Editar Perfil';
  frmeperfil.NivelCreador.Text := NivelUsuario.Text;
  frmeperfil.TipoForm.Text := 'Edicion';
  frmeperfil.showmodal;
  frmeperfil.Destroy;
end;

procedure TFrmMPerfil.DataSource1DataChange(Sender: TObject; Field: TField);
begin
  DBGrid1.refresh;
end;

procedure TFrmMPerfil.NuevoClick(Sender: TObject);
var
  max: integer;
  s: string;
begin
  max := 0;
  tSSperfil.first;
  while (not tSSperfil.eof) do
  begin
    if (max < tSSperfilID_PERFIL.value) then
      max := tSSperfilID_PERFIL.value;
    tSSperfil.next;
  end;
  tSSperfil.Append;

  s := 'select max(id_perfil) as maximo from perfil';
  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.Clear;
  ModuloBD.qSS_Q1.SQL.Add(s);
  ModuloBD.qSS_Q1.Open;
  max := ModuloBD.qSS_Q1.fieldbyname('maximo').AsInteger + 1;
  tSSperfilID_PERFIL.value := max;
  Application.CreateForm(TFrmEspera, FrmEspera);
  Application.CreateForm(Tfrmeperfil, frmeperfil);
  frmeperfil.Caption := 'Agregar Perfil';
  frmeperfil.Nivel.Text := NivelUsuario.Text;
  frmeperfil.NivelCreador.Text := NivelUsuario.Text;
  frmeperfil.TipoForm.Text := 'Nuevo';
  frmeperfil.showmodal;
  frmeperfil.Destroy;
end;

procedure TFrmMPerfil.BorrarClick(Sender: TObject);
begin
  Application.CreateForm(Tfrmbperfil, frmbperfil);
  frmbperfil.Edit1.Text := inttostr(tSSperfilID_PERFIL.value);
  frmbperfil.Edit2.Text := tSSperfilNOMBRE.value;
  frmbperfil.Edit3.Text := tSSperfilDESCRIPCION.value;
  frmbperfil.Edit4.Text := inttostr(tSSperfilnivel.value);

  tSSperfil.edit;
  tSSperfil.Delete;
  frmbperfil.GroupBox2.visible := false;
  frmbperfil.dbedit1.visible := false;
  frmbperfil.dbedit2.visible := false;
  frmbperfil.dbedit3.visible := false;
  frmbperfil.dblookupCombobox1.visible := false;
  frmbperfil.label4.visible := false;
  frmbperfil.label5.visible := false;
  frmbperfil.label6.visible := false;
  frmbperfil.label6.visible := false;

  frmbperfil.showmodal;
  frmbperfil.Destroy;
end;

procedure TFrmMPerfil.EPatronExit(Sender: TObject);
begin
  tSSperfil.Filter := 'Nombre=' + chr(39) + EPatron.Text + '*' + chr(39);
  tSSperfil.Filtered := true;
  if (tSSperfil.eof) then
  begin
    tSSperfil.Filtered := false;
    EPatron.Text := '';
  end;
end;

procedure TFrmMPerfil.RadioButton1Click(Sender: TObject);
begin
  tSSperfil.IndexFieldNames := 'id_perfil';
end;

procedure TFrmMPerfil.RadioButton2Click(Sender: TObject);
begin
  tSSperfil.IndexFieldNames := 'nombre';
end;

procedure TFrmMPerfil.FormActivate(Sender: TObject);
var
  s: string;
  Nivel, NivelAEditar: integer;
begin
  s := 'select a.id_perfil, b.nivel from operador a, perfil b ' +
    ' where a.id_perfil = b.id_perfil and Upper(a.login) = ''' +
    UpperCase(mainform.login) + '''';
  ModuloBD.qSS_Q2.close;
  ModuloBD.qSS_Q2.SQL.Clear;
  ModuloBD.qSS_Q2.SQL.Add(s);
  ModuloBD.qSS_Q2.Open;
  Nivel := ModuloBD.qSS_Q2.fieldbyname('nivel').AsInteger;
  NivelUsuario.Text := inttostr(Nivel);

  tSSperfil.Filter := 'nivel >= ' + inttostr(Nivel);
  tSSperfil.Filtered := true;
  tSSperfil.Open;
end;

procedure TFrmMPerfil.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.SetFocus;

end;

procedure TFrmMPerfil.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = chr(13)) then
    FrmMPerfil.EditarClick(Sender);
end;

procedure TFrmMPerfil.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

end.
