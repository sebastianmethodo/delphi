program Evalua;

uses
  Forms,
  UFrmRegistra in 'UFrmRegistra.pas' {FrmRegistra},
  WSKey in 'WSKey.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmRegistra, FrmRegistra);
  Application.Run;
end.
