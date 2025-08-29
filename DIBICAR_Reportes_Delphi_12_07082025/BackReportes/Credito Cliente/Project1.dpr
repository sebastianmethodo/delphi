program Project1;

uses
  Forms,
  UfrmFiltroCredClie in 'UfrmFiltroCredClie.pas' {Form1},
  UfrmRptCredClie in 'UfrmRptCredClie.pas' {frmrptCredClie};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TfrmrptCredClie, frmrptCredClie);
  Application.Run;
end.
