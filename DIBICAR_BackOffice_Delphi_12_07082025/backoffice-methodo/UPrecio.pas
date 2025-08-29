unit UPrecio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormPrecio = class(TForm)
    LArt: TLabel;
    LPrecio: TLabel;
    Precio: TEdit;
    BAceptar: TcxButton;
    cxButton1: TcxButton;
    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPrecio: TFormPrecio;

implementation

uses UFormPro;

{$R *.DFM}

procedure TFormPrecio.cxButton1Click(Sender: TObject);
begin

   FormProd.Graba := False;

   Close;

end;

procedure TFormPrecio.FormActivate(Sender: TObject);
var

   NombreLog:String;
   json:TextFile;

begin

   NombreLog := ExtractFilePath(ParamStr(0))+'CargaPrecio.txt';

   AssignFile(json,NombreLog);
      {$i-}
   append(json);
      {$i+}

   if   IOResult<>0
   then Rewrite(json);

   Writeln (json,DateToSTr(Date())+' '+TimeToStr(Time())+'Creo  precio');

   precio.Text  := FormProd.precio.Text;
   lart.Caption := 'Artículo ' + FormProd.qSS_QProdNombre.AsString;

   Writeln (json,DateToSTr(Date())+' '+TimeToStr(Time())+'Cierro  precio');

   CloseFile(json);

end;

procedure TFormPrecio.BAceptarClick(Sender: TObject);
begin

   if trim(precio.text) <> '' then begin

      formprod.precio.Text := precio.Text;

      precio.Clear;

      modalresult := 1;

      FormProd.Graba := True;

   end
   else begin

      ShowMessage('Debe especificar el precio del articulo.');
      precio.SetFocus;

   end;


end;

end.
