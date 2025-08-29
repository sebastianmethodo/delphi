unit uGeneraBoletas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, ComCtrls;

type
  TForm1 = class(TForm)
    Q1: TQuery;
    Database1: TDatabase;
    Q2: TQuery;
    Boton: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Q3: TQuery;
    Bar: TProgressBar;
    procedure BotonClick(Sender: TObject);
  private
    { Private declarations }
    procedure ReparaBoletas(dia:string);
    Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

Function TForm1.PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
var
arch:textfile;
q:TQuery;
begin
  Query.SQL.Clear;
  Query.SQL.Add(sql);
  PQuery:=true;
  try
    if tipo='o' then
      Query.Open;
    if tipo='e' then
      Query.ExecSQL;
//    Writeln(arch,'Fecha: '+DateTimeToStr(Now)+' SQL: '+sql);
  except
    on E:EDBEngineError do begin
                                {MessageDlg('El programa ha realizado una operación no válida. Por Favor, notifique a su distribuidor'+chr(VK_RETURN)+
                                           'NO SE PODRÁ REALIZAR CIERRE', mtWarning, [mbOk], 0);}
                                AssignFile(arch,'vigilante.txt');
                                {$i-}
                                append(arch);
                                {$i+}
                                if IOResult<>0 then
                                    Rewrite(arch);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'Fecha: '+DateTimeToStr(Now));
                                Writeln(arch,'Nombre Query: '+query.name);
                                Writeln(arch,'Sentencia: '+sql);
                                Writeln(arch,'');
                                Writeln(arch,'Mensaje Error: ');
                                Writeln(arch,E.message);
                                Writeln(arch,'');
                                Writeln(arch,'Acción Realizada: '+encasodeerror);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'');
                                CloseFile(arch);
                                Pquery:=false;
                               { Query.sql.clear;
                                Query.sql.add('update Conf_sistema set error=true');
                                Query.execsql;}

                           end;
  end;

end;

procedure TForm1.BotonClick(Sender: TObject);
VAR S:STRING;
begin
  s:='CREATE TABLE boletas_tmp ( '
     +' DFECHA date default NULL, '
     +' NCAJA int(11) default NULL, '
     +' NMONTO float(11,0) default NULL, '
     +' NBOLEINI float(11,0) default NULL, '
     +' NBOLEFIN float(11,0) default NULL, '
     +' CLOCAL char(3) default NULL, '
     +' id_turno int(11) default NULL, '
     +' id int(11) NOT NULL auto_increment, '
     +'  PRIMARY KEY  (id) '
     +' ) TYPE=InnoDB; ';

  PQuery(Q1,s,'e','Generacion Tabla Boletas ');

  s:='delete from boletas_tmp';
  PQuery(Q1,s,'e','Generacion Tabla Boletas ');

  s:='select count(distinct(fecha)) cuantos from docto_cliente order by fecha';
  PQuery(Q3,s,'o','Generacion Tabla Boletas ');

  Bar.Max:=Q3.fieldbyname('cuantos').asinteger;
  Bar.Position:=0;

  s:='select distinct(fecha) fecha from docto_cliente order by fecha';
  PQuery(Q3,s,'o','Generacion Tabla Boletas ');

  Boton.Enabled:=false;

  While not Q3.eof do begin
    ReparaBoletas(Q3.fieldbyname('fecha').asstring);
    Bar.StepIt;
    Q3.next;
  end;

  Form1.Caption:='PROCESO FINALIZADO. . . ';
  showmessage('Revise resultados en BOLETAS_TMP');
  Boton.Enabled:=true;

end;

procedure tform1.ReparaBoletas(dia:string);
var s, CodLocal, ini_documento, ini_tipodocto, documento:string;
    turno:integer;
    Acumula:integer;
    ini_ndocto, ndocto, monto, count:integer;
    inicio_seteado:boolean;


begin



  s:='select codigo FROM conf_sistema';
  PQuery(Q1,s,'o','Generacion Tabla Boletas ');

  CodLocal:=Q1.fieldbyname('codigo').asString;
  if CodLocal='' then
    Codlocal:='-';

  ShortDateFormat:='yyyy-mm-dd';

  //------------------------------------------


  For turno:=1 to 6 do begin  // 6 turnos
    s:=' select '
      +'   t.id_tipodocto,t.documento as tipo_docto,Monto as nmonto,m.ndocto as ndoc,m.id_turno '
      +' from '
      +'   docto_cliente m, '
      +'   tipo_docto t '
      +' where '
      +'   m.id_tipodocto=t.id_tipodocto and '
      +'   m.fecha="'+dia+'" and'
      +'   m.id_turno='+IntTostr(turno)
      +' order by '
      +'   t.id_tipoDocto, m.ndocto, t.tipo_docto';

    PQuery(Q1,s,'o','');

    count:=0;
    Acumula:=0;
    inicio_seteado:=false;
    while not Q1.eof do begin
      application.ProcessMessages;
      Form1.Caption:='TRABAJANDO. . . ';

      count:=count+1;

      If not inicio_seteado then begin
        ini_tipodocto:=Q1.fieldbyname('id_tipodocto').asstring;
        ini_ndocto:=Q1.fieldbyname('ndoc').asinteger;
        ini_documento:=Q1.fieldbyname('tipo_docto').asstring; // documento
        inicio_seteado:=true;
      end;



      ndocto:=Q1.fieldbyname('ndoc').asinteger;
      documento:=Q1.fieldbyname('tipo_docto').asstring; // documento
      monto:=Q1.fieldbyname('nmonto').asinteger;
      Acumula:=Acumula + Q1.fieldbyname('nmonto').asinteger;

      Q1.next;

      If (Q1.fieldbyname('tipo_docto').asstring <> documento) then begin  // cambio de documento
        s:='Insert into BOLETAS_tmp (dfecha,id_turno,ncaja,nmonto,nboleini,nbolefin,clocal) VALUES ('
          + '"'+ dia +'",'
          + IntTostr(turno)+',' //id_turno
          + ini_tipodocto+','
          + FloatToStr(Acumula)+','
          + IntToStr(ini_ndocto)+','
          + IntToStr(ndocto)+',"'
          + CodLocal+'")';
          PQuery(Q2,s,'e','Generacion Tabla Boletas');

          inicio_seteado:=false;
          Acumula:=0;
      end
      else
      If (Q1.fieldbyname('ndoc').asinteger - ndocto) > 10 then begin  // en el mismo docto, salto de correlativo
        s:='Insert into BOLETAS_tmp (dfecha,id_turno,ncaja,nmonto,nboleini,nbolefin,clocal) VALUES ('
          + '"'+ dia +'",'
          + IntTostr(turno)+',' //id_turno
          + ini_tipodocto+','
          + FloatToStr(Acumula)+','
          + IntToStr(ini_ndocto)+','
          + IntToStr(ndocto)+',"'
          + CodLocal+'")';
          PQuery(Q2,s,'e','Generacion Tabla Boletas');

          inicio_seteado:=false;
          Acumula:=0;
      end;

      If Q1.RecordCount = count then begin
        s:='Insert into BOLETAS_tmp (dfecha,id_turno,ncaja,nmonto,nboleini,nbolefin,clocal) VALUES ('
          + '"'+ dia +'",'
          + IntTostr(turno)+',' //id_turno
          + ini_tipodocto+','
          + FloatToStr(Acumula)+','
          + IntToStr(ini_ndocto)+','
          + IntToStr(ndocto)+',"'
          + CodLocal+'")';
          PQuery(Q2,s,'e','Generacion Tabla Boletas');

          inicio_seteado:=false;
          Acumula:=0;
      end;


    end;

  end;



end;

end.
