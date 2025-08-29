unit UFormDetalleFacSinGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db,  StdCtrls, DmBD, Data.Win.ADODB;

type
  TFormDetalleFacSinGuia = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Factura: TEdit;
    Codigo: TEdit;
    Label2: TLabel;
    Nombre: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Rut: TEdit;
    Button1: TButton;
    DDetalle: TDataSource;
    DBdetalle: TDBGrid;
    Label5: TLabel;
    qSS_QDetalle: TADOQuery;
    Label6: TLabel;
    Total: TEdit;
    Button2: TButton;
    qSS_QDetalleNfactura: TWideStringField;
    qSS_QDetalleid_articulo: TAutoIncField;
    qSS_QDetallenombre: TWideStringField;
    qSS_QDetallecantidad: TFloatField;
    qSS_QDetalleprecio: TBCDField;
    qSS_QDetalletotal: TFloatField;
    qSS_QDetalleTotalArticulo: TFloatField;
    qSS_QDetallefecha: TDateField;
    qSS_QDetallerut: TIntegerField;
    qSS_QDetallenombre_1: TWideStringField;
    qSS_QDetalleid_proveedor: TAutoIncField;
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormDetalleFacSinGuia: TFormDetalleFacSinGuia;

implementation

uses UFrmMFactura;

{$R *.DFM}




procedure TFormDetalleFacSinGuia.FormActivate(Sender: TObject);
begin
     qSS_QDetalle.close;
     qSS_QDetalle.Parameters[0].Value:=Frmmfactura.qSS_QOrdenId_factura.AsInteger;
     qSS_QDetalle.open;
     Factura.Text:=qSS_QDetalleNfactura.AsString;
     Nombre.text:=qSS_QDetallenombre_1.AsString;
     Codigo.text:=qSS_QDetalleid_proveedor.AsString;
     Total.Text:=qSS_QDetalletotal.AsString;
     Rut.Text:=qSS_QDetallerut.AsString;

     Factura.Enabled:=False;
     Nombre.Enabled:=False;
     Codigo.Enabled:=False;
     Rut.Enabled:=False;
     Total.Enabled:=False;

end;

procedure TFormDetalleFacSinGuia.Button1Click(Sender: TObject);
begin
     modalresult:=1;
     qSS_QDetalle.close;
end;

procedure TFormDetalleFacSinGuia.Button2Click(Sender: TObject);
begin
Application.HelpJump('Factura');
end;

end.
