program Project1;

uses
  Forms,
  Unit1 in 'Unit1.pas' {frmProduccionArticulos};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmProduccionArticulos, frmProduccionArticulos);
  Application.Run;
end.
