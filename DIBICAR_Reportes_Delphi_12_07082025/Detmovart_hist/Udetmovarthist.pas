unit Udetmovarthist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, ComCtrls, ExtCtrls, Data.Win.ADODB, Shared;

type
  TfrmDetmovarthist = class(TForm)
    btn_modo1: TButton;
    Fecha: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Button2: TButton;
    progreso: TLabel;
    btn_modo2: TButton;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    tiempo: TLabel;
    Label7: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btn_modo2Click(Sender: TObject);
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

uses DmBD;

{$R *.DFM}

procedure TfrmDetmovarthist.FormCreate(Sender: TObject);
begin
//  Fecha.date := date - 90;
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
  hora_inicio:=time;

  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='YYYY-MM-DD';

  s:='select max(id_mov) as maximo from movart where fecha <= '''
        +DateToStr(Fecha.date)+''''
        +' and tipo = 0';
  PQueryADO(ModuloBD.qSS5,s,'o','');
  If not ModuloBD.qSS5.eof then
        If trim(ModuloBD.qSS5.fieldbyname('maximo').asstring) <> '' then begin
                id_mov:=ModuloBD.qSS5.fieldbyname('maximo').asstring;

                progreso.Caption:='Transfiriendo a movart_hist';

                s:=' insert into movart_hist select * from movart where id_mov < '''+id_mov+'''';
                PQueryADO(ModuloBD.qSS5,s,'e','');

                progreso.Caption:='borrando datos en movart';

                s:=' delete from movart where id_mov < '''+id_mov+'''';
                PQueryADO(ModuloBD.qSS5,s,'e','');

                // detmovart
                {s:='set IDENTITY_INSERT detmovart_hist ON';
                PQueryADO(ModuloBD.qSS5,s,'e','');}

                s:='insert into detmovart_hist select * from detmovart where id_mov < '''+id_mov+'''';
                PQueryADO(ModuloBD.qSS5,s,'e','');

                s:=' delete from detmovart where id_mov < '+id_mov;
                PQueryADO(ModuloBD.qSS5,s,'e','');
  end;

  progreso.Caption:='Proceso Completado';
end;

end.
