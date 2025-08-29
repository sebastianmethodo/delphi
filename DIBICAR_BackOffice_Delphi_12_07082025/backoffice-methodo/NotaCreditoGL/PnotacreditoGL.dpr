program PnotacreditoGL;

uses
  Forms,
  UnotacreditoGL in 'UnotacreditoGL.pas' {frmNotacreditoGL};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmNotacreditoGL, frmNotacreditoGL);
  Application.Run;
end.
