program Project1;

uses
  Forms,
  FrmFiltroDetalleMesas in 'FrmFiltroDetalleMesas.pas' {Form1},
  UFrmRptDetalleMesas in 'UFrmRptDetalleMesas.pas' {Form2};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
