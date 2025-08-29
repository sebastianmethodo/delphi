unit UFrmMFacturas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmMtpl, Menus, Grids, StdCtrls, Buttons, ExtCtrls;

type
  TFrmMFacturas = class(TFrmMtpl)
    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMFacturas: TFrmMFacturas;

implementation

uses UFrmFactura, DmBD;

{$R *.DFM}

procedure TFrmMFacturas.NuevoClick(Sender: TObject);
begin
  Application.CreateForm(TFrmFactura, FrmFactura);
  FrmFactura.showmodal;

end;

procedure TFrmMFacturas.FormActivate(Sender: TObject);
var
   linea:TStringList;
   i:integer;
begin
  inherited;
{
  i:=1;
  sgrid.RowCount :=2;
  Linea := TStringList.Create;
  with Linea do begin
        Add('# Factura');
        Add('Proveedor');
        Add('Fecha');
  end;
  sgrid.Rows[0]:=Linea;
  Linea.free;
  with ModuloBD.QueryRec do
   begin
     sql.clear;
     sql.add('select * from factura');
     open;
     while not eof do
     begin
      Linea := TStringList.Create;
      with Linea do begin
        Add(Fieldbyname('id_factura').asstring);
        Add(Fieldbyname('Proveedor').asstring);
        Add(Fieldbyname('Fecha').asstring);
      end;
      sgrid.Rows[i]:=Linea;
      sgrid.RowCount :=sgrid.RowCount+1;
      linea.free;
      i:=i+1;
      Next;
     end;
     close;
   end;
 }
end;

end.
