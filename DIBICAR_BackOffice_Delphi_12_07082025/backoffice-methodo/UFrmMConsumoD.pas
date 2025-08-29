unit UFrmMConsumoD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmMtpl, StdCtrls, Grids, DBGrids, Menus, Buttons, ExtCtrls, Db,
  DBTables,shared;

type
  TFrmMConsumoD = class(TFrmMtpl)
    g: TDBGrid;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    RadioButton2: TRadioButton;
    Qm: TQuery;
    DataSource1: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMConsumoD: TFrmMConsumoD;

implementation

uses DmBD, UFrmConsumodirecto;

{$R *.DFM}

end.
