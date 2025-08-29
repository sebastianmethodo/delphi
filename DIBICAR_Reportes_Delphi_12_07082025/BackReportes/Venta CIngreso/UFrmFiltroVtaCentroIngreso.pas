unit UFrmFiltroVtaCentroIngreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,shared,decgral, QuickRpt;

type
  TFrmFiltroVtaCingreso = class(TForm)
    Button1: TButton;
    Panel3: TPanel;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox3: TCheckBox;
    Hola: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure HolaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVtaCingreso: TFrmFiltroVtaCingreso;
  d:integer;
//function FechaBD(Fecha:TDAtetime):string;

implementation

uses DmBD, UFrmRptVtaCIngreso,
     UFrmRptCostoCIngreso, UfrmMenu,
     UFrmAyuda, UFrmFirma, FuncionesGenericasMethodo;



{$R *.DFM}



procedure TFrmFiltroVtaCingreso.Button1Click(Sender: TObject);
var
s,fi,ff,filtroFechaq1,filtroFechaq2: string;
  iva:real;
begin
    MainForm.Statusbar1.simpletext:='PROCESANDO VENTAS DE CENTROS INGRESOS...POR FAVOR ESPERE';

    s:='delete  from rptcingreso';
    PQueryADO(ModuloBD.qSS,s,'e','CD: sacando el diafiscal');

    fi:=fechaBD(desde.date);
    ff:=fechaBD(hasta.date);
    filtroFechaq1:='Desde '+fi+' Hasta '+ ff;
    FrmRptCostoCIngreso.fecha.caption:=filtroFechaq1;
    fi:=fechaBD(desde.date);
    ff:=fechaBD(hasta.date);
    filtroFechaq1:='and v.fecha>='''+fi+''' and v.fecha<='''+ ff+'''';
    filtroFechaq2:='and m.fecha>='''+fi+''' and m.fecha<='''+ ff+'''';

    //CHEQUEO DE DATOS
    s:='select count(*) c from ventahist v where v.fecha>='''+fi+''' and v.fecha<='''+ ff+'''';
    FrmRptVtaCIngreso.q1.sql.clear;
    FrmRptVtaCIngreso.q1.sql.add(s);
    FrmRptVtaCIngreso.q1.open;
    if (FrmRptVtaCIngreso.q1.fieldbyname('c').asInteger<=0) then begin
          showmessage('NO SE REGISTRAN DATOS PARA EL PERIODO SELECCIONADO');
          exit;
    end;

    FrmRptVtaCIngreso.q1.sql.clear;
    FrmRptVtaCIngreso.q1.sql.add(s);

    MainForm.Statusbar1.simpletext:='PROCESANDO COSTOS DE CENTROS INGRESOS...POR FAVOR ESPERE';
    s:='select ci.nombre ncentroingreso,ci.id_centroingreso,'
         +' gm.id_grupomayor,gm.nombre ngrupomayor,'
         +' gma.id_gmayor_Art,gma.nombre ngmayor_art,'
         +' ga.id_grupo,ga.nombre ngrupo,'
         +' sum(cant*costounit) costo'
         +' from articulo a,detmovart d,movart m,centro_ingreso ci,grupo_articulos ga,gmayor_art gma,'
         +' grupomayor gm'
         +' where a.id_articulo=d.id_articulo'
         +' and d.id_centroingreso=ci.id_centroIngreso'
         +' and m.id_mov=d.id_mov '
         +   filtroFechaq2
         +' and a.id_grupo=ga.id_grupo'
         +' and ga.id_gmayor_art=gma.id_gmayor_art'
         +' and ga.id_grupoMayor=gm.id_grupomayor'
         +' and mov=-1 and id_boddestino=0'
         +' group by ci.nombre,ci.id_centroingreso,'
         +' gm.id_grupomayor,gm.nombre,'
         +' gma.id_gmayor_Art,gma.nombre,'
         +' ga.id_grupo,ga.nombre'
         +' order by ci.id_centroingreso,ci.nombre,'
         +' gm.id_grupomayor,gm.nombre,'
         +' gma.id_gmayor_Art,gma.nombre,'
         +' ga.id_grupo,ga.nombre';
    FrmRptCostoCIngreso.q2.sql.clear;
    FrmRptCostoCIngreso.q2.sql.add(s);

    FrmRptCostoCIngreso.q2.open;
    with FrmRptcostoCingreso.q2 do begin
           while not FrmRptCostoCIngreso.q2.eof do begin
                  s:='insert into RptCIngreso (id_centroIngreso,ncentroingreso,id_grupoMayor,'
                        +'ngrupomayor,id_gmayor_art,ngmayor_art,id_grupo,ngrupo,costo)'
                        +' values ('
                        + fieldbyname('id_centroingreso').asString+','''
                        + fieldbyname('ncentroingreso').asString+''','
                        + fieldbyname('id_grupomayor').asString+','''
                        + fieldbyname('ngrupoMayor').asString+''','
                        + fieldbyname('id_gmayor_art').asString+','''
                        + fieldbyname('ngmayor_art').asString+''','
                        + fieldbyname('id_grupo').asString+','''
                        + fieldbyname('ngrupo').asString+''','
                        + N2BD(fieldbyname('COSTO').asFloat)+')';
                  PQueryADO(ModuloBD.qSS,s,'e','CD: sacando el diafiscal');

                  FrmRptCostoCIngreso.q2.next;
           end;
    end;

    s:='select c.id_centroIngreso,c.nombre cnom,g.id_grupoMayor,g.nombre gnom,'
          +' sum(PrecioUnitNeto*cantidad) ingreso'
          +' from ventahist v, familia f, grupomayor g, centro_ingreso c'
          +' where v.centroIngreso=c.id_centroIngreso and v.id_familia=f.id_familia'
          +' and f.id_grupoMayor=g.id_grupoMayor '
          + filtroFechaq1
          +' group by c.id_centroIngreso,c.nombre,g.id_grupoMayor,g.nombre';
    PQueryADO(ModuloBD.qSS,s,'o','CD: sacando el diafiscal');

    IVA:=1;
    while not ModuloBD.qSS.eof do begin
         s:='update rptcingreso set ingreso='+n2bd(ModuloBD.qSS.fieldbyname('ingreso').asFloat/IVA)
               +' where id_centroingreso='+ModuloBD.qSS.fieldbyname('id_centroingreso').asString
               +' and id_grupoMayor='+ModuloBD.qSS.fieldbyname('id_grupoMayor').asString;
         PQueryADO(ModuloBD.qSS1,s,'e','CD: sacando el diafiscal');

         ModuloBD.qSS.next;
    end;

    //INGRESOS DEL CENTRO INGRESO
    s:='select c.id_centroIngreso,c.nombre cnom,'
          +' sum(PrecioUnitNeto*cantidad) ingreso'
          +' from ventahist v,  centro_ingreso c'
          +' where v.centroIngreso=c.id_centroIngreso '
          +' '
          + filtroFechaq1
          +' group by c.id_centroIngreso,c.nombre';
    PQueryADO(ModuloBD.qSS,s,'o','CD: sacando el diafiscal');
    while not ModuloBD.qSS.eof do begin
          s:='select * from rptcingreso where id_centroingreso= '
                +ModuloBD.qSS.fieldbyname('id_centroingreso').asString;
          PQueryADO(ModuloBD.qSS1,s,'o','CD: sacando el diafiscal');
          if not (ModuloBD.qSS1.eof) then begin
               s:='update rptcingreso set ingresoCI='+n2bd(ModuloBD.qSS.fieldbyname('ingreso').asFloat/IVA)
                     +' where id_centroingreso='+ModuloBD.qSS.fieldbyname('id_centroingreso').asString;
               PQueryADO(ModuloBD.qSS1,s,'e','CD: sacando el diafiscal');
          end
          else begin
                 s:='insert into rptcingreso (id_centroingreso,ncentroingreso,id_grupomayor,id_gmayor_art,id_grupo,ingreso,ingresoci) values ('
                        +ModuloBD.qSS.fieldbyname('id_centroingreso').asString+','''
                        +ModuloBD.qSS.fieldbyname('cnom').asString+''','
                        +'1,1,1,'
                        +n2bd(ModuloBD.qSS.fieldbyname('ingreso').asFloat/IVA)+','
                        +n2bd(ModuloBD.qSS.fieldbyname('ingreso').asFloat/IVA)+')';
                 PQueryADO(ModuloBD.qSS1,s,'e','CD: sacando el diafiscal');
          end;

          ModuloBD.qSS.next;
    end;

    FrmRptCostoCIngreso.q2.sql.clear;
    s:='select * from rptcingreso';
    FrmRptCostoCIngreso.q2.sql.add(s);
    FrmRptCostoCIngreso.q2.close;
    FrmRptCostoCIngreso.q2.open;

   FrmRptCostoCIngreso.qr3.preview;
//   qrc_CentroIngreso.Preview;
end;

procedure TFrmFiltroVtaCingreso.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroVtaCingreso.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroVtaCingreso.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroVtaCingreso.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroVtaCingreso.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;



procedure TFrmFiltroVtaCingreso.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;


procedure TFrmFiltroVtaCingreso.FormCreate(Sender: TObject);
begin

desde.date:=date;
hasta.date:=date;


end;

end.
