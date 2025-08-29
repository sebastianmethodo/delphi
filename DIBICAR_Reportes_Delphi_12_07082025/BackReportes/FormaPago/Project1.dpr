program Project1;

uses
  Forms,
  Ufrmfiltroformapago in 'Ufrmfiltroformapago.pas' {FrmFiltroFormaPago},
  UfrmrptFormaPago in 'UfrmrptFormaPago.pas' {frmRptFormaPago};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroFormaPago, FrmFiltroFormaPago);
  Application.CreateForm(TfrmRptFormaPago, frmRptFormaPago);
  Application.Run;
end.
