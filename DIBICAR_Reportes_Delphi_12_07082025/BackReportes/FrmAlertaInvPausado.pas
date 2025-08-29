unit FrmAlertaInvPausado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,Shared,
  Vcl.ExtCtrls;

type
  TUFrmAlertaInvPausado = class(TForm)
    GroupBox1: TGroupBox;
    Image1: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmAlertaInvPausado: TUFrmAlertaInvPausado;

implementation

{$R *.dfm}

procedure TUFrmAlertaInvPausado.Button1Click(Sender: TObject);
begin
    NO_HACER_REBAJES_VENTA:=True;
    close;
end;

procedure TUFrmAlertaInvPausado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
    NO_HACER_REBAJES_VENTA:=True;
end;

procedure TUFrmAlertaInvPausado.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
    {if CanClose then begin
        CanClose:=False;
    end;}
end;

end.
