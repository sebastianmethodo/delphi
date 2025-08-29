program Project1;

uses
  Forms,
  UFrmRptArtxrec in 'UFrmRptArtxrec.pas' {FrmRptArtxRec},
  UFrmFiltroArtxrec in 'UFrmFiltroArtxrec.pas' {FrmFiltroArtxRec};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroArtxRec, FrmFiltroArtxRec);
  Application.CreateForm(TFrmRptArtxRec, FrmRptArtxRec);
  Application.Run;
end.
