unit UFrmPropinaFormaPago;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  Grids, DBGrids, StdCtrls, Data.Win.ADODB;

type
  TFrmPropinaFormaPago = class(TForm)
    Salir: TButton;
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qSS_Query1: TADOQuery;
    Query1Id_TipoPago: TIntegerField;
    Query1Nombre: TStringField;
    Query1Descripcion: TStringField;
    Query1Valor: TFloatField;
    Query1Prioridad: TIntegerField;
    Query1Factor: TSmallintField;
    Query1Id_propina: TIntegerField;
    procedure SalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPropinaFormaPago: TFrmPropinaFormaPago;

implementation
uses Ufrmmformapago, DmBD;

{$R *.DFM}

procedure TFrmPropinaFormaPago.SalirClick(Sender: TObject);
begin
FrmMFormapago.tSSTPagoId_propina.Value:=FrmPropinaFormaPago.Query1Id_TipoPago.Value;
Close;
end;

procedure TFrmPropinaFormaPago.FormActivate(Sender: TObject);
begin
if (FrmMFormapago.tSSTPagoId_propina.Value<>0)then
while (not qSS_Query1.EOF)and(Query1Id_TipoPago.value<>FrmMFormapago.tSSTPagoId_propina.value) do
qSS_query1.next;
DBGrid1.SelectedRows.CurrentRowSelected:=true;
end;

end.
