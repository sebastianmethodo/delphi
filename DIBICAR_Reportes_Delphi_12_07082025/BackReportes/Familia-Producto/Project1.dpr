program Project1;

uses
  Forms,
  UFrmRptFamiliaProd in 'UFrmRptFamiliaProd.pas' {FrmRptFamiliaProd},
  UFrmFiltroFamiliaProd in 'UFrmFiltroFamiliaProd.pas' {FrmFiltroFamiliaProd};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroFamiliaProd, FrmFiltroFamiliaProd);
  Application.Run;
end.
