unit UFrmMenuComidaChina;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMenuComidaChina = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    marca: TEdit;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    RBNombre: TRadioButton;
    RBCodigo: TRadioButton;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    db_MenuChino: TDBGrid;
    DMenuChino: TDataSource;
    chk_inactivos: TCheckBox;
    qSS_QMenuChino: TADOQuery;
    qSS_QMenuChinoID_MENUESPECIAL: TAutoIncField;
    qSS_QMenuChinoNOMBRE: TWideStringField;
    qSS_QMenuChinoDESCRIPCION: TWideStringField;
    qSS_QMenuChinoID_GRUPOMAYOR: TIntegerField;
    qSS_QMenuChinoMAXIMO_DESCTO: TIntegerField;
    qSS_QMenuChinoVALOR_MENU: TBCDField;
    qSS_QMenuChinoID_CLASEPRODUCTO: TIntegerField;
    qSS_QMenuChinoACTIVO: TIntegerField;
    qSS_QMenuChinoELIMINADO: TIntegerField;
    qSS_QMenuChinoID_GRUPOMAYOR_1: TIntegerField;
    qSS_QMenuChinonombre_1: TWideStringField;
    qSS_QMenuChinoDESCRIPCION_1: TWideStringField;
    qSS_QMenuChinopOrden: TIntegerField;
    qSS_QMenuChinosubida_cloud: TIntegerField;
    qSS_QMenuChinoELIMINADO_1: TIntegerField;
    qSS_QMenuChinoID_COMISION: TStringField;
    qSS_QMenuChinoCENTRALIZADO: TIntegerField;
    qSS_QMenuChinoACTIVO_1: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure RBNombreClick(Sender: TObject);
    procedure RBCodigoClick(Sender: TObject);
    procedure chk_inactivosClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure db_MenuChinoDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMenuComidaChina: TFrmMenuComidaChina;

implementation

uses UFrmAdminComidaChina, DmBD;

{$R *.dfm}

procedure TFrmMenuComidaChina.NuevoClick(Sender: TObject);
begin
    Marca.Text:='Nuevo';
    Application.CreateForm(TFrmAdminComidaChina,FrmAdminComidaChina);
    FrmAdminComidaChina.ShowModal;
    FrmAdminComidaChina.Destroy;
end;

procedure TFrmMenuComidaChina.EBusChange(Sender: TObject);
begin
  If EBus.Text <> '' then begin
    qSS_QMenuChino.Filter:= 'Descripcion= ' + #39 + Ebus.Text + '*' + #39;
    qSS_QMenuChino.Filtered:=true;
  end else
    qSS_QMenuChino.Filtered:=false;
end;

procedure TFrmMenuComidaChina.RBNombreClick(Sender: TObject);
begin
   qSS_QMenuChino.Close;
   qSS_QMenuChino.SQL.Clear;

   if chk_inactivos.Checked then
       qSS_QMenuChino.SQL.Add('select * from menu_especial me, grupomayor gm '
                       +'where me.id_grupomayor=gm.id_grupomayor order by me.descripcion')
   else
       qSS_QMenuChino.SQL.Add('select * from menu_especial me, grupomayor gm '
                       +'where me.id_grupomayor=gm.id_grupomayor and me.activo=1 order by me.descripcion');

   qSS_QMenuChino.Open;
end;

procedure TFrmMenuComidaChina.RBCodigoClick(Sender: TObject);
begin
   qSS_QMenuChino.Close;
   qSS_QMenuChino.SQL.Clear;

   if chk_inactivos.Checked then
       qSS_QMenuChino.SQL.Add('select * from menu_especial me, grupomayor gm '
                       +'where me.id_grupomayor=gm.id_grupomayor order by me.id_menuespecial')
   else
       qSS_QMenuChino.SQL.Add('select * from menu_especial me, grupomayor gm '
                       +'where me.id_grupomayor=gm.id_grupomayor and me.activo=1 order by me.id_menuespecial');

   qSS_QMenuChino.Open;
end;

procedure TFrmMenuComidaChina.chk_inactivosClick(Sender: TObject);
begin
   qSS_QMenuChino.Close;
   qSS_QMenuChino.SQL.Clear;

   if chk_inactivos.Checked then
       qSS_QMenuChino.SQL.Add('select * from menu_especial me, grupomayor gm '
                       +'where me.id_grupomayor=gm.id_grupomayor order by me.descripcion')
   else
       qSS_QMenuChino.SQL.Add('select * from menu_especial me, grupomayor gm '
                       +'where me.id_grupomayor=gm.id_grupomayor and me.activo=1 order by me.descripcion');

   qSS_QMenuChino.Open;
end;

procedure TFrmMenuComidaChina.EditarClick(Sender: TObject);
begin
    if qSS_QMenuChino.RecordCount = 0 then begin
        ShowMessage('No existen Menus que editar!!!');
        Exit;
    end;

    Application.CreateForm(TFrmAdminComidaChina,FrmAdminComidaChina);
    Marca.Text:='Edita';
    FrmAdminComidaChina.Txt_Id.Text:=qSS_QMenuChinoId_MenuEspecial.AsString;

    FrmAdminComidaChina.ShowModal;
    FrmAdminComidaChina.Destroy;    
end;

procedure TFrmMenuComidaChina.db_MenuChinoDblClick(Sender: TObject);
begin
   Editar.Click;
end;

end.
