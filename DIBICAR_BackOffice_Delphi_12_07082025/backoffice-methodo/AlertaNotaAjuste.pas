unit AlertaNotaAjuste;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Vcl.StdCtrls;

type
  TUFrmAlertaNotaAjuste = class(TForm)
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
  UFrmAlertaNotaAjuste: TUFrmAlertaNotaAjuste;

implementation

{$R *.dfm}
uses
 UFrmNotaAjuste;

procedure TUFrmAlertaNotaAjuste.Button1Click(Sender: TObject);
begin
       UFrmAlertaNotaAjuste.Close;
       Application.CreateForm(TUFrmAlertaNotaAjuste, UFrmAlertaNotaAjuste);
       //UFrmAlertaNotaAjuste.CheckBox1.Checked:=True;
       UFrmAlertaNotaAjuste.ShowModal;
end;

procedure TUFrmAlertaNotaAjuste.Button2Click(Sender: TObject);
begin
    UfrmAlertaNotaajuste.close;
end;

end.
