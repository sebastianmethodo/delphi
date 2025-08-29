unit UFrmAyuda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, jpeg, DrLabel;

type
  TFrmAyuda = class(TForm)
    Bt_Acepta: TButton;
    Panel1: TPanel;
    Image1: TImage;
    DRLabel1: TDRLabel;
    DRLabel2: TDRLabel;
    DRLabel3: TDRLabel;
    DRLabel4: TDRLabel;
    procedure Bt_AceptaClick(Sender: TObject);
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

end.
