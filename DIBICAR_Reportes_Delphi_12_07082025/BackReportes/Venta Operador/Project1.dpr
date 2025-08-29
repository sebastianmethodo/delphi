program Project1;

uses
  Forms,
  UFrmFiltroVtaOp in 'UFrmFiltroVtaOp.pas' {FrmFiltroVtaOp},
  UFrmRptVtaOp in 'UFrmRptVtaOp.pas' {FrmRptVtaOperador},
  DmBD in 'DmBD.pas' {ModuloBD: TDataModule};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroVtaOp, FrmFiltroVtaOp);
  Application.CreateForm(TModuloBD, ModuloBD);
  Application.Run;
end.
