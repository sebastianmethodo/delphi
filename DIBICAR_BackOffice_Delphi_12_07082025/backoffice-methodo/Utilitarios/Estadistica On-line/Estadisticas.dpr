program Estadisticas;

uses
  Forms,
  FrmEstadistica in 'FrmEstadistica.pas' {Form1},
  Shared in '..\..\Shared\Shared.pas',
  DmBD in '..\..\Shared\DmBD.pas' {ModuloBD: TDataModule},
  dotmatrx in '..\..\Shared\dotmatrx.pas' {LX300},
  UFrmUtilitarios in '..\RepairStockB\UFrmUtilitarios.pas' {FrmUtilitarios},
  UFrmRegistra in '..\..\Licencia\Evalua\UFrmRegistra.pas' {FrmRegistra};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TModuloBD, ModuloBD);
  Application.CreateForm(TLX300, LX300);
  Application.CreateForm(TFrmUtilitarios, FrmUtilitarios);
  Application.CreateForm(TFrmRegistra, FrmRegistra);
  Application.Run;
end.
