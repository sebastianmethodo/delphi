unit UFrmConsumoD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmMtpl, StdCtrls, Grids, DBGrids, Menus, Buttons, ExtCtrls, Db,
  DBTables;

type
  TFrmMConsumoD = class(TFrmMtpl)
    g: TDBGrid;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    RadioButton2: TRadioButton;
    Qm: TQuery;
    DataSource1: TDataSource;
    procedure gDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMConsumoD: TFrmMConsumoD;

implementation

{$R *.DFM}

procedure TFrmMConsumoD.gDblClick(Sender: TObject);
var s:string;
begin
  s:='select from detmovart where id_mov='+FrmMConsumod.g.fields[0].asString;
  PQuery(ModuloBD.qvacia,s,'o','Vales de Consumo:');

end;

end.
