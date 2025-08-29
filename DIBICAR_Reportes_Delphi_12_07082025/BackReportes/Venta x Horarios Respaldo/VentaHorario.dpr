program VentaHorario;

uses
  Forms,
  UFrmFiltroVtaHorario in 'UFrmFiltroVtaHorario.pas' {Form1},
  UFrmRptVtaHorario in 'UFrmRptVtaHorario.pas' {FrmRptVtaHorario};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TFrmRptVtaHorario, FrmRptVtaHorario);
  Application.Run;
end.
