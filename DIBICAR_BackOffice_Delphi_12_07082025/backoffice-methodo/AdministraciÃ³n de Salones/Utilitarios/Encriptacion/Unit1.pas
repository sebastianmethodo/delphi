unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, AFDes, Db, DBTables;

type
  TForm1 = class(TForm)
    AFDES: TAFDES;
    Button1: TButton;
    Query1: TQuery;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
var MsgCod:string;
begin
afdes.input:='126380771';
MsgCod:=afdes.execute;
Showmessage(afdes.execute+' '+afdes.input);

if (MsgCod=afdes.execute) then showmessage('exito');
end;

end.
