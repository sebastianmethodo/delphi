program Project1;

uses
  Forms,
  UFrmRptArtxbod in 'UFrmRptArtxbod.pas' {FrmRptArtxBod},
  UFrmFiltroArtxbod in 'UFrmFiltroArtxbod.pas' {FrmFiltroArtxBod};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroArtxBod, FrmFiltroArtxBod);
  Application.CreateForm(TFrmRptArtxBod, FrmRptArtxBod);
  Application.Run;
end.
