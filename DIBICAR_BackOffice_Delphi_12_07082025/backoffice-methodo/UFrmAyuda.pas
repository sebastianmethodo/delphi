unit UFrmAyuda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, DrLabel, Vcl.Imaging.pngimage;

type
  TFrmAyuda = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    Image2: TImage;
    procedure Bt_AceptaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAyuda: TFrmAyuda;

implementation

{$R *.dfm}

procedure TFrmAyuda.Bt_AceptaClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmAyuda.Button1Click(Sender: TObject);
begin
Close;
end;

end.
