program FPagoRes;

uses
  Forms,
  UFrmFiltroFpagoRes in 'UFrmFiltroFpagoRes.pas' {FrmFiltroFPagoRes},
  UFrmRptFPagoRes in 'UFrmRptFPagoRes.pas' {FrmRptFPagoRes},
  DmBD in '..\DmBD.pas' {ModuloBD: TDataModule},
  Shared in '..\..\Shared\Shared.pas',
  dotmatrx in '..\..\Shared\dotmatrx.pas' {LX300},
  UFrmUtilitarios in '..\..\Utilitarios\RepairStockB\UFrmUtilitarios.pas' {FrmUtilitarios},
  UFrmRegistra in '..\..\Licencia\Evalua\UFrmRegistra.pas' {FrmRegistra};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TModuloBD, ModuloBD);
  Application.CreateForm(TFrmFiltroFPagoRes, FrmFiltroFPagoRes);
  Application.CreateForm(TFrmRptFPagoRes, FrmRptFPagoRes);
  Application.CreateForm(TLX300, LX300);
  Application.CreateForm(TFrmUtilitarios, FrmUtilitarios);
  Application.CreateForm(TFrmRegistra, FrmRegistra);
  Application.Run;
end.
