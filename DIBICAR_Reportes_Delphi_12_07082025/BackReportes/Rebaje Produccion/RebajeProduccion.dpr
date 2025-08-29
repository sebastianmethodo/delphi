program RebajeProduccion;

uses
  Forms,
  uFiltroRebajeProduccion in 'uFiltroRebajeProduccion.pas' {frmFiltroRebajeProduccion},
  uRptRebajeProduccion in 'uRptRebajeProduccion.pas' {frmRebajeProduccion};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmFiltroRebajeProduccion, frmFiltroRebajeProduccion);
  Application.CreateForm(TfrmRebajeProduccion, frmRebajeProduccion);
  Application.Run;
end.
