unit UFrmPrefil;

interface

uses
  Windows, Messages, SysUtils, Classes,
  Graphics, Controls, Forms, Dialogs,Childwin,DmBD, Grids, DBGrids;

type
  TFrmPerfil = class(TMDIChild)
    DBGrid1: TDBGrid;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPerfil: TFrmPerfil;

implementation

{$R *.DFM}

end.
