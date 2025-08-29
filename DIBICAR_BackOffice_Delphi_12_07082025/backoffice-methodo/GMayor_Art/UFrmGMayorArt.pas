unit UFrmGMayorArt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, Grids, DBGrids,  ExtCtrls, Menus, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TfrmGMayorArt = class(TForm)
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    chk_muestrainactivos: TCheckBox;
    qMayorArticulo: TADOQuery;
    qMayorArticuloid_gmayor_art: TIntegerField;
    qMayorArticulonombre: TWideStringField;
    qMayorArticuloid_grupomayor: TIntegerField;
    qMayorArticuloactivo: TIntegerField;
    GroupBox1: TGroupBox;
    rdb_codigo: TRadioButton;
    rdb_nombre: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    procedure BitBtn1Click(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure chk_muestrainactivosClick(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure rdb_codigoClick(Sender: TObject);
    procedure rdb_nombreClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGMayorArt: TfrmGMayorArt;

implementation

uses DmBD, Shared, UfrmMgrupoMayorArt;

{$R *.DFM}

procedure TfrmGMayorArt.BitBtn1Click(Sender: TObject);
begin

   close;

end;

procedure TfrmGMayorArt.BorrarClick(Sender: TObject);
var

   s : string;

begin

   if qMayorArticulo.RecordCount = 0 then begin

      ShowMessage('No existen registros que inactivar!');

      Exit;

   end;

   s := 'update gmayor_art set activo=0, subida_cloud=0 where id_gmayor_art = ' + qMayorArticuloid_gmayor_art.AsString;

   PQueryADO(ModuloBD.qSS, s, 'e', '');
	
   ShowMessage('Se desactivo el Grupo Mayor Atículo: ' + qMayorArticulonombre.AsString);

   qMayorArticulo.Close;

   qMayorArticulo.Open;

end;

procedure TfrmGMayorArt.BtnSalirClick(Sender: TObject);
begin

   close;

end;

procedure TfrmGMayorArt.chk_muestrainactivosClick(Sender: TObject);
var

   s : string;

begin

   if   chk_muestrainactivos.Checked
   then s := 'select id_gmayor_art, nombre, id_grupomayor, activo from gmayor_art where activo=1 or activo=0 order by nombre'
   else s := 'select id_gmayor_art, nombre, id_grupomayor, activo from gmayor_art where activo=1 order by nombre';

   qMayorArticulo.Close;
   qMayorArticulo.SQL.Clear;
   qmayorArticulo.SQL.Add(s);
   qMayorArticulo.Open;

end;

procedure TfrmGMayorArt.EditarClick(Sender: TObject);
begin

   Application.CreateForm(TfrmmgrupoMayorart, frmmgrupoMayorart);

   frmmgrupoMayorart.Caption := 'Edita Grupo Mayor Artículo';

   frmmgrupoMayorart.txt_IdGrupoMayorArt.Text := qMayorArticuloid_gmayor_art.AsString;

   frmmgrupoMayorart.txt_Nombre.Text := qMayorArticulonombre.AsString;

   frmmgrupoMayorart.cbx_grupomayor.EditValue := qMayorArticuloid_grupomayor.AsInteger;

   if   qMayorArticuloactivo.AsInteger = 1
   then frmmgrupoMayorart.chk_activo.Checked := True
   else frmmgrupoMayorart.chk_activo.Checked := False;

   frmmgrupoMayorart.Edicion := True;

   frmmgrupoMayorart.ShowModal;

   frmmgrupoMayorart.Destroy;

end;

procedure TfrmGMayorArt.EPatronChange(Sender: TObject);
var

   s : string;

begin

   if chk_muestrainactivos.Checked then begin

      s := 'select id_gmayor_art, nombre, id_grupomayor, activo from gmayor_art where upper(nombre) like ''%' + Epatron.Text + '%'' '
         + ' order by nombre';

   end
   else begin

      s := 'select id_gmayor_art, nombre, id_grupomayor, activo from gmayor_art where upper(nombre) like ''%' + Epatron.Text + '%'' '
         + ' and activo = 1 order by nombre';

   end;

   qMayorArticulo.Close;
   qMayorArticulo.SQL.Clear;
   qmayorArticulo.SQL.Add(s);
   qMayorArticulo.Open;

   DBGrid1.Refresh;

end;

procedure TfrmGMayorArt.NuevoClick(Sender: TObject);
var
   max : integer;
   s : string;
begin

   max := 0;

   s := 'select max(id_gmayor_art) as maximo from gmayor_art';

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   Application.CreateForm(TfrmmgrupoMayorart, frmmgrupoMayorart);

   frmmgrupoMayorart.txt_IdGrupoMayorArt.Text := IntToStr(ModuloBD.qSS.FieldByName('maximo').AsInteger + 1);

   frmmgrupoMayorart.Edicion := False;

   frmmgrupoMayorart.ShowModal;

   frmmgrupoMayorart.Destroy;

end;

procedure TfrmGMayorArt.rdb_codigoClick(Sender: TObject);
var
   s : string;
begin

   if chk_muestrainactivos.Checked then begin

      s := 'select id_gmayor_art, nombre, id_grupomayor, activo from gmayor_art order by id_gmayor_art';

   end
   else begin

      s := 'select id_gmayor_art, nombre, id_grupomayor, activo from gmayor_art where activo = 1 order by id_gmayor_art';

   end;

   qMayorArticulo.Close;
   qMayorArticulo.SQL.Clear;
   qmayorArticulo.SQL.Add(s);
   qMayorArticulo.Open;

   DBGrid1.Refresh;


end;

procedure TfrmGMayorArt.rdb_nombreClick(Sender: TObject);
var
   s : string;
begin

   if chk_muestrainactivos.Checked then begin

      s := 'select id_gmayor_art, nombre, id_grupomayor, activo from gmayor_art order by nombre';

   end
   else begin

      s := 'select id_gmayor_art, nombre, id_grupomayor, activo from gmayor_art where activo = 1 order by nombre';

   end;

   qMayorArticulo.Close;
   qMayorArticulo.SQL.Clear;
   qmayorArticulo.SQL.Add(s);
   qMayorArticulo.Open;

   DBGrid1.Refresh;

end;

procedure TfrmGMayorArt.FormShow(Sender: TObject);
begin

  qMayorArticulo.Active:=True;

end;

end.
