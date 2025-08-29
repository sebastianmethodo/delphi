unit UFrmMClase_Producto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Sndkey32, Db,
  DBGrids,  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMClase_Producto = class(TForm)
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
    qClaseProducto: TADOQuery;
    qClaseProductoid_claseproducto: TIntegerField;
    qClaseProductonombre: TWideStringField;
    qClaseProductodescripcion: TWideStringField;
    qClaseProductoactivo: TIntegerField;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMClase_Producto: TFrmMClase_Producto;

implementation

uses UFrmclase_producto, UFrmBclase_producto, DmBD, shared;

{$R *.DFM}

procedure TFrmMClase_Producto.BtnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmMClase_Producto.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.SetFocus;
end;

procedure TFrmMClase_Producto.EditarClick(Sender: TObject);
begin

   if qClaseProducto.RecordCount = 0 then begin

      ShowMessage('ERROR: no existen registros que editar.');

      Exit;

   end;

   Application.CreateForm(tFrmClase_Producto, FrmClase_Producto);

   FrmClase_Producto.Caption := 'Editar Clase Producto';

   FrmClase_Producto.Edita := True;

   FrmClase_Producto.txt_IdClaseProducto.Text := qClaseProductoid_claseproducto.AsString;

   FrmClase_Producto.txt_Nombre.Text          := qClaseProductonombre.AsString;

   FrmClase_Producto.txt_Descripcion.Text     := qClaseProductodescripcion.AsString;

   FrmClase_Producto.showmodal;

   FrmClase_Producto.Destroy;

end;

procedure TFrmMClase_Producto.NuevoClick(Sender: TObject);
var

   max: integer;

   s : string;

begin

   Application.CreateForm(tFrmClase_Producto, FrmClase_Producto);

   s := 'select max(id_claseproducto) as maximo from clase_producto';

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   max := ModuloBD.qSS.FieldByName('maximo').AsInteger + 1;

   FrmClase_Producto.Caption := 'Agregar Clase Producto';

   FrmClase_Producto.txt_IdClaseProducto.Text := IntToStr(max);

   FrmClase_Producto.Edita := False;

   FrmClase_Producto.showmodal;

   FrmClase_Producto.Destroy;

end;

procedure TFrmMClase_Producto.BorrarClick(Sender: TObject);
var

   s : string;

begin

   if qClaseProducto.RecordCount = 0 then begin

      ShowMessage('No existen registros que eliminar.');

      Exit;

   end;

   s := 'select count(id_producto) as cuantos from producto where claseproducto = ' + qClaseProductoid_claseproducto.AsString;

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.FieldByName('cuantos').AsInteger > 0 then begin

      ShowMessage('No puede eliminar la clase producto, ya que se encuentra configurada en los productos,'+chr(13)
                + 'de una o mas familias');

      Exit;

   end;

   VALOR_RESPUESTA := MessageDlg('Va a eliminar una clase de producto.' + #13#13 + '¿Esta seguro?', mtConfirmation, [mbYes, mbNo], 0);

   if   (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6)
   then Exit;

   s := 'delete from clase_producto where id_claseproducto = ' + qClaseProductoid_claseproducto.AsString;

   PQueryADO(ModuloBD.qSS, s, 'e', '');

   qClaseProducto.Close;

   qClaseProducto.Open;

end;

procedure TFrmMClase_Producto.EPatronExit(Sender: TObject);
var

   s : string;

begin

   s := 'select id_claseproducto, nombre, descripcion, activo from clase_producto where activo=1 '
      + 'and upper(nombre) like ''' + UpperCase(Epatron.Text) + '%'' order by nombre';

   qClaseProducto.Close;
   qClaseProducto.SQL.Clear;
   qClaseProducto.SQL.Add(s);
   qClaseProducto.Open;

end;

procedure TFrmMClase_Producto.RadioButton1Click(Sender: TObject);
var

   s : string;

begin

   s := 'select id_claseproducto, nombre, descripcion, activo from clase_producto where activo=1 '
      + 'and upper(nombre) like ''' + UpperCase(Epatron.Text) + '%'' order by id_claseproducto';

   qClaseProducto.Close;
   qClaseProducto.SQL.Clear;
   qClaseProducto.SQL.Add(s);
   qClaseProducto.Open;

end;

procedure TFrmMClase_Producto.RadioButton2Click(Sender: TObject);
var

   s : string;

begin

   s := 'select id_claseproducto, nombre, descripcion, activo from clase_producto where activo=1 '
      + 'and upper(nombre) like ''' + UpperCase(Epatron.Text) + '%'' order by nombre';

   qClaseProducto.Close;
   qClaseProducto.SQL.Clear;
   qClaseProducto.SQL.Add(s);
   qClaseProducto.Open;

end;

procedure TFrmMClase_Producto.FormActivate(Sender: TObject);
begin

   qClaseProducto.Active := True;

end;

procedure TFrmMClase_Producto.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin

  if Key = chr(13) then
    FrmMClase_Producto.EditarClick(Sender);

end;

end.
