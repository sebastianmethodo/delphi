unit UFrmUnid;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DMBD,
  ExtCtrls, DBCtrls, StdCtrls, Buttons, Grids, DBGrids;

type
  TFrmUnidad = class(TForm)
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    DBNavigator1: TDBNavigator;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmUnidad: TFrmUnidad;

implementation

{$R *.DFM}

procedure TFrmUnidad.BitBtn1Click(Sender: TObject);
begin
close;
end;

procedure TFrmUnidad.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
