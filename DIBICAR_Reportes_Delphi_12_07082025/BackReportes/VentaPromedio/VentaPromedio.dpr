program VentaPromedio;

uses
  Forms,
  UventaPromedio in 'UventaPromedio.pas' {frmVentaPromedio},
  Ureporteventapromedio in 'Ureporteventapromedio.pas' {frmReporteVentaPromedio};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmVentaPromedio, frmVentaPromedio);
  Application.CreateForm(TfrmReporteVentaPromedio, frmReporteVentaPromedio);
  Application.Run;
end.
