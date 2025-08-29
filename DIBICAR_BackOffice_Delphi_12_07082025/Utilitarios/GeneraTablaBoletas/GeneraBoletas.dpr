program GeneraBoletas;

uses
  Forms,
  uGeneraBoletas in 'uGeneraBoletas.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
