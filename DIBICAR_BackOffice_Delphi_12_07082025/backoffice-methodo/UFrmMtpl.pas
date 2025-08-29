unit UFrmMtpl;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,DMBD,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids,Sndkey32, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMtpl = class(TForm)
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    Panel1: TPanel;
    BtnSalir: TcxButton;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    EPatron: TEdit;
    lblEnconta: TLabel;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMtpl: TFrmMtpl;

implementation

uses UReceta;

{$R *.DFM}

procedure TFrmMtpl.BtnSalirClick(Sender: TObject);
begin
close;
end;

procedure TFrmMtpl.FormClose(Sender: TObject; var Action: TCloseAction);
begin
Action := caFree;

end;

procedure TFrmMtpl.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
    SendKeys('{TAB}', false);

end;


end.
