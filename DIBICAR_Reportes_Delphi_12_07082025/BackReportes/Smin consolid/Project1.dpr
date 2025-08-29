program Project1;

uses
  Forms,
  UFrmRptSmin in 'UFrmRptSmin.pas' {FrmRptStockMin},
  UFrmFiltroSmin in 'UFrmFiltroSmin.pas' {FrmFiltroSmin};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroSmin, FrmFiltroSmin);
  Application.CreateForm(TFrmRptStockMin, FrmRptStockMin);
  Application.Run;
end.
