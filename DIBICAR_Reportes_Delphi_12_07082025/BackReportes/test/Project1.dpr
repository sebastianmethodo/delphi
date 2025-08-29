program Project1;

uses
  Forms,
  begin,
  UfrmrptVtaCIngreso in 'UfrmrptVtaCIngreso.pas' {frmRptFormaPago},
  UfrmfiltroVtaCIngreso in 'UfrmfiltroVtaCIngreso.pas' {FrmFiltroFormaPago};

uses
  Forms,

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmRptFormaPago, frmRptFormaPago);
  Application.CreateForm(TFrmFiltroFormaPago, FrmFiltroFormaPago);
  Application.Run;
end.
