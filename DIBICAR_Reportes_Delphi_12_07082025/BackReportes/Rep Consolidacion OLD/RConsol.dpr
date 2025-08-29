program RConsol;

uses
  Forms,
  UFrmRptResumen in 'UFrmRptResumen.pas' {FrmRptResumen},
  UFrmFiltroRepConsol in 'UFrmFiltroRepConsol.pas' {FrmFiltroRepConsol},
  UFrmRptGraficoFam in 'Graficos\UFrmRptGraficoFam.pas' {FrmRptGraficoFam},
  UFrmRptGraficoVta in 'Graficos\UFrmRptGraficoVta.pas' {FrmRptGraficoVta},
  UFrmDetalleEgresos in 'UFrmDetalleEgresos.pas' {FrmDetalleEgresos},
  UFrmDetalleDescuentos in 'UFrmDetalleDescuentos.pas' {FrmDetalleDescuentos};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroRepConsol, FrmFiltroRepConsol);
  Application.Run;
end.
