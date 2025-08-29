unit funciones;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Button2: TButton;
    Edit3: TEdit;
    Edit4: TEdit;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function fnFiscalCierreRealizado(fec_actual,hora_actual,fec_apertura,hora_apertura:string):boolean;
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
  ShortTimeFormat:='yyyy-mm-dd';
  edit1.text:=FormatDateTime('yyyy-mm-dd hh:mm:ss',now());
  
  edit2.text:=FloatTostr(TimeStampToMSecs(DateTimeToTimeStamp(StrToDateTime(edit1.text))));
end;

procedure TForm1.Button2Click(Sender: TObject);
var fecha_apertura,fecha_actual:Tdatetime;

begin

  if fnFiscalCierreRealizado(edit1.text,edit2.text,edit3.text,edit4.text) then
    showmessage('si')
  else
    showmessage('no');
end;

function TForm1.fnFiscalCierreRealizado(fec_actual,hora_actual,fec_apertura,hora_apertura:string):boolean;
var fecha_apertura,fecha_actual:Tdatetime;
    yyyy,mes,dd,  hh,min,ss:string;
    stamp_apertura, stamp_actual:string;
    i,code:integer;
    ok:boolean;
begin
  ok:=true;

  If (length(fec_actual)<>6) and (length(fec_actual)<>0) then ok:=false;
  If (length(hora_actual)<>6) and (length(hora_actual)<>0) then ok:=false;
  If (length(fec_apertura)<>6) and (length(fec_apertura)<>0) then ok:=false;
  If (length(hora_apertura)<>6) and (length(hora_apertura)<>0) then ok:=false;

  val(fec_actual,i,code);
  if (code<>0) and (fec_actual<>'') then ok:=false;
  val(hora_actual,i,code);
  if (code<>0) and (hora_actual<>'') then ok:=false;
  val(fec_apertura,i,code);
  if (code<>0) and (fec_apertura<>'') then ok:=false;
  val(hora_apertura,i,code);
  if (code<>0) and (hora_apertura<>'') then ok:=false;

  if not ok then begin
    showmessage('HUBO UN PROBLEMA AL RECUPERAR FECHAS y HORAS DE LA IMPRESORA FISCAL.');
    result:=false;
    exit;
  end;

  if trim(fec_apertura)='' then begin
    result:=true;
    exit;
  end;

  if (fec_actual<>'') and (hora_actual<>'') and (fec_apertura<>'') and (hora_apertura<>'') then begin
    yyyy:='20'+copy(fec_actual,5,2);
    mes:=copy(fec_actual,3,2);
    dd:=copy(fec_actual,1,2);
    hh:=copy(hora_actual,1,2);
    min:=copy(hora_actual,3,2);
    ss:=copy(hora_actual,5,2);
    fecha_actual:=StrToDateTime(dd+'/'+mes+'/'+yyyy+' '+hh+':'+min+':'+ss);

    yyyy:='20'+copy(fec_apertura,5,2);
    mes:=copy(fec_apertura,3,2);
    dd:=copy(fec_apertura,1,2);
    hh:=copy(hora_apertura,1,2);
    min:=copy(hora_apertura,3,2);
    ss:=copy(hora_apertura,5,2);
    fecha_apertura:=StrToDateTime(dd+'/'+mes+'/'+yyyy+' '+hh+':'+min+':'+ss);

    stamp_apertura:=FloatTostr(TimeStampToMSecs(DateTimeToTimeStamp(fecha_apertura)));
    stamp_actual:=FloatTostr(TimeStampToMSecs(DateTimeToTimeStamp(fecha_actual)));

    If StrToFloat(stamp_actual)-StrToFloat(stamp_apertura) > 86400000 then
      result:=false
    else
      result:=true;
  end else
    result:=true;

end;

end.
