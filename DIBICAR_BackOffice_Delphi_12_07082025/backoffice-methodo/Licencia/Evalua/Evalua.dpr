program Evalua;

uses
  Forms,
  UFrmRegistra in 'UFrmRegistra.pas' {FrmRegistra};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmRegistra, FrmRegistra);
  Application.Run;
end.
