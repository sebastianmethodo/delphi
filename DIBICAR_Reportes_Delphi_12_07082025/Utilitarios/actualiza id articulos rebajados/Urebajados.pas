unit Urebajados;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, ComCtrls;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    Button1: TButton;
    Q1: TQuery;
    Database1: TDatabase;
    P1: TProgressBar;
    Q2: TQuery;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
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
var id_articulo:string;
    existen:boolean;
    n:integer;
begin
  existen:=false;

  Q1.sql.clear;
  Q1.sql.add('select id_mov, id_articulo from detmovart where id_tipo = 21 and borigen="PRODUCCION" order by id_mov');
  try
    Q1.open;
    P1.Position:=0;
    P1.Max:=Q1.RecordCount;
  except
    showmessage('Error al abrir los movimientos');
    exit;
  end;

  n:=0;
  while not Q1.eof do begin
    existen:=true;
    id_articulo:=Q1.fieldbyname('id_articulo').asstring;
    if trim(id_articulo)='' then
      id_articulo:='null';

    Q2.sql.clear;
    Q2.sql.add('update detmovart set id_art_producido = '+id_articulo+' where id_mov='+Q1.fieldbyname('id_mov').asstring+' and trim(borigen)="REBAJA PRODUCCION"');
    try
      Q2.execsql;
      inc(n);
    except
      showmessage('Se produjo un error al actualizar');
      break;
      exit;
    end;

    Q1.next;
    P1.StepIt;
  end;

  if existen then
    showmessage('PROCESO TERMINADO. SE ACTUALIZARON '+IntToStr(n)+' REGISTROS.')
  else
    showmessage('PROCESO TERMINADO. NO SE ACTUALIZÓ NINGUN REGISTRO');




end;

procedure TForm1.FormShow(Sender: TObject);
begin
 P1.Position:=0;

end;

end.
