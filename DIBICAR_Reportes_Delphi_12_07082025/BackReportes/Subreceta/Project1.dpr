program Project1;

uses
  Forms,
  UFRmFiltroSubreceta in 'UFRmFiltroSubreceta.pas' {FRmFiltroSubreceta},
  UFrmRptSubreceta in 'UFrmRptSubreceta.pas' {FrmRptSubreceta};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFRmFiltroSubreceta, FRmFiltroSubreceta);
  Application.CreateForm(TFrmRptSubreceta, FrmRptSubreceta);
  Application.Run;
end.
