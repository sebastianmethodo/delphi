program Project1;

uses
  Forms,
  UFrmRptSubrecetas in 'UFrmRptSubrecetas.pas' {FrmRptSubrecetas},
  UFrmFiltroSubRecetas in 'UFrmFiltroSubRecetas.pas' {FrmFiltroSubrecetas};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroSubrecetas, FrmFiltroSubrecetas);
  Application.CreateForm(TFrmRptSubrecetas, FrmRptSubrecetas);
  Application.Run;
end.
