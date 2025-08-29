program Subida_Facturacion;

uses
  Forms,
  Frm_Principal in 'Frm_Principal.pas' {FrmPrincipal},
  Frm_Config in 'Frm_Config.pas' {FRMconfiguracion};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.CreateForm(TFRMconfiguracion, FRMconfiguracion);
  Application.Run;
end.
