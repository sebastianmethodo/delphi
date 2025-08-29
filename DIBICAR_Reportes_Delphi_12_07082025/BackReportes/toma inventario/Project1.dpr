program Project1;

uses
  Forms,
  UFrmRptTomaInv in 'UFrmRptTomaInv.pas' {FrmRptTomInv},
  UFrmTomaInv in 'UFrmTomaInv.pas' {FrmFiltroTomainv};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroTomainv, FrmFiltroTomainv);
  Application.CreateForm(TFrmRptTomInv, FrmRptTomInv);
  Application.Run;
end.
