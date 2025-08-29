program Pventacompra;

uses
  Forms,
  Uventacompra in 'Uventacompra.pas' {Form1},
  Urptventacompra in 'Urptventacompra.pas' {frmrptventacompra};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(Tfrmrptventacompra, frmrptventacompra);
  Application.Run;
end.
