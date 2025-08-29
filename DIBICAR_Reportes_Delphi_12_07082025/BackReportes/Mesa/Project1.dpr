program Project1;

uses
  Forms,
  UFrmRptMesa in 'UFrmRptMesa.pas' {FrmRptMesa},
  UFrmFiltromesa in 'UFrmFiltromesa.pas' {FrmFiltroMesa};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroMesa, FrmFiltroMesa);
  Application.CreateForm(TFrmRptMesa, FrmRptMesa);
  Application.Run;
end.
