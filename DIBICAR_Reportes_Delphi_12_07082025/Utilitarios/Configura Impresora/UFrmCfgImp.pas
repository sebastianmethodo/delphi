unit UFrmCfgImp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, Grids, DBGrids, ComCtrls;

type
  TForm1 = class(TForm)
    imp: TMemo;
    q: TQuery;
    Button1: TButton;
    Cd: TTable;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    cbdocto: TComboBox;
    RichEdit1: TRichEdit;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbdoctoChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  id_docto:integer;
function Fill(const c:char; n:integer):string;
function Brush(Kind:byte;const S:string; n:byte):string;
function LBrush(const S:string; n:byte):string;
function RBrush(const S:string; n:byte):string;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
var i,x,y,w:integer;
    t,s,d:string;
begin
  imp.clear;

  q.sql.clear;
  q.sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  q.open;
  s:='';
  while not q.eof do begin
    t:=q.fieldbyname('tipo').asString;
    d:=q.fieldbyname('descripcion').asString;
    x:=q.fieldbyname('x').asInteger;
    y:=q.fieldbyname('y').asInteger;
    w:=q.fieldbyname('w').asInteger;
    if (t='0') then begin
     imp.Lines.add(s);
     for i:=1 to w do
       imp.Lines.add('');
     s:='';
    end else
    if (t='v') then
     s:=s+fill(' ',w)
    else
     s:=s+lbrush(d,w);


    q.next;
  end;


end;

function Fill(const c:char; n:integer):string;
begin
  Result:='';
  while Length(Result) < n do
    Result:=Result+c
end;

function Brush(Kind:byte;const S:string; n:byte):string;
var
  i,k:byte;
begin
  Result:=S;
  Result:=Trim(Result);
  Result:=Copy(Result,1,n);
  case Kind of
    0:while Length(Result) < n do
        Result:=' '+Result;
    1:while Length(Result) < n do
        Result:=Result+' ';
    2:begin
      k:=n-Length(Result);
      if k <= 0
        then Exit;
      for i:=1 to k div 2 do
        Result:=' '+Result;
      for i:=1 to (k div 2) + (k mod 2) do
        Result:=Result+' ';
      end;
    end;
end;

function LBrush(const S:string; n:byte):string;
begin
  Result:=Brush(1,S,n);
end;

function RBrush(const S:string; n:byte):string;
begin
  Result:=Brush(0,S,n);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  cbdocto.items.clear;
  q.sql.clear;
  q.sql.add('select * from tipo_docto');
  q.open;
  while not q.eof do begin
    cbdocto.items.add(q.fieldbyname('documento').asString);
    q.next;
  end;
end;

procedure TForm1.cbdoctoChange(Sender: TObject);
begin
cd.open;
q.sql.clear;
q.sql.add('select id_tipoDocto from tipo_docto where documento="'
  + cbdocto.text+'"');
q.Open;
cd.filter:='id_documento='+q.fieldbyname('id_tipoDocto').asString;
id_docto:=q.fieldbyname('id_tipoDocto').asinteger;
cd.filtered:=true;
end;

end.
