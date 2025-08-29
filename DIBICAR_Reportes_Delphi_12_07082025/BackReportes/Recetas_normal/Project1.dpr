program Project1;

uses
  Forms,
  UFrmRptRecetas in 'UFrmRptRecetas.pas' {FrmRptRecetas},
  UFrmFiltroRecetas in 'UFrmFiltroRecetas.pas' {FrmFiltroRecetas};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroRecetas, FrmFiltroRecetas);
  Application.CreateForm(TFrmRptRecetas, FrmRptRecetas);
  Application.Run;
end.
