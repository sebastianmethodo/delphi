program DBPCKDEM;

uses
  Forms,
  FDbPackr in 'FDbPackr.pas' {DbPackerForm};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TDbPackerForm, DbPackerForm);
  Application.Run;
end.

