program Produccion;

uses
  Forms,
  uFiltroProduccion in 'uFiltroProduccion.pas' {frmFiltroProduccion},
  uRptProduccion in 'uRptProduccion.pas' {frmProduccion};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmFiltroProduccion, frmFiltroProduccion);
  Application.CreateForm(TfrmProduccion, frmProduccion);
  Application.Run;
end.
