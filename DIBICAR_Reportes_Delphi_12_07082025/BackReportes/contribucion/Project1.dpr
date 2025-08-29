program Project1;

uses
  Forms,
  UFrmrptCon in 'UFrmrptCon.pas' {FrmRptCon},
  UFrmFiltroContrib in 'UFrmFiltroContrib.pas' {Frmfiltrocontrib};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmfiltrocontrib, Frmfiltrocontrib);
  Application.Run;
end.
