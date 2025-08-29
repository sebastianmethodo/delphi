program Project1;

uses
  Forms,
  UFrmFiltroVtaCentroIngreso in 'UFrmFiltroVtaCentroIngreso.pas' {FrmFiltroVtaCingreso},
  UFrmRptVtaCIngreso in 'UFrmRptVtaCIngreso.pas' {FrmRptVtaCIngreso},
  DmBD in 'DmBD.pas' {ModuloBD: TDataModule},
  UFrmRptCostoCIngreso in 'UFrmRptCostoCIngreso.pas' {FrmRptCostoCIngreso};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroVtaCingreso, FrmFiltroVtaCingreso);
  Application.CreateForm(TModuloBD, ModuloBD);
  Application.CreateForm(TFrmRptVtaCIngreso, FrmRptVtaCIngreso);
  Application.CreateForm(TFrmRptCostoCIngreso, FrmRptCostoCIngreso);
  Application.Run;
end.
