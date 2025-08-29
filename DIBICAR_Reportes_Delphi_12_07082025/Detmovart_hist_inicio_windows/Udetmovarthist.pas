unit Udetmovarthist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, ComCtrls, ExtCtrls, DigClock;

type
  TfrmDetmovarthist = class(TForm)
    btn_modo1: TButton;
    Q1: TQuery;
    Fecha: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Q2: TQuery;
    Bar: TProgressBar;
    Label3: TLabel;
    Button2: TButton;
    bdpos: TDatabase;
    progreso: TLabel;
    btn_modo2: TButton;
    Timer1: TTimer;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    tiempo: TLabel;
    Label7: TLabel;
    procedure btn_modo1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btn_modo2Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDetmovarthist: TfrmDetmovarthist;
  trabajando:boolean;
  hora_inicio:Ttime;

implementation

{$R *.DFM}

procedure TfrmDetmovarthist.btn_modo1Click(Sender: TObject);
var s, id_mov:string;
    existe:boolean;
    conta:real;
begin

  s:='show tables from bdpos';
  Q1.SQL.Clear;
  Q1.sql.Add(s);
  Q1.open;

  existe:=false;
  while not Q1.eof do begin
    If Q1.fieldbyname('tables_in_bdpos').asstring = 'detmovart_hist' then
      existe := true;
    Q1.next;
  end;

  if not existe then begin
    s:='CREATE TABLE detmovart_hist ('
    +'ID_detmovart int(11) NOT NULL auto_increment,'
    +'ID_mov int(11) default NULL,'
    +'id_tipo int(11) default NULL,'
    +'nmov int(11) default NULL,'
    +'ID_articulo int(11) default NULL,'
    +'PrecioUnit float default NULL,'
    +'Cant float default NULL,'
    +'enStock float default NULL,'
    +'ID_bodOrigen int(11) default NULL,'
    +'ID_bodDestino int(11) default NULL,'
    +'Mov int(11) default NULL,'
    +'saldo float default NULL,'
    +'debe float default NULL,'
    +'haber float default NULL,'
    +'Total float default NULL,'
    +'CostoUnitAnt float default NULL,'
    +'StockAnt float default NULL,'
    +'id_bodega int(11) default NULL,'
    +'costounit float default NULL,'
    +'id_centroingreso int(11) default NULL,'
    +'Borigen varchar(50) default NULL,'
    +'BDestino varchar(50) default NULL,'
    +'ID_ART_PRODUCIDO int(11) default NULL,'
    +'PRIMARY KEY  (ID_detmovart),'
    +'KEY idx_articulo (ID_articulo),'
    +'KEY idx_id_mov (ID_mov),'
    +'KEY idx_id_articulo (ID_articulo)'
    +') TYPE=InnoDB;';
    Q1.SQL.Clear;
    Q1.sql.Add(s);
    try
      Q1.ExecSql;
    except
      showmessage('No se pudo crear la tabla detmovart_hist.');
      exit;
    end;
  end;

  DateSeparator:='-';
  ShortDateFormat:='YYYY-MM-DD';

  s:='select min(id_mov) as minimo from movart where fecha = "'+DateToStr(Fecha.date)+'"';
  Q1.SQL.Clear;
  Q1.sql.Add(s);
  try
    Q1.open;
  except
    showmessage('No se pudo accesar la tabla movart.');
    exit;
  end;

  If not Q1.eof then begin
    If trim(Q1.fieldbyname('minimo').asstring) <> '' then begin
      id_mov:=Q1.fieldbyname('minimo').asstring;

      s:=' select ID_detmovart, ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, enStock, ID_bodOrigen, ID_bodDestino, Mov, saldo, debe, haber, Total, CostoUnitAnt, StockAnt, id_bodega, costounit, id_centroingreso, Borigen, BDestino, id_art_producido  '
        +' from detmovart where id_mov < "'+id_mov+'"';
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.open;
      except
        showmessage('Error al accesar la tabla movart.');
        exit;
      end;

      bar.Max:=Q1.RecordCount;
      bar.position:=0;
      conta:=1;

      While not Q1.eof do begin

        s:='INSERT INTO detmovart_hist (ID_detmovart, ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, '
        +'enStock, ID_bodOrigen, ID_bodDestino, Mov, saldo, debe, haber, Total, CostoUnitAnt, StockAnt, '
        +'id_bodega, costounit, id_centroingreso, Borigen, BDestino, id_art_producido) VALUES ('
        +'"'+Q1.fieldbyname('ID_detmovart').asstring+'",'
        +'"'+Q1.fieldbyname('ID_mov').asstring+'",'
        +'"'+Q1.fieldbyname('id_tipo').asstring+'",'
        +'"'+Q1.fieldbyname('nmov').asstring+'",'
        +'"'+Q1.fieldbyname('ID_articulo').asstring+'",'
        +'"'+Q1.fieldbyname('PrecioUnit').asstring+'",'
        +'"'+Q1.fieldbyname('Cant').asstring+'",'
        +'"'+Q1.fieldbyname('enStock').asstring+'",'
        +'"'+Q1.fieldbyname('ID_bodOrigen').asstring+'",'
        +'"'+Q1.fieldbyname('ID_bodDestino').asstring+'",'
        +'"'+Q1.fieldbyname('Mov').asstring+'",'
        +'"'+Q1.fieldbyname('saldo').asstring+'",'
        +'"'+Q1.fieldbyname('debe').asstring+'",'
        +'"'+Q1.fieldbyname('haber').asstring+'",'
        +'"'+Q1.fieldbyname('Total').asstring+'",'
        +'"'+Q1.fieldbyname('CostoUnitAnt').asstring+'",'
        +'"'+Q1.fieldbyname('StockAnt').asstring+'",'
        +'"'+Q1.fieldbyname('id_bodega').asstring+'",'
        +'"'+Q1.fieldbyname('costounit').asstring+'",'
        +'"'+Q1.fieldbyname('id_centroingreso').asstring+'",'
        +'"'+Q1.fieldbyname('Borigen').asstring+'",'
        +'"'+Q1.fieldbyname('BDestino').asstring+'",'
        +'"'+Q1.fieldbyname('id_art_producido').asstring+'");';

        Q2.sql.clear;
        Q2.sql.add(s);
        try
          Q2.ExecSQL;

          s:='delete from detmovart where id_detmovart='+Q1.fieldbyname('ID_detmovart').asstring;
          Q2.sql.clear;
          Q2.sql.add(s);
          try
            Q2.ExecSQL;
          except
            showmessage('Error borrando dato en detmovart. id_detmovart: '+Q1.fieldbyname('ID_detmovart').asstring);
            s:='delete from detmovart_hist where id_detmovart='+Q1.fieldbyname('ID_detmovart').asstring;
            Q2.sql.clear;
            Q2.sql.add(s);
            try
              Q2.ExecSQL;
            except
              exit;
            end;

            exit;
          end;

        except
          showmessage('Error insertando dato en detmovart_hist. id_detmovart: '+Q1.fieldbyname('ID_detmovart').asstring);
          exit;
        end;


        progreso.Caption:=Format('%8.0f',[conta])+' de '+IntToStr(Q1.recordcount)+' registros';
        application.ProcessMessages;
        bar.StepIt;
        conta:=conta+1;
        Q1.next;
      end;

    end;
  end;


  showmessage('Proceso completado');
end;

procedure TfrmDetmovarthist.FormCreate(Sender: TObject);
var s:string;
begin
  s:='select valor from parametro where codigo=39';
  Q1.SQL.Clear;
  Q1.sql.Add(s);
  Q1.open;

  if not Q1.eof then begin
    If trim(Q1.FieldByName('valor').asstring)<>'' then
      Fecha.date := date - Q1.FieldByName('valor').asinteger*30;
  end else
    Fecha.date := date - 180;

  trabajando:=false;
end;

procedure TfrmDetmovarthist.Button2Click(Sender: TObject);
begin
  application.terminate;
end;

procedure TfrmDetmovarthist.btn_modo2Click(Sender: TObject);
var s, id_mov, id_detmovart:string;
    existe:boolean;
    ok:boolean;
begin

  trabajando:=true;
  hora_inicio:=time;

  s:='show tables from bdpos';
  Q1.SQL.Clear;
  Q1.sql.Add(s);
  Q1.open;

  existe:=false;
  while not Q1.eof do begin
    If Q1.fieldbyname('tables_in_bdpos').asstring = 'detmovart_hist' then
      existe := true;
    Q1.next;
  end;

  if not existe then begin
    s:='CREATE TABLE detmovart_hist ('
    +'ID_detmovart int(11) NOT NULL auto_increment,'
    +'ID_mov int(11) default NULL,'
    +'id_tipo int(11) default NULL,'
    +'nmov int(11) default NULL,'
    +'ID_articulo int(11) default NULL,'
    +'PrecioUnit float default NULL,'
    +'Cant float default NULL,'
    +'enStock float default NULL,'
    +'ID_bodOrigen int(11) default NULL,'
    +'ID_bodDestino int(11) default NULL,'
    +'Mov int(11) default NULL,'
    +'saldo float default NULL,'
    +'debe float default NULL,'
    +'haber float default NULL,'
    +'Total float default NULL,'
    +'CostoUnitAnt float default NULL,'
    +'StockAnt float default NULL,'
    +'id_bodega int(11) default NULL,'
    +'costounit float default NULL,'
    +'id_centroingreso int(11) default NULL,'
    +'Borigen varchar(50) default NULL,'
    +'BDestino varchar(50) default NULL,'
    +'ID_ART_PRODUCIDO int(11) default NULL,'
    +'PRIMARY KEY  (ID_detmovart),'
    +'KEY idx_articulo (ID_articulo),'
    +'KEY idx_id_mov (ID_mov),'
    +'KEY idx_id_articulo (ID_articulo)'
    +') TYPE=InnoDB;';
    Q1.SQL.Clear;
    Q1.sql.Add(s);
    try
      Q1.ExecSql;
    except
      showmessage('No se pudo crear la tabla detmovart_hist.');
      trabajando:=false;
      exit;
    end;
  end;

  //----- creacion de campo adicional ----
  s:='show fields from detmovart_hist';
  Q1.SQL.Clear;
  Q1.sql.Add(s);
  try
    Q1.open;
  except
  end;

  ok:=false;
  while not q1.eof do begin
    if q1.fieldbyname('field').asstring='ID_ART_PRODUCIDO' then
      ok :=true;

    q1.next;
  end;

  if not ok then begin
    s:='alter table detmovart_hist add ID_ART_PRODUCIDO int(11) default NULL';
    Q1.SQL.Clear;
    Q1.sql.Add(s);
    try
      Q1.execsql;
    except
    end;
  end;

  //-------------------------------------------------

  s:='show tables from bdpos';
  Q1.SQL.Clear;
  Q1.sql.Add(s);
  Q1.open;

  existe:=false;
  while not Q1.eof do begin
    If Q1.fieldbyname('tables_in_bdpos').asstring = 'movart_hist' then
      existe := true;
    Q1.next;
  end;

  if not existe then begin
    s:=' CREATE TABLE movart_hist ('
      +' ID_mov int(11) default NULL,'
      +' descripcion varchar(50) default NULL,'
      +' fecha date default NULL,'
      +' borigen varchar(50) default NULL,'
      +' bdestino varchar(50) default NULL,'
      +' tipo int(11) default NULL,'
      +' KEY id_mov (ID_mov)'
      +' ) TYPE=InnoDB;';
    Q1.SQL.Clear;
    Q1.sql.Add(s);
    try
      Q1.ExecSql;
    except
      showmessage('No se pudo crear la tabla movart_hist.');
      trabajando:=false;
      exit;
    end;
  end;

  DateSeparator:='-';
  ShortDateFormat:='YYYY-MM-DD';

  s:='select max(id_mov) as maximo from movart where fecha <= "'+DateToStr(Fecha.date)+'"';

  Q1.SQL.Clear;
  Q1.sql.Add(s);
  try
    Q1.open;
  except
    showmessage('No se pudo accesar la tabla movart.');
    trabajando:=false;
    exit;
  end;

  bar.Max:=100;
  bar.position:=0;

  If not Q1.eof then begin
    If trim(Q1.fieldbyname('maximo').asstring) <> '' then begin
      id_mov:=Q1.fieldbyname('maximo').asstring;

      s:=' start transaction;';
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.execsql;
      except
        showmessage('Error de inicio de transaccion.');
        trabajando:=false;
        exit;
      end;

      progreso.Caption:='Transfiriendo a movart_hist';
      application.ProcessMessages;

      s:=' insert into movart_hist select * from movart where id_mov <= "'+id_mov+'"';
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.execsql;
      except
        on E: Exception do begin
          showmessage('Error al transferir datos a la tabla movart_hist.'+chr(13)+E.Message);
          progreso.Caption:='realizando RollBack';
          s:=' rollback;';
          Q1.SQL.Clear;
          Q1.sql.Add(s);
          Q1.execsql;

          trabajando:=false;
          exit;
        end;
      end;

      progreso.Caption:='borrando datos en movart';
      application.processmessages;

      s:=' delete quick from movart where id_mov <= "'+id_mov+'"';
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.execsql;
      except
        on E: Exception do begin
          showmessage('Error al eliminar registros de la tabla movart.'+chr(13)+E.Message);
          progreso.Caption:='realizando RollBack';
          s:=' rollback;';
          Q1.SQL.Clear;
          Q1.sql.Add(s);
          Q1.execsql;
          trabajando:=false;
          exit;
        end;
      end;

      progreso.Caption:='Optimizando tabla movart';
      application.processmessages;

      s:=' optimize table movart';
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.execsql;
      except
      end;

      progreso.Caption:='Transfiriendo a detmovart_hist';
      application.processmessages;
      // detmovart

      s:=' insert into detmovart_hist select * from detmovart where id_mov <= "'+id_mov+'"';
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.execsql;
      except
        on E: Exception do begin
          showmessage('Error al transferir datos a la tabla detmovart_hist.'+chr(13)+E.Message);
          progreso.Caption:='realizando Rollback';
          s:=' rollback;';
          Q1.SQL.Clear;
          Q1.sql.Add(s);
          Q1.execsql;

          trabajando:=false;
          exit;
        end;
      end;

      application.processmessages;

      progreso.Caption:='Eliminando registros detmovart';
      application.ProcessMessages;

      s:=' delete quick from detmovart where id_mov <= '+id_mov;
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.execsql;
      except
        on E: Exception do begin
          showmessage('Error al eliminar registros de la tabla detmovart.'+chr(13)+E.Message);
          progreso.Caption:='realizando RollBack';
          s:=' rollback;';
          Q1.SQL.Clear;
          Q1.sql.Add(s);
          Q1.execsql;
          trabajando:=false;
          exit;
        end;
      end;


      progreso.Caption:='Optimizando tabla detmovart';
      application.processmessages;

      s:=' optimize table detmovart';
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.execsql;
      except
      end;

      

      application.processmessages;

      s:=' commit;';
      Q1.SQL.Clear;
      Q1.sql.Add(s);
      try
        Q1.execsql;
      except
        on E: Exception do begin
          showmessage('Error de fin de transaccion.'+chr(13)+E.Message);
          progreso.Caption:='realizando RollBack';
          s:=' rollback;';
          Q1.SQL.Clear;
          Q1.sql.Add(s);
          Q1.execsql;
          trabajando:=false;
          exit;
        end;
      end;

      bar.Position:=100;
    end;
  end;


  trabajando:=false;
  progreso.Caption:='Proceso Completado';
  //showmessage('PROCESO COMPLETADO.');

end;

procedure TfrmDetmovarthist.Timer1Timer(Sender: TObject);
begin
  if trabajando then begin
    tiempo.Caption:=TimeTostr(time-hora_inicio);
    application.ProcessMessages;
  end;
end;

procedure TfrmDetmovarthist.FormShow(Sender: TObject);
begin
  btn_modo2.Click;
  frmDetMovartHist.close;
end;

end.
