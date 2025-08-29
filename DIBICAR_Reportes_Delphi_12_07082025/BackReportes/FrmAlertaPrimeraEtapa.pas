unit FrmAlertaPrimeraEtapa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls;

type
  TUfrmAlertaPrimeraEtapa = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TButton;
    Image1: TImage;
    Label2: TLabel;
    Label1: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UfrmAlertaPrimeraEtapa: TUfrmAlertaPrimeraEtapa;

implementation

{$R *.dfm}

procedure TUfrmAlertaPrimeraEtapa.Button1Click(Sender: TObject);
begin
   Close;
end;

end.
