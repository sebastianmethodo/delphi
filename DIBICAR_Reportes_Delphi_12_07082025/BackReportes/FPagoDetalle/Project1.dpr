program Project1;

uses
  Forms,
  UFrmFiltroFPagoHist in 'UFrmFiltroFPagoHist.pas' {FrmFiltroFPagoHist},
  UFrmRptFPagoHist in 'UFrmRptFPagoHist.pas' {FrmRptFPagoHist};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroFPagoHist, FrmFiltroFPagoHist);
  Application.CreateForm(TFrmRptFPagoHist, FrmRptFPagoHist);
  Application.Run;
end.
