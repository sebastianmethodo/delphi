program prjComprasVentas;

uses
  Forms,
  UComprasVentas in 'UComprasVentas.pas' {frmReporteComprasVentas},
  UCompras in 'UCompras.pas' {frmCompras},
  UVentas in 'UVentas.pas' {frmVentas};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmReporteComprasVentas, frmReporteComprasVentas);
  Application.Run;
end.
