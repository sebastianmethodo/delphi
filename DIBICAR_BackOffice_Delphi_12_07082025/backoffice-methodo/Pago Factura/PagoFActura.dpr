program PagoFActura;

uses
  Forms,
  UfrmFactProv in 'UfrmFactProv.pas' {FrmFactProv};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFactProv, FrmFactProv);
  Application.Run;
end.
