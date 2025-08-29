program Project1;

uses
  Forms,
  UFrmRptSmax in 'UFrmRptSmax.pas' {FrmRptStockMax},
  UFrmFiltroSmax in 'UFrmFiltroSmax.pas' {FrmFiltroSmax};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroSmax, FrmFiltroSmax);
  Application.CreateForm(TFrmRptStockMax, FrmRptStockMax);
  Application.Run;
end.
