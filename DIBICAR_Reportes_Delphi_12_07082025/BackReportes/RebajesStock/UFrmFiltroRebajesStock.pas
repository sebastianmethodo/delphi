unit UFrmFiltroRebajesStock;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TFrmFiltroRebajesStock = class(TForm)
    Button1: TButton;
    Button2: TButton;
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRebajesStock: TFrmFiltroRebajesStock;

implementation

{$R *.dfm}

procedure TFrmFiltroRebajesStock.Button2Click(Sender: TObject);
begin
    Close;
end;

end.
