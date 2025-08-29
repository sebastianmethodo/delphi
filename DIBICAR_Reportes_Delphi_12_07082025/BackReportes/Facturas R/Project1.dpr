program Project1;

uses
  Forms,
  UFrmFiltroFacturaR in 'UFrmFiltroFacturaR.pas' {FrmFiltroFacturaR},
  UFrmRptFacturaR in 'UFrmRptFacturaR.pas' {FrmRptFacturaR};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroFacturaR, FrmFiltroFacturaR);
  Application.CreateForm(TFrmRptFacturaR, FrmRptFacturaR);
  Application.Run;
end.
