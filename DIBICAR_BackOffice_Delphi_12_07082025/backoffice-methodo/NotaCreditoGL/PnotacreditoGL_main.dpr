program PnotacreditoGL_main;

uses
  Forms,
  UnotacreditoGL_main in 'UnotacreditoGL_main.pas' {sg1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(Tsg1, sg1);
  Application.Run;
end.
