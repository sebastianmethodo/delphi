unit UFormPrecioAg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TFormPrecioAg = class(TForm)
    LArt: TLabel;
    LPrecio: TLabel;
    Precio: TEdit;
    BAceptar: TButton;
    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPrecioAg: TFormPrecioAg;

implementation

uses UFormAGProductos, UFormPro;

{$R *.DFM}


procedure TFormPrecioAg.FormActivate(Sender: TObject);
begin

     precio.Text:=FormAGProductos.precio.Text;
     lart.Caption:= 'Artículo ' + FormAGProductos.qSS_QProdNombre.AsString;
end;

procedure TFormPrecioAg.BAceptarClick(Sender: TObject);
begin
     FormAGProductos.precio.Text:= precio.Text;
     precio.Clear;
     modalresult:=1;

end;

end.
