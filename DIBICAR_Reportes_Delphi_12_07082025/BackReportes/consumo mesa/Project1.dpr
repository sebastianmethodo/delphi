program Project1;

uses
  Forms,
  UFrmFiltroConsumoMesa in 'UFrmFiltroConsumoMesa.pas' {FrmFiltroConsumoMesa},
  UFrmRptConsumoMesa in 'UFrmRptConsumoMesa.pas' {FrmRptConsumoMesa};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroConsumoMesa, FrmFiltroConsumoMesa);
  Application.CreateForm(TFrmRptConsumoMesa, FrmRptConsumoMesa);
  Application.Run;
end.
