program Project1;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  dotmatrx in 'dotmatrx.pas' {LX300};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TLX300, LX300);
  Application.Run;
end.
