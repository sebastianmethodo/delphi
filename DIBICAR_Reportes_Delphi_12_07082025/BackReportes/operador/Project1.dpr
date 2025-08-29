program Project1;

uses
  Forms,
  UFrmFiltroOp in 'UFrmFiltroOp.pas' {FrmFiltroOperador},
  UFrmRptOp in 'UFrmRptOp.pas' {FrmRptOperador};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroOperador, FrmFiltroOperador);
  Application.CreateForm(TFrmRptOperador, FrmRptOperador);
  Application.Run;
end.
