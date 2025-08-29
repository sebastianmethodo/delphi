program Detecta;

uses
  Forms,
  UFrmDetecta in 'UFrmDetecta.pas' {FrmDetecta};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmDetecta, FrmDetecta);
  Application.Run;
end.
