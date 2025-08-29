unit UFrmFiltroFpagoRes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables,ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,shared;

type
  TFrmFiltroFPagoRes = class(TForm)
    Button1: TButton;
    Panel3: TPanel;
    Button2: TButton;
    Label5: TLabel;
    FechaDesde: TDateTimePicker;
    Hola: TButton;
    Pbar: TProgressBar;
    FechaHasta: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1Click(Sender: TObject);
    procedure buscar(id:integer);
    procedure HolaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroFPagoRes: TFrmFiltroFPagoRes;
  d:integer;
implementation

uses UFrmRptFPagoRes, DmBD;



{$R *.DFM}


Function Ano(fecha:String):String;
var
   aux:String;
   i: integer;
begin
   for i:=1 to 2 do
   begin
     while(fecha[1]<>'/')do
     delete(fecha,1,1);
     delete(fecha,1,1);
   end;
   aux:=copy(fecha,1,length(fecha));
   Result:=aux;
end;

Function Mes(fecha:String):String;
var
   aux:String;
begin
   aux:='';
   while(fecha[1]<>'/')do
   delete(fecha,1,1);
   delete(fecha,1,1);
   aux:=copy(fecha,1,pos('/',fecha)-1);
   if length(aux)<2 then aux:='0'+aux;
   Result:=aux;
end;

Function Dia(fecha:String):String;
var
   aux:String;
begin
   aux:='';
   aux:=copy(fecha,1,pos('/',fecha)-1);
   if length(aux)<2 then aux:='0'+aux;
   Result:=aux;
end;

procedure TFrmFiltroFPagoRes.buscar(id:integer);
begin
//buscar en tmp
// tmp.FindKey([id]);
end;

procedure TFrmFiltroFPagoRes.Button1Click(Sender: TObject);
var
FBD,Frep,s: string;
begin

   Application.CreateForm(TFrmRptFPagoRes,FrmRptFPagoRes);
   ShortDateFormat:='DD/MM/YYYY';
   FrmRptFPagoRes.fecha.caption:=fechach(Fechadesde.date)+' - '+ fechach(Fechahasta.date);
   ShortDateFormat:='MM/DD/YYYY';
     s:='delete from RptFpagoRes';
     PQuery(ModuloBD.qvacia,s,'e','FPagoRes:Limpio tabla');
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist fp, mesaHist m'
         +' where fp.id_mesa=m.id_mesa and m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago=1000'
         +' group  by m.fecha,m.id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Efectivo');
     if (ModuloBD.qvacia.fieldbyname('Monto').asString='') then
      showmessage('Rango seleccionado sin información')
     else begin
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='insert into RptFpagoRes (fecha,id_turno,Efectivo) values ('
       + '"'+ModuloBD.qvacia.fieldbyname('fecha').asString +'",'
       + ModuloBD.qvacia.fieldbyname('id_turno').asString+','
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +')';
      PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //DOLAR
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist fp, mesaHist m'
         +' where fp.id_mesa=m.id_mesa and m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago=1001'
         +' group  by m.fecha,m.id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set Dolar='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //CHEQUE
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'   m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago>=2000 and id_tipoPago<=2999 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set Cheque='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //TARJETA1
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'  m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago=3001 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set Tarjeta1='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;

       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //TARJETA2
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'  m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago=3002 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set Tarjeta2='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //TARJETA3
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'  m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago=3003 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set Tarjeta3='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //TARJETA3
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'  m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago=3004 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set Tarjeta4='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;

     //CH_RESTAURANTE
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'  m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago=4000 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set Ch_rest='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //sodexo
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'  m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago=4001 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set sodehxo='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //CONVENIO
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'  m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago>=5000 and id_tipoPago<=5999 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set Convenio='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //DESCTO
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'   m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago>=6000 and id_tipoPago<=6999 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set descto='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
     //PROPINA
     s:='Select m.fecha,m.id_turno,sum(monto) as monto from Fpago_MesaHist '
         +' fp, Mesahist m where fp.id_mesa=m.id_mesa and '
         +'  m.fecha>="'+  fechabd(FEchaDesde.date)+'"'
         +' and m.fecha<="'+ fechabd(FEchaHasta.date)+'"'
         +' and id_tipoPago>=7000 and id_tipoPago<=7999 '
         +' group  by m.fecha,id_turno';
     PQuery(ModuloBD.qvacia,s,'o','FPagoRes:Cheque');
     while not ModuloBD.qvacia.eof do begin
       Pbar.stepit;
       s:='update RptFpagoRes set propina='
       + ModuloBD.qvacia.fieldbyname('Monto').asString
       +' where fecha="'+ModuloBD.qvacia.fieldbyname('fecha').asString+'"'
       +' and id_turno='+ModuloBD.qvacia.fieldbyname('id_turno').asString;
       ;
      if (ModuloBD.qvacia.fieldbyname('Monto').asString<>'') then
        PQuery(ModuloBD.qvacia1,s,'e','FPagoRes:Efectivo');
      ModuloBD.qvacia.next;
      end;
   FrmRptFPagoRes.query1.close;
   with FrmRptFPagoRes.query1 do begin
   sql.clear;
   sql.add('SELECT  * FROM RptFpagoRes');
   end;
   FrmRptFPagoRes.query1.open;
   ShortDateFormat:='DD/MM/YYYY';
   FrmRptFPagoRes.qr.preview;
   end; //if sin información
end;


 procedure TFrmFiltroFPagoRes.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroFPagoRes.FormActivate(Sender: TObject);
begin
ShortDateFormat:='DD/MM/YYYY';
Pbar.position:=0;
end;

procedure TFrmFiltroFPagoRes.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroFPagoRes.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroFPagoRes.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroFPagoRes.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroFPagoRes.CheckBox1Click(Sender: TObject);
begin
{if d=0 then begin
if checkbox1.checked=true then
     DBLookupComboBox1.enabled:=true
 else
     DBLookupComboBox1.enabled:=false;
   checkbox4.checked:=false;
end;}
end;

procedure TFrmFiltroFPagoRes.HolaClick(Sender: TObject);
begin
Application.HelpJump('mesa');
end;

procedure TFrmFiltroFPagoRes.FormCreate(Sender: TObject);
begin
   setformats;
   Fechadesde.date:=date;
   Fechahasta.date:=date;

end;

end.
