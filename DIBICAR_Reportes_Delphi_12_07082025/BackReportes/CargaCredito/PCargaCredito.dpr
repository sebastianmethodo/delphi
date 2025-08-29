program PCargaCredito;

uses
  Forms,
  UcargaCredito in 'UcargaCredito.pas' {frmRptCargaCredito},
  UfiltrocargaCredito in 'UfiltrocargaCredito.pas' {frmFiltroCargaCredito};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmFiltroCargaCredito, frmFiltroCargaCredito);
  Application.Run;
end.
