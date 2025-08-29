program PnotadebitoGL;

uses
  Forms,
  UnotadebitoGL in 'UnotadebitoGL.pas' {frmNotadebitoGL};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmNotadebitoGL, frmNotadebitoGL);
  Application.Run;
end.
