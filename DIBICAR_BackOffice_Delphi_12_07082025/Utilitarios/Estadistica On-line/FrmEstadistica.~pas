unit FrmEstadistica;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, DBTables, ExtCtrls,shared;

type
  TForm1 = class(TForm)
    Timer: TTimer;
    Qconsulta: TQuery;
    BtnActualizar: TBitBtn;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    auto1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    auto2: TStaticText;
    StaticText5: TStaticText;
    auto3: TStaticText;
    StaticText7: TStaticText;
    auto4: TStaticText;
    StaticText11: TStaticText;
    rest: TStaticText;
    StaticText13: TStaticText;
    lbltotauto: TStaticText;
    StaticText15: TStaticText;
    lbltotRest: TStaticText;
    Label3: TLabel;
    Shape1: TShape;
    Label1: TLabel;
    lblFecha: TLabel;
    Label4: TLabel;
    lblHora: TLabel;
    procedure BtnActualizarClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.BtnActualizarClick(Sender: TObject);
var s:string;
    totAuto:real;
begin
  lblHora.caption:=TimeToStr(time);
  s:='select count(id_mesa) as Servicios from mesa m, operador o where '
   +'   m.creador=o.id_operador '
   +' and o.id_centroIngreso=1';
  PQuery(Qconsulta,s,'o','Estadisticas:autos1');
  auto1.caption:=Qconsulta.fieldbyname('Servicios').asString;
  TotAuto:=TotAuto+Qconsulta.fieldbyname('Servicios').asFloat;

  s:='select count(id_mesa) as Servicios from mesa m, operador o where '
   +'   m.creador=o.id_operador '
   +' and o.id_centroIngreso=2';
  PQuery(Qconsulta,s,'o','Estadisticas:autos1');
  auto2.caption:=Qconsulta.fieldbyname('Servicios').asString;
  TotAuto:=TotAuto+Qconsulta.fieldbyname('Servicios').asFloat;

  s:='select count(id_mesa) as Servicios from mesa m, operador o where '
   +'   m.creador=o.id_operador '
   +' and o.id_centroIngreso=3';
  PQuery(Qconsulta,s,'o','Estadisticas:autos1');
  auto3.caption:=Qconsulta.fieldbyname('Servicios').asString;
  TotAuto:=TotAuto+Qconsulta.fieldbyname('Servicios').asFloat;

  s:='select count(id_mesa) as Servicios from mesa m, operador o where '
   +'   m.creador=o.id_operador '
   +' and o.id_centroIngreso=5';
  PQuery(Qconsulta,s,'o','Estadisticas:autos1');
  auto4.caption:=Qconsulta.fieldbyname('Servicios').asString;
  TotAuto:=TotAuto+Qconsulta.fieldbyname('Servicios').asFloat;

  s:='select count(id_mesa) as Servicios from mesa m, operador o where '
   +'   m.creador=o.id_operador '
   +' and o.id_centroIngreso=4';
  PQuery(Qconsulta,s,'o','Estadisticas:autos1');
  Rest.caption:=Qconsulta.fieldbyname('Servicios').asString;

  lblTotAuto.caption:=FloatToStr(TotAuto);
  lblTotRest.caption:=Rest.caption;
end;

procedure TForm1.BitBtn2Click(Sender: TObject);
begin
application.Terminate;
end;

procedure TForm1.FormActivate(Sender: TObject);
begin
lblFecha.caption:=DateToStr(Date);
BtnActualizar.Click;
end;

procedure TForm1.TimerTimer(Sender: TObject);
begin
BtnActualizar.click;
end;

end.
