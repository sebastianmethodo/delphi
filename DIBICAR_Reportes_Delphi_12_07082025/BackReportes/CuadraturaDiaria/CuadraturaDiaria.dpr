program CuadraturaDiaria;

uses
  Forms,
  UCuadraturaDiaria in 'UCuadraturaDiaria.pas' {frmCuadraturaDiaria},
  UrptCuadraturaDiaria in 'UrptCuadraturaDiaria.pas' {frmRptCuadraturaDiaria},
  Urpt in 'Urpt.pas' {frmRptCuadratura};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmCuadraturaDiaria, frmCuadraturaDiaria);
  Application.CreateForm(TfrmRptCuadratura, frmRptCuadratura);
  Application.Run;
end.
