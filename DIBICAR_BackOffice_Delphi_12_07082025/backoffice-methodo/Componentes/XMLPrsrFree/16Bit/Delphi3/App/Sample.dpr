program Sample;

uses
  Forms,
  Main in 'Main.pas' {MainForm},
  ValidInfo in 'ValidInfo.pas' {ValidDlg},
  ParseInfo in 'ParseInfo.pas' {ParseDlg},
  IcXMLStrings in 'Comp\IcXMLStrings.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TValidDlg, ValidDlg);
  Application.CreateForm(TParseDlg, ParseDlg);
{$IFDEF PROFILE} ProfOnli.ProfOnlineOperation; {$ENDIF}
  Application.Run;
end.
