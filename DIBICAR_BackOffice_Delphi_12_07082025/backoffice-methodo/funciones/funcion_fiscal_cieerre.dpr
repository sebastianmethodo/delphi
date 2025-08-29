program funcion_fiscal_cieerre;

uses
  Forms,
  funciones in 'funciones.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
