unit UFrmOperadores;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, Grids, DBGrids;

type
  TFrmOperadores = class(TForm)
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    QOperador: TQuery;
    UpdateSQL1: TUpdateSQL;
    procedure DBGrid1CellClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmOperadores: TFrmOperadores;

implementation

{$R *.DFM}

procedure TFrmOperadores.DBGrid1CellClick(Column: TColumn);
begin
showmessage(Column.fieldname);
end;

procedure TFrmOperadores.FormCreate(Sender: TObject);
begin
qOperador.close;
qOperador.Open;
end;

end.
