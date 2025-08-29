unit AlertaNotaPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Vcl.StdCtrls;

type
  TUFrmAlertaNotaPedido = class(TForm)
    GroupBox1: TGroupBox;
    Image1: TImage;
    Label1: TLabel;
    Button2: TButton;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmAlertaNotaPedido: TUFrmAlertaNotaPedido;

implementation

{$R *.dfm}
uses
 UFrmNotaPedidoBodega;

procedure TUFrmAlertaNotaPedido.Button1Click(Sender: TObject);
begin
       UFrmAlertaNotaPedido.Close;
       Application.CreateForm(TFrmNotaPedidoBodega, FrmNotaPedidoBodega);
       FrmNotaPedidoBodega.CheckBox1.Checked:=True;
       FrmNotaPedidoBodega.ShowModal;
end;

procedure TUFrmAlertaNotaPedido.Button2Click(Sender: TObject);
begin
    UfrmAlertaNotaPedido.close;
end;

end.
