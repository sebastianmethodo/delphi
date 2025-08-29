program EstadoResultado;

uses
  Forms,
  UFrmPrototipoER in 'UFrmPrototipoER.pas' {FrmPrototipoER},
  UFrmEstadoResulltados in 'UFrmEstadoResulltados.pas' {FrmEstadoResultados},
  UFrmRptEstadoResultados in 'UFrmRptEstadoResultados.pas' {FrmRptEstadoResultados};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFrmPrototipoER, FrmPrototipoER);
  Application.CreateForm(TFrmEstadoResultados, FrmEstadoResultados);
  Application.CreateForm(TFrmRptEstadoResultados, FrmRptEstadoResultados);
  Application.Run;
end.
