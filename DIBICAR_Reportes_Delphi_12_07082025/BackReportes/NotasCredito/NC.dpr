program NC;

uses
  Forms,
  ufrmRptNC in 'ufrmRptNC.pas' {frmRptNotaCredito},
  ufrmFiltroNC in 'ufrmFiltroNC.pas' {FrmFiltroNotaCredito};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroNotaCredito, FrmFiltroNotaCredito);
  Application.Run;
end.
