program prPuntajes;

uses
  Forms,
  UPuntajes in 'UPuntajes.pas' {frmPuntajes};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmPuntajes, frmPuntajes);
  Application.Run;
end.
