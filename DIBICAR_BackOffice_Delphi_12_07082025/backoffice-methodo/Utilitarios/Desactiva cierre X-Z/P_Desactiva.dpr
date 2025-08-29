program P_Desactiva;

uses
  Forms,
  uDesactivaXZ in 'uDesactivaXZ.pas' {Actualiza};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'Actualiza';
  Application.CreateForm(TActualiza, Actualiza);
  Application.Run;
end.
