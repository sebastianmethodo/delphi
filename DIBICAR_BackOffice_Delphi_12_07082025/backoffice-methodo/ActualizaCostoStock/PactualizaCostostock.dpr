program PactualizaCostostock;

uses
  Forms,
  UactualizaCostoStock in 'UactualizaCostoStock.pas' {frmActualizaCostoStock};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmActualizaCostoStock, frmActualizaCostoStock);
  Application.Run;
end.
