program Project2;

uses
  Forms,
  ufrmRptGuiasDetalle in 'ufrmRptGuiasDetalle.pas' {frmRptGuiaDetalle},
  Prj_RptGuiasDetalle in 'Prj_RptGuiasDetalle.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TfrmRptGuiaDetalle, frmRptGuiaDetalle);
  Application.Run;
end.
