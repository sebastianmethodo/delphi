program Project1;

uses
  Forms,
  UfrmConfigPantalla in 'UfrmConfigPantalla.pas' {frmConfigPantalla},
  UFrmMConfigPantalla in 'UFrmMConfigPantalla.pas' {FrmMConfigPantalla},
  sndkey32 in 'sndkey32.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmMConfigPantalla, FrmMConfigPantalla);
  Application.CreateForm(TfrmConfigPantalla, frmConfigPantalla);
  Application.Run;
end.
