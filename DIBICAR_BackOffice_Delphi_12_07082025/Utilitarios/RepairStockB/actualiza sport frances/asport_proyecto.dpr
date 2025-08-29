program asport_proyecto;

uses
  Forms,
  asport in 'asport.pas' {Form1},
  UFrmUtilitarios in '..\Utilitarios\RepairStockB\UFrmUtilitarios.pas' {FrmUtilitarios},
  DmBD in '..\shared\DmBD.pas' {ModuloBD: TDataModule},
  Shared in '..\shared\Shared.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TFrmUtilitarios, FrmUtilitarios);
  Application.CreateForm(TModuloBD, ModuloBD);
  Application.Run;
end.
