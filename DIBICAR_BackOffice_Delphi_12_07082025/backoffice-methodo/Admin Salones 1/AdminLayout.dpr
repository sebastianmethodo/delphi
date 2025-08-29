program AdminLayout;

uses
  Forms,
  UFrmAdminLayout in 'UFrmAdminLayout.pas' {FrmAdminLayout},
  UFormMConfigSalon in 'UFormMConfigSalon.pas' {FrmMConfigSalon},
  UFrmConfigSalon in 'UFrmConfigSalon.pas' {FrmConfigSalon},
  Shared in 'shared\Shared.pas',
  DmBD in 'shared\DmBD.pas' {ModuloBD: TDataModule},
  dotmatrx in 'shared\dotmatrx.pas' {LX300},
  UFrmUtilitarios in 'Utilitarios\RepairStockB\UFrmUtilitarios.pas' {FrmUtilitarios},
  UFrmRegistra in 'Licencia\DemoRegistrador\UFrmRegistra.pas' {FrmRegistra};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFrmAdminLayout, FrmAdminLayout);
  Application.CreateForm(TModuloBD, ModuloBD);
  Application.CreateForm(TLX300, LX300);
  Application.CreateForm(TFrmUtilitarios, FrmUtilitarios);
  Application.CreateForm(TFrmRegistra, FrmRegistra);
  Application.Run;
end.
