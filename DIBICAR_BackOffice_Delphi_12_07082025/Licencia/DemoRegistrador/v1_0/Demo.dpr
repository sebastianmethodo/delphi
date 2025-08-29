program Demo;

uses
  Forms,
  UFrmMain in 'UFrmMain.pas' {FrmMain},
  UFrmRegistra in 'UFrmRegistra.pas' {FrmRegistra};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmMain, FrmMain);
  Application.CreateForm(TFrmRegistra, FrmRegistra);
  Application.Run;
end.
