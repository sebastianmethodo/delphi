unit UCierreCiego;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, Aligrid, Db, DBTables,shared, StdCtrls, Buttons;

type
  TfrmCierreCiego = class(TForm)
    G: TStringAlignGrid;
    Q1: TQuery;
    btGrabar: TBitBtn;
    Label1: TLabel;
    QPriv: TQuery;
    QSuma: TQuery;
    Txt_TipoCierre: TEdit;
    procedure FormActivate(Sender: TObject);
    procedure btGrabarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
    procedure LlenaGrid2(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
  end;

var
  frmCierreCiego: TfrmCierreCiego;

implementation

uses Ufrmlogin;

{$R *.DFM}

procedure TfrmCierreCiego.LlenaGrid2(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 2 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
    grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    grilla.AlignCol[cols_derecha[i]]:=alRight;
    grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=2;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;
      grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;

end;
//************************************************************************************//
procedure TfrmCierreCiego.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 0 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
    grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    grilla.AlignCol[cols_derecha[i]]:=alRight;
    grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;
      grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;

end;
//************************************************************************************//
procedure TfrmCierreCiego.FormActivate(Sender: TObject);
var
  sql:string;
begin
  //BUSCAR EFECTIVO
  if MULTIPLES_CAJAS then
      sql:='select sum(f.monto) MontoSistema from fpago_mesa f, mesa m '
              +' where f.id_tipopago >= 1000 and f.id_tipopago <= 1999 '
              +' and f.id_mesa = m.id_mesa and upper(m.nombre_caja) = "'+CAJA+'"'
  else
      sql:='select sum(monto) MontoSistema from fpago_mesa '
              +' where id_tipopago >= 1000 and id_tipopago <= 1999';


  PQuery(Q1,sql,'o','Consulta tipo_pago');
  G.Cells[0,1]:='1000';
  G.Cells[1,1]:='Efectivo';
  G.Cells[2,1]:='';
  G.Cells[3,1]:=Q1.FieldByName('MontoSistema').AsString;

  sql:='select id_tipopago ID, nombre NOMBRE,"" Monto,"" MontoSistema from tipo_pago '
          +' where id_tipopago >= 2000 and id_tipopago <= 5999'
          +' order by id_tipopago';

  PQuery(Q1,sql,'o','Consulta tipo_pago');
  LlenaGrid2(G,Q1,[80,170,80,-1],[2,3]);

  G.Row:=1;
  G.Col:=2;
  G.SetFocus;
end;
//************************************************************************************//
procedure TfrmCierreCiego.btGrabarClick(Sender: TObject);
var
  i,code,id_turno:integer;
  valor:real;
  sql:string;
  id_operador:integer;
  cero:string;
  diferencia:real;
  fechaFiscal:string;
begin
  cero:='0';
  for i:=1 to G.RowCount-1 do
    if G.Cells[2,i]='' then
      G.Cells[2,i]:='0';

  for i:=1 to G.RowCount-1 do begin
    Val(G.cells[2,i], VALOR, Code);
    if (CODE<>0) then begin
      MessageDlg('Ingrese un un valor numérico para '
      +chr(VK_RETURN)+ G.cells[1,i], mtwarning,[mbOk], 0);
      G.col:=2;
      G.row:=i;
      exit;
    end;
  end;

  //TURNO
  //-------------------------
  if MULTIPLES_CAJAS then
      sql:='SELECT max(id_turno) AS elturno FROM turno WHERE fecha="'+Diafiscalbd+'"'
             +' and caja = "'+COMPUTERNAME+'"'
  else
      sql:='SELECT max(id_turno) AS elturno FROM turno WHERE fecha="'+DiafiscalBD+'"';


  PQuery(Q1,sql,'o','Turno');
  if UpperCase(Txt_TipoCierre.Text)='DIARIO' then
     id_turno:=Q1.fieldbyname('elturno').asinteger
  else
     id_turno:=Q1.fieldbyname('elturno').asinteger - 1;
  //-------------------------

  //OPERADOR
  //-------------------------
  sql:='Select id_operador '
          +'From Operador '
          +'Where Login="'+frmLogin.Edit1.Text+'" And '
          +'Clave="'+frmLogin.Edit2.text+'"';
  PQuery(QPriv,sql,'o','Consulta operador');
  id_Operador:=QPriv.FieldByName('id_operador').AsInteger;
  //-------------------------

  //COLOCAR MONTOS SISTEMA EN LA GRILLA (efectivo no se consulta ya que se colocó en el evento activate)
  for i:=2 to g.rowcount-1 do
  begin
    if MULTIPLES_CAJAS then
        sql:='select sum(monto) montosistema from fpago_mesa f, mesa m where f.id_tipopago="'+G.Cells[0,i]+'"'
                +' and f.id_mesa = m.id_mesa and upper(m.nombre_caja) = "'+CAJA+'"'
    else
        sql:='select sum(monto) montosistema from fpago_mesa where id_tipopago="'+G.Cells[0,i]+'"';

    PQuery(QSuma,sql,'o','Consulta suma montos');
    if QSuma.FieldByName('montosistema').AsFloat=0 then
      G.Cells[3,i]:='0'
    else
      G.Cells[3,i]:=QSuma.FieldByName('montosistema').AsString;

    if trim(G.Cells[3,i])='' then
      G.Cells[3,i]:='0';
  end;

  if trim(G.Cells[3,1])='' then
      G.Cells[3,1]:='0';

  if trim(G.Cells[2,1])='' then
      G.Cells[2,1]:='0';


  //INSERTAR EN CIERRE_CAJA-------------
  if MULTIPLES_CAJAS then
      sql:='delete from cierre_caja where fecha="'+DiaFiscalBD+'" and id_turno="'+IntToStr(id_turno)+'"'
              +' and upper(nombre_caja)="'+CAJA+'"'
  else
      sql:='delete from cierre_caja where fecha="'+DiaFiscalBD+'" and id_turno="'+IntToStr(id_turno)+'"';

  PQuery(Q1,sql,'e','Inserta cierre_caja');
  for i:=1 to G.RowCount-1 do
  begin
    if trim(G.Cells[3,i]) <> '' then
      diferencia:=ROUND(StrToFloat(G.Cells[2,i])-StrToFloat(G.Cells[3,i]))
    else
      diferencia:=0;

    sql:='insert into cierre_caja (fecha,id_turno,id_operador,id_tipopago,montocaja,montosistema,diferencia,nombre_caja)'
            +' values('
            +' "'+DiaFiscalBD+'",'
            +' "'+IntToStr(id_turno)+'",'
            +' "'+IntToStr(id_operador)+'",'
            +' "'+G.Cells[0,i]+'",'
            +' "'+G.Cells[2,i]+'",'
            +' "'+G.Cells[3,i]+'",'
            +' "'+FloatToStr(diferencia)+'",'
            +' "'+CAJA+'")';
    PQuery(Q1,sql,'e','Inserta cierre_caja');
  end;
  //------------------------------------


  //DIFERENCIA EN EFECTIVOS-------------
  diferencia:=0;
  //egresos
  if MULTIPLES_CAJAs then
    sql:='select sum(f.monto) montosistema from fpago_mesa f, mesa m where f.id_tipopago >= 8000 and f.id_tipopago <= 8999'
            +' and f.id_mesa = m.id_mesa and upper(m.nombre_caja) = "'+CAJA+'"'
  else
      sql:='select sum(monto) montosistema from fpago_mesa where id_tipopago >= 8000 and id_tipopago <= 8999';

  PQuery(QSuma,sql,'o','Consulta egresos');
  diferencia:=diferencia+QSuma.FieldByName('montosistema').AsFloat;
  //los_egresos:=QSuma.FieldByName('montosistema').AsFloat;

  //descuentos
  if MULTIPLES_CAJAS then
      sql:='select sum(f.monto) montosistema from fpago_mesa f, mesa m where f.id_tipopago >= 7000 and f.id_tipopago <= 7999'
            +' and f.id_mesa = m.id_mesa and upper(m.nombre_caja) = "'+CAJA+'"'
  else
      sql:='select sum(monto) montosistema from fpago_mesa where id_tipopago >= 7000 and id_tipopago <= 7999';

  PQuery(QSuma,sql,'o','Consulta diferencias otros doc.');
  diferencia:=diferencia+QSuma.FieldByName('montosistema').AsFloat;

  diferencia:=StrToFloat(G.Cells[2,1])-diferencia-StrToFloat(G.Cells[3,1]);

  if MULTIPLES_CAJAS then
      sql:='update cierre_caja set diferencia="'+FloatToStr(diferencia)+'" where id_tipopago=1000'
              +' and upper(nombre_caja)="'+CAJA+'"'
  else
      sql:='update cierre_caja set diferencia="'+FloatToStr(diferencia)+'" where id_tipopago=1000';

  PQuery(Q1,sql,'e','Actualiza efectivo');
  //------------------------------------
  Application.ProcessMessages;
  Close;
  Exit;
end;
//************************************************************************************//

end.
