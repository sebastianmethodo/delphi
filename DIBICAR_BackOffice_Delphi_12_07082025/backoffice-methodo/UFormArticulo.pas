unit UFormArticulo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids,  Menus, StdCtrls, Buttons, ExtCtrls;

type
  TFormArticulo = class(TForm)
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Prod: TLabel;
    DBPro: TDBGrid;
    BNuevo: TButton;
    BAgregar: TButton;
    BSalir: TButton;
    DPro: TDataSource;
    Button1: TButton;
    procedure FormActivate(Sender: TObject);
    procedure DBProDblClick(Sender: TObject);
    procedure BNuevoClick(Sender: TObject);
    procedure BSalirClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormArticulo: TFormArticulo;

implementation

uses UFrmMArticulos, UFrmNFacturaSG;

{$R *.DFM}




procedure TFormArticulo.FormActivate(Sender: TObject);
begin
     prod.Caption:= 'Proveedor ' +FrmnFacturaSG.Prov.Text;

end;

procedure TFormArticulo.DBProDblClick(Sender: TObject);
begin
FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[0]:=FrmnFacturaSG.QartId_articulo.AsString;
FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[1]:=FrmnFacturaSG.QartNombre.AsString;
FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3]:=Format('%12.2f',[FrmnFacturaSG.QartPrecio.AsFloat]);
FrmnFacturaSG.qlee.close;
FrmnFacturaSG.qlee.Parameters[0].Value:=FrmnFacturaSG.QartId_articulo.AsInteger;
FrmnFacturaSG.qlee.open;
FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[4]:=FrmnFacturaSG.Qleenombre.AsString;
modalresult:=1;
end;

procedure TFormArticulo.BNuevoClick(Sender: TObject);
begin

     Frmmarticulos.showmodal;
     FrmnFacturaSG.Qartprov.close;
     FrmnFacturaSG.Qartprov.open;

end;

procedure TFormArticulo.BSalirClick(Sender: TObject);
begin
     modalresult:=1;
     FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].clear;
end;


procedure TFormArticulo.Button1Click(Sender: TObject);
begin
Application.HelpJump('proveedores');
end;

end.

