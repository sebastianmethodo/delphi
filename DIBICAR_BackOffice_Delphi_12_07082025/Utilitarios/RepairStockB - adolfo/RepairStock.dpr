program RepairStock;

uses
  Forms,
  UFrmUtilitarios in 'UFrmUtilitarios.pas' {FrmUtilitarios},
  Shared in '..\..\Shared\Shared.pas',
  DmBD in '..\..\Shared\DmBD.pas' {ModuloBD: TDataModule},
  dotmatrx in '..\..\Shared\dotmatrx.pas' {LX300},
  UFrmRegistra in '..\..\Licencia\Evalua\UFrmRegistra.pas' {FrmRegistra};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmUtilitarios, FrmUtilitarios);
  Application.CreateForm(TModuloBD, ModuloBD);
  Application.CreateForm(TLX300, LX300);
  Application.CreateForm(TFrmRegistra, FrmRegistra);
  Application.Run;
end.
