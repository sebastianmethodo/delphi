program Detmovart_Hist;

uses
  Forms,
  Udetmovarthist in 'Udetmovarthist.pas' {frmDetmovarthist};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmDetmovarthist, frmDetmovarthist);
  Application.Run;
end.
