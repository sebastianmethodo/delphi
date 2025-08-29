program Project1;

uses
  Forms,
  UFrmRptOrden in 'UFrmRptOrden.pas' {FrmRptOrdComp},
  UFrmFiltroOrden in 'UFrmFiltroOrden.pas' {FrmFiltroOrden};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroOrden, FrmFiltroOrden);
  Application.CreateForm(TFrmRptOrdComp, FrmRptOrdComp);
  Application.Run;
end.
