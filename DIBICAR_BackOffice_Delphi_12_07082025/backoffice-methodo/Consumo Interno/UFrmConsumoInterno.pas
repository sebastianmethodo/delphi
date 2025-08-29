unit UFrmConsumoInterno;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls;

type
  TFrmConsumoInterno = class(TForm)
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    Borrar: TBitBtn;
    g: TDBGrid;
    BtnSalir: TBitBtn;
    DS_CI: TDataSource;
    procedure BtnSalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsumoInterno: TFrmConsumoInterno;

implementation

{$R *.dfm}

procedure TFrmConsumoInterno.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

end.
