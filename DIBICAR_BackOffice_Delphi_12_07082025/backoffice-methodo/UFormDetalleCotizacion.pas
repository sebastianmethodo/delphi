unit UFormDetalleCotizacion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids, DBGrids, Db,  Data.Win.ADODB;

type
  TFormDetalleCotizacion = class(TForm)
    DDetalle: TDataSource;
    DBDetalle: TDBGrid;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Codigo: TEdit;
    Nombre: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Salir: TButton;
    Label5: TLabel;
    Rut: TEdit;
    Label4: TLabel;
    Dv: TEdit;
    Label6: TLabel;
    qSS_QDetalle: TADOQuery;
    Button1: TButton;
    procedure FormActivate(Sender: TObject);
    procedure SalirClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormDetalleCotizacion: TFormDetalleCotizacion;

implementation

uses UFormMCotizacion, DmBD;

{$R *.DFM}




procedure TFormDetalleCotizacion.FormActivate(Sender: TObject);
begin
     Codigo.Text:=FormMCotizacion.qss_QCotizacionid_proveedor.AsString;
     Codigo.Enabled:=false;
     Nombre.Text:=FormMCotizacion.qss_QCotizacionNombre.AsString;
     Nombre.Enabled:=false;
     Rut.Text:=FormMCotizacion.qss_QCotizacionRut.AsString;
     Rut.Enabled:=false;
     Dv.Text:=FormMCotizacion.qss_QCotizaciondv.AsString;
     Dv.Enabled:=false;
     qSS_QDetalle.close;
     qSS_QDetalle.Parameters[0].Value:=FormMCotizacion.qss_QCotizacionId_cotizacion.AsInteger;
     qSS_QDetalle.open;
end;




procedure TFormDetalleCotizacion.SalirClick(Sender: TObject);
begin
     ModalResult:=1;
     qSS_QDetalle.close;
end;







procedure TFormDetalleCotizacion.Button1Click(Sender: TObject);
begin
Application.HelpJump('cotizacion');
end;

end.
