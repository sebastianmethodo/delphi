unit Childwin;

interface

uses Windows, Classes, Graphics, Forms, Controls, StdCtrls, Buttons,DecGral, DMBD,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TMDIChild = class(TForm)
    Volver: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure VolverClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

{$R *.DFM}


procedure TMDIChild.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TMDIChild.VolverClick(Sender: TObject);
begin
ModalResult:=1;
Close;
end;

end.
