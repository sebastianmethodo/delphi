program Project1;

uses
  Forms,
  UFrmRptVta in 'UFrmRptVta.pas' {FrmRptVtaFamilia},
  UFrmFiltroVta in 'UFrmFiltroVta.pas' {FrmFiltroVta};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroVta, FrmFiltroVta);
  Application.CreateForm(TFrmRptVtaFamilia, FrmRptVtaFamilia);
  Application.Run;
end.
