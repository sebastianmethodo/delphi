unit uDesactivaXZ;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls;

type
  TActualiza = class(TForm)
    Button1: TButton;
    bdpos: TDatabase;
    Q1: TQuery;
    Label1: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Actualiza: TActualiza;

implementation

{$R *.DFM}

procedure TActualiza.Button1Click(Sender: TObject);
begin
  Q1.sql.clear;
  Q1.SQL.add('update tipo_docto set tipo_cierrefiscal=null');
  try
    Q1.execSQL;
    showmessage('REALIZADO !');
    application.terminate;
  except
    showmessage('No se pudo actualizar el registro.');
  end;
end;

end.
