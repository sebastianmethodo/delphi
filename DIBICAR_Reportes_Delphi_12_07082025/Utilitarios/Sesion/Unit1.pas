unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, Grids, DBGrids, DBTables;

type
  TForm1 = class(TForm)
    Session1: TSession;
    Table1: TTable;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    BitBtn1: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.BitBtn1Click(Sender: TObject);
var

  DB: TDatabase;
begin
  DB := Session.FindDatabase('bdpos');
  if (DB = nil) then
   showmessage('No se encontró BD')
  else showmessage('EXITO') ;
  
  if not (Session1.active) then
   showmessage('No se encontró BD')
  else showmessage('EXITO')


end;

end.
