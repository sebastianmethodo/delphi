program SysInfoDemo;

uses
  Forms,
  FmDemo in 'FmDemo.pas' {DemoForm};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TDemoForm, DemoForm);
  Application.Run;
end.
