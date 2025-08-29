program PnotadebitoGL_main;

uses
  Forms,
  UnotadebitoGL_main in 'UnotadebitoGL_main.pas' {frmNotadebitoGL_main};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmNotadebitoGL_main, frmNotadebitoGL_main);
  Application.Run;
end.
