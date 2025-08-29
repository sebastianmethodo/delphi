program prjpremio;

uses
  Forms,
  UfrmCPremio in 'UfrmCPremio.pas' {frmCPremio};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmCPremio, frmCPremio);
  Application.Run;

end.
