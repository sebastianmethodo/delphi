program ProductoOrigen;

uses
  Forms,
  UFrmFiltroProductoOrigen in 'UFrmFiltroProductoOrigen.pas' {FrmFiltroProductoOrigen},
  UrptProductoOrigen in 'UrptProductoOrigen.pas' {rptProductoOrigen};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroProductoOrigen, FrmFiltroProductoOrigen);
  Application.CreateForm(TrptProductoOrigen, rptProductoOrigen);
  Application.Run;
end.
