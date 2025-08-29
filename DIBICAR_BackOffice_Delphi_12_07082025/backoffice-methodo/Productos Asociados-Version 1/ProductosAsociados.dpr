program ProductosAsociados;

uses
  Forms,
  UProductosAsociados in 'UProductosAsociados.pas' {frmConfigProductosAsociados},
  UDetalle in 'UDetalle.pas' {frmDetalle};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmConfigProductosAsociados, frmConfigProductosAsociados);
  Application.Run;
end.
