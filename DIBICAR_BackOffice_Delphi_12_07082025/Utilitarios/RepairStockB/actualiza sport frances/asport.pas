unit asport;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, ComCtrls, ufrmUtilitarios, shared, ExtCtrls;

type
  TfrmSport = class(TForm)
    Button1: TButton;
    Q1: TQuery;
    Q2: TQuery;
    fecha_origen: TDateTimePicker;
    fecha_destino: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Q3: TQuery;
    chk_mayores: TCheckBox;
    Label3: TLabel;
    Bevel1: TBevel;
    txt_id_mov: TEdit;
    Button2: TButton;
    Label4: TLabel;
    Label5: TLabel;
    bar: TProgressBar;
    txt_articulo: TEdit;
    Label6: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSport: TfrmSport;

implementation

{$R *.DFM}

procedure TfrmSport.Button1Click(Sender: TObject);
var id_articulo, s, precio, mov_destino:string;
    total, i:integer;
begin
  ShortDateformat:='yyyy-mm-dd';
  if trim(txt_articulo.text)='' then
    s:='select id_articulo from articulo'
  else
    s:='select id_articulo from articulo where id_articulo='+txt_articulo.text;

  q1.sql.clear;
  q1.sql.add(s);
  q1.Open;

  if not q1.eof then
    bar.Max:=q1.RecordCount;

  bar.Position:=0;
    

  while not q1.eof do begin
    id_articulo:=q1.fieldbyname('id_articulo').asstring;
    s:='SELECT'
      +' `detmovart`.`PrecioUnit`, `detmovart`.`id_mov`'
      +' FROM'
      +' `movart`'
      +' Inner Join `detmovart` ON `movart`.`ID_mov` = `detmovart`.`ID_mov`'
      +' WHERE'
      +' `detmovart`.`ID_articulo` =  '+id_articulo+' AND'
      +' `movart`.`fecha` =  "'+DateTostr(fecha_origen.date)+'"'
      +' ORDER BY'
      +' `detmovart`.`ID_mov` DESC'
      +' LIMIT 1';
    q2.sql.clear;
    q2.sql.add(s);
    q2.open;
    if not q2.eof then begin
      precio:=q2.fieldbyname('preciounit').asstring;
      s:='SELECT'
      +' `detmovart`.`PrecioUnit`, `detmovart`.`id_detmovart`'
      +' FROM'
      +' `movart`'
      +' Inner Join `detmovart` ON `movart`.`ID_mov` = `detmovart`.`ID_mov`'
      +' WHERE'
      +' `detmovart`.`ID_articulo` =  '+id_articulo+' AND'
      +' `movart`.`fecha` =  "'+DateTostr(fecha_destino.date)+'"'
      +' ';
      q2.sql.clear;
      q2.sql.add(s);
      q2.open;

      while not q2.eof do begin
        mov_destino:=q2.fieldbyname('id_detmovart').asstring;

        if chk_mayores.checked then
          s:='update detmovart set preciounit="'+precio+'", costounit="'+precio+'" where '
           +' id_articulo="'+id_articulo+'"'
           +' and id_detmovart>='+mov_destino
        else
          s:='update detmovart set preciounit="'+precio+'", costounit="'+precio+'" where '
           +' id_articulo="'+id_articulo+'"'
           +' and id_detmovart='+mov_destino;

        q3.sql.clear;
        q3.sql.add(s);
        q3.execsql;

        q2.next;
      end;
    end;

    Button1.caption:='Articulo: '+id_articulo;
    application.processmessages;
    bar.StepIt;

    q1.next;
  end;



  { total:=q1.RecordCount;
   i:=1;

   q1.first;

   While not q1.eof do begin
      DetMovArtARTStock(q1.fieldbyname('id_articulo').asinteger,Fnid_movcp,0);
      DetMovArtenStock(q1.fieldbyname('id_articulo').asinteger,Fnid_movcp,0);
      Button1.caption:=inttostr(i)+ ' de '+Inttostr(total);
      inc(i);
      q1.next;
      application.processmessages;
    end;}
    showmessage('actualización finalizada');

    Button1.caption:='Procesar';


end;

procedure TfrmSport.FormShow(Sender: TObject);
var s:string;
begin
  ShortDateformat:='yyyy-mm-dd';
  fecha_origen.date:=StrToDate('2007-04-08');
  fecha_destino.date:=StrTodate('2007-04-10');

  s:='select id_mov from movart where tipo=0 order by id_mov';
  PQuery(q1,s,'o','Edición Artículo:seleccionando max secuencia');
  q1.Last;
  txt_id_mov.text:=q1.fieldbyname('id_mov').asstring;

end;

procedure TfrmSport.Button2Click(Sender: TObject);
var s, preciounit, id_articulo, invxcompra:string;
begin
  Decimalseparator:='.';
  ShortDateformat:='yyyy-mm-dd';
  s:='select distinct d.id_articulo, c.invxcompra from detmovart d inner join conversion_unid c on d.id_articulo=c.id_articulo where d.id_mov='+txt_id_mov.text+' order by id_articulo';
  q1.sql.clear;
  q1.sql.add(s);
  q1.Open;

  bar.Position:=0;
  if not q1.eof then
    bar.Max:=q1.RecordCount;


  while not q1.eof do begin
    id_articulo:=q1.fieldbyname('id_articulo').asstring;
    invxcompra:=q1.fieldbyname('invxcompra').asstring;

    s:='SELECT (precio/'+invxcompra+') as precio from detalle_facturahist where id_articulo= '+id_articulo+' order by id_factura desc limit 1';
    q2.sql.clear;
    q2.sql.add(s);
    q2.Open;

    if q2.eof then begin
      s:='SELECT (precio2/'+invxcompra+') as precio from detalle_guiahist where id_articulo= '+id_articulo+' order by id_guia desc limit 1';
      q2.sql.clear;
      q2.sql.add(s);
      q2.Open;

      if not q2.Eof then begin
        preciounit:=q2.fieldbyname('precio2').asstring;

        s:='UPDATE detmovart set preciounit = "'+preciounit+'" where id_mov='+txt_id_mov.text+' and id_articulo= '+id_articulo;
        q2.sql.clear;
        q2.sql.add(s);
        q2.execsql;
      end;
    end else begin
      if not q2.Eof then begin
        preciounit:=q2.fieldbyname('precio').asstring;

        s:='UPDATE detmovart set preciounit = "'+preciounit+'" where id_mov='+txt_id_mov.text+' and id_articulo= '+id_articulo;
        q2.sql.clear;
        q2.sql.add(s);
        q2.execsql;
      end;
    end;

    application.processmessages;
    q1.next;
    bar.stepit;
  end;
end;

end.
