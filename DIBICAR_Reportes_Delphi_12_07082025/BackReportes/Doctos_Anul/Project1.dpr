program Project1;

uses
  Forms,
  UFrmFiltroDocAnul in 'UFrmFiltroDocAnul.pas' {FrmFiltroDocAnul},
  UFrmRptDocAnul in 'UFrmRptDocAnul.pas' {FrmRptDocAnul};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroDocAnul, FrmFiltroDocAnul);
  Application.CreateForm(TFrmRptDocAnul, FrmRptDocAnul);
  Application.Run;
end.
