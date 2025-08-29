unit UFrmFiltroFPagoHist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db, DBTables, DBCtrls, ComCtrls, Grids, DBGrids,Ufrmrptconsumomesa;

type
  TFrmFiltroFPagoHist = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    fecha: TDateTimePicker;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroFPagoHist: TFrmFiltroFPagoHist;

implementation

uses UFrmRptFPagoHist;

{$R *.DFM}

procedure TFrmFiltroFPagoHist.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroFPagoHist.Button1Click(Sender: TObject);
var
creador:string;
begin
with FrmRptFpagoHist.QFPago do begin
  close;
  sql.clear;
  shortdateFormat:='MM/DD/YYYY';
  sql.add('Select * from Fpago_MesaHist where fecha="'
           +DateToStr(fecha.date)+'" order by tipo_pago');
  open;
  active:=true;
  if (eof) then
    showmessage('No se encuentran datos disponibles '
     +Chr(VK_Return)+'para fecha seleccionada')
  else begin
    FrmRptFPagoHist.QuickRep1.Preview;
  end;


end;
end;

procedure TFrmFiltroFPagoHist.FormActivate(Sender: TObject);
begin
fecha.date:=date;
end;

end.
