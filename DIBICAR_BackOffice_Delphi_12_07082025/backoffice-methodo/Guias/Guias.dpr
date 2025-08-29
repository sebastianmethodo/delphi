program Guias;

uses
  Forms,
  UGuias in 'UGuias.pas' {frmGuias};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmGuias, frmGuias);
  Application.Run;
end.
