program Project1;

uses
  Forms,
  UFrmRptGuia in 'UFrmRptGuia.pas' {FrmRptGuia},
  UFrmGuiaDesp in 'UFrmGuiaDesp.pas' {FrmGuiaDesp};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmGuiaDesp, FrmGuiaDesp);
  Application.CreateForm(TFrmRptGuia, FrmRptGuia);
  Application.Run;
end.
