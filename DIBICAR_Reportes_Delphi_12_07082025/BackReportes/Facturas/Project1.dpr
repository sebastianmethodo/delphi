program Project1;

uses
  Forms,
  UFrmRtpFacturas in 'UFrmRtpFacturas.pas' {FrmRptFactura},
  UFrmFiltroFacturas in 'UFrmFiltroFacturas.pas' {FrmFiltroFacturas};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroFacturas, FrmFiltroFacturas);
  Application.CreateForm(TFrmRptFactura, FrmRptFactura);
  Application.Run;
end.
