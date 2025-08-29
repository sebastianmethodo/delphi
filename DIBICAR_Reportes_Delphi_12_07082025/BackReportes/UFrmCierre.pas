unit UFrmCierre;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, ComCtrls,DMBD, Buttons;

type
  TCierrePeriodo = class(TForm)
    fecha: TDateTimePicker;
    Label1: TLabel;
    sgrid: TStringGrid;
    Aceptar: TBitBtn;
    Cancelar: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sgridSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure CancelarClick(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CierrePeriodo: TCierrePeriodo;

implementation

{$R *.DFM}

procedure TCierrePeriodo.FormActivate(Sender: TObject);
var i:integer;
    fila:TStringList;
begin
  fecha.date:=date;
  sgrid.editormode:=false;
  i:=1;
  fila := TStringList.Create;
  with fila do begin
        Add('Código');
        Add('Nombre');
        Add('Unid');
        Add('Cantidad');
  end;
  sgrid.Rows[0]:=fila;
  fila.free;
  with ModuloBD.qvacia do
  begin
     sql.clear;
     sql.add('select a.id_articulo, a.nombre, u.nombre as unid from articulo a, conversion_unid c, unidad u '
        +'where a.id_articulo=c.id_articulo and u.id_unidad=c.id_unid_inventario order by a.nombre');
     open;
     while not eof do
     begin
        fila := TStringList.Create;
        with fila do begin
          Add(Fieldbyname('id_articulo').asstring);
          Add(Fieldbyname('nombre').asstring);
          Add(Fieldbyname('unid').asstring);
          Add('');
        end;
     sgrid.Rows[i]:=fila;
     sgrid.Rowcount:=sgrid.Rowcount+1;
     i:=i+1;
     fila.free;
     next;
     end;
     close;
  end;

end;

procedure TCierrePeriodo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
hide;
end;

procedure TCierrePeriodo.sgridSelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin

  case col of
    3:
      begin
      sgrid.options:=[goediting];
      end;
    else
        sgrid.options:=[];
  end;
end;

procedure TCierrePeriodo.CancelarClick(Sender: TObject);
begin
hide;
end;

procedure TCierrePeriodo.AceptarClick(Sender: TObject);
var i,periodo:integer;
begin
  with ModuloBD.qvacia do
  begin
     sql.clear;
     sql.add('select max(id_periodo) as periodoActual from periodo ');
     open;
     periodo:=fieldbyname('periodoactual').asinteger;
     close;
     for i:=1 to Sgrid.Rowcount-2 do
     begin
        sql.clear;
        showmessage('update detalle_periodo set '
           +' sfinal='+ sgrid.rows[i].strings[3]+','
           +' periodo='+ IntToStr(periodo)
           +' where id_articulo=' +sgrid.rows[i].strings[0]
           );
        sql.add('update detalle_periodo set '
           +' sfinal='+ sgrid.rows[i].strings[3]+','
           +' periodo='+ IntToStr(periodo)
           +' where id_articulo=' +sgrid.rows[i].strings[0]
           );
        execsql;
     end;
     sql.clear;
     sql.add('update periodo set '
           +' ftermino="'+ DateToStr(Date)+'",'
           +' id_periodo='+ IntToStr(periodo)
           +' where id_periodo=' +IntToStr(periodo)
           );
     execsql;
     sql.clear;
     sql.add('insert into periodo (id_periodo,finicio) '
           +' values ('
           + IntToStr(periodo+1)+',"'
           +DateToStr(Date)+'")'
           );
     execsql;

  end;

end;

end.
