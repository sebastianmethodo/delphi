program Prj_CostoRecetasUpdate;

uses
  Forms,
  UCostoRecetasUpdate in 'UCostoRecetasUpdate.pas' {CostoUpdate};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'CostoUpdate';
  Application.CreateForm(TCostoUpdate, CostoUpdate);
  Application.Run;
end.
