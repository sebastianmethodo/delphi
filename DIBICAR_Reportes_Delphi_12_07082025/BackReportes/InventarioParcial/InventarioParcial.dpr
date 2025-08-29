program InventarioParcial;

uses
  Forms,
  UInventarioParcial in 'UInventarioParcial.pas' {frmInventarioParcial};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmInventarioParcial, frmInventarioParcial);
  Application.Run;
end.
