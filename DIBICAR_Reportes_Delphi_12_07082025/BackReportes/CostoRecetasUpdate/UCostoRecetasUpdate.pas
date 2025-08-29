unit UCostoRecetasUpdate;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Buttons, ComCtrls, ufrmutilitarios;

type
  TCostoUpdate = class(TForm)
    Q1: TQuery;
    Q2: TQuery;
    ok: TBitBtn;
    Q3: TQuery;
    Q4: TQuery;
    Barra: TProgressBar;
    no: TBitBtn;
    Label1: TLabel;
    PROGRESO: TLabel;
    Label2: TLabel;
    procedure okClick(Sender: TObject);
    procedure noClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function FnCostoPromArtRec(id_articulo:integer):real;
  end;

var
  CostoUpdate: TCostoUpdate;

implementation

{$R *.DFM}

procedure TCostoUpdate.okClick(Sender: TObject);
var s,tmp, conversion:string;
   CostoPromArt:real;  
begin

  s:='select id_receta from receta order by id_receta';
  Q1.Close;
  Q1.SQL.clear;
  Q1.sql.add(s);
  Q1.open;

  ok.enabled:=false;
  no.Enabled:=false;
  Barra.Position:=0;
  Barra.Max:=Q1.RecordCount;
  Progreso.caption:='PROCESANDO';


  Q1.first;
  While not Q1.Eof do begin

    application.ProcessMessages;
    Barra.StepIt;
    ActualizarCostoReceta(Q1.fieldbyname('id_receta').asstring);

    Q1.next;
  end;

  Progreso.font.color:=clGreen;
  Progreso.caption:='REALIZADO !';
  application.ProcessMessages;
  sleep(2000);

  close;
end;

Function TCostoUpdate.FnCostoPromArtRec(id_articulo:integer):real;
var Precio,costo,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
    TIPOCOSTEO: integer;
    CONST
      CLIFO=3;
      CPP=2;
      CPM=1;
begin
     TIPOCOSTEO:=3;

     with Q4 do begin
      sql.clear;
      sql.add('select * from Articulo A,Conversion_unid C where '
         +'A.Id_articulo=C.id_articulo and A.id_articulo='
        + IntToStr(id_articulo));
      open;
      imp1:=Fieldbyname('impuesto1').asFloat/100;
      imp2:=Fieldbyname('impuesto2').asFloat/100;
      Precio:=Fieldbyname('Precio').asFloat;
      InvXCompra:=Fieldbyname('InvXcompra').asFloat;
      RecetaxInv:=Fieldbyname('RecetaxInv').asFloat;
      if (invxcompra=0) then invxcompra:=1;
      if (recetaxinv=0) then recetaxinv:=1;
      close;
    end;

  case TIPOCOSTEO OF
  CLIFO: Begin
      fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv));
    end;
  CPP: Begin
      squery:='select d.cant,d.precioUnit,a.id_articulo from  detmovart d, articulo a, conversion_unid c where enstock=1'
      +' and d.id_articulo=a.id_articulo and a.id_articulo=c.id_articulo '
      +' and a.id_articulo='+IntToStr(id_Articulo) +' order by id_articulo';
      Q4.sql.clear;
      Q4.sql.add(squery);
      Q4.open;
      scant:=0;
      spq:=0;
      while not Q4.eof do begin
       scant:=scant+Q4.fieldbyname('cant').asFloat;
       spq:=spq+Q4.fieldbyname('cant').asFloat*Q4.fieldbyname('precioUnit').asFloat;
       Q4.next;
      end;
      if (scant>0) then
      FnCostoPromArtRec:=spq/scant
      else
      FnCostoPromArtRec:=0

  end;

  CPM: Begin
             fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv))

  end

  end;

end;

procedure TCostoUpdate.noClick(Sender: TObject);
begin
  close;
end;

end.
