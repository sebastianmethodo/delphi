program DBCHKDEM;

uses
  Forms,
  FDBCHLSB in 'FDBCHLSB.pas' {DBCheckListBoxForm};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TDBCheckListBoxForm, DBCheckListBoxForm);
  Application.Run;
end.
