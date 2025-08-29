program Referencia;

uses
  Vcl.Forms,
  UFrmReferenciaSii in 'UFrmReferenciaSii.pas' {FrmReferenciaSii};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmReferenciaSii, FrmReferenciaSii);
  Application.CreateForm(TFrmReferenciaSii, FrmReferenciaSii);
  Application.Run;
end.
