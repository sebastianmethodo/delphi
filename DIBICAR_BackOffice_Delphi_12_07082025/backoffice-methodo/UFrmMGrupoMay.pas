unit UFrmMGrupoMay;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids,Sndkey32, Db, DBGrids, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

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
    tSSgrupmay: TADOQuery;
    tSSgrupmayID_GRUPOMAYOR: TIntegerField;
    tSSgrupmaynombre: TWideStringField;
    tSSgrupmayDESCRIPCION: TWideStringField;
    tSSgrupmaypOrden: TIntegerField;
    tSSgrupmaysubida_cloud: TIntegerField;
    tSSgrupmayELIMINADO: TIntegerField;
    tSSgrupmayID_COMISION: TStringField;
    tSSgrupmayCENTRALIZADO: TIntegerField;
    tSSgrupmayACTIVO: TIntegerField;
    procedure BtnSalirClick(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditarClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMGrupoMay: TFrmMGrupoMay;

implementation

uses DmBD, Shared, UFrmgrupoMay, UFrmBgrupoMay;


{$R *.DFM}

procedure TFrmMGrupoMay.BtnSalirClick(Sender: TObject);
begin
close;
end;

procedure TFrmMGrupoMay.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
   DBGrid1.SetFocus;

end;


procedure TFrmMGrupoMay.EditarClick(Sender: TObject);
begin

   Application.CreateForm(Tfrmgrupmay,frmgrupmay);

   frmgrupmay.Caption := 'Editar Grupo Mayor';

   frmgrupmay.Edicion := True;

   frmgrupmay.txt_IdGrupoMayor.Text := tSSgrupmayID_GRUPOMAYOR.AsString;
   frmgrupmay.txt_Nombre.Text       := tSSgrupmaynombre.AsString;
   frmgrupmay.txt_Descripcion.Text  := tSSgrupmayDESCRIPCION.AsString;

   if   tSSgrupmayACTIVO.AsInteger = 1
   then frmgrupmay.chk_activo.Checked := True
   else frmgrupmay.chk_activo.Checked := False;

   Frmgrupmay.showmodal;

   Frmgrupmay.Destroy;

end;

procedure TFrmMGrupoMay.NuevoClick(Sender: TObject);
var

   max : integer;
   s : string;

begin

   max := 0;

   s := 'select MAX(id_grupomayor) as maximo from grupomayor';

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   Application.CreateForm(Tfrmgrupmay,frmgrupmay);

   frmgrupmay.Caption := 'Agregar Grupo Mayor';

   frmgrupmay.txt_IdGrupoMayor.Text := IntToStr(ModuloBD.qSS.FieldByName('maximo').AsInteger + 1);
   frmgrupmay.txt_Nombre.Text       := '';
   frmgrupmay.txt_Descripcion.Text  := '';

   frmgrupmay.Edicion := False;

   frmgrupmay.ShowModal;

   Frmgrupmay.Destroy;

end;

procedure TFrmMGrupoMay.EPatronExit(Sender: TObject);
var
   s : string;
begin

   s := 'select * from grupomayor WHERE nombre LIKE ''%' + Trim(EPatron.Text) + '%''';

   tSSgrupmay.Close;
   tSSgrupmay.SQL.Clear;
   tSSgrupmay.SQL.Add(s);
   tSSgrupmay.Open;

   DBGrid1.Refresh;

end;

procedure TFrmMGrupoMay.FormActivate(Sender: TObject);
begin

   tSSgrupmay.open;

end;

procedure TFrmMGrupoMay.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin

   if key=chr(13) then FrmMGrupoMay.EditarClick(Sender);

end;

end.
