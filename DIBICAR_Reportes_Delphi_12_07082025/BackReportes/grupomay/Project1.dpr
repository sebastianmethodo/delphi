program Project1;

uses
  Forms,
  UFrmFiltroVtaGrupo in 'UFrmFiltroVtaGrupo.pas' {FrmRptVtaGrupo},
  UFrmFiltroGrupoMay in 'UFrmFiltroGrupoMay.pas' {FrmFiltroGrupoMay};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroGrupoMay, FrmFiltroGrupoMay);
  Application.CreateForm(TFrmRptVtaGrupo, FrmRptVtaGrupo);
  Application.Run;
end.
