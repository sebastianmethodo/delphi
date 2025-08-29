program Project1;

uses
  Forms,
  UFrmRptTrans in 'UFrmRptTrans.pas' {FrmRptTransfer},
  UFrmFiltroTrans in 'UFrmFiltroTrans.pas' {FrmFiltroTrans};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFrmFiltroTrans, FrmFiltroTrans);
  Application.CreateForm(TFrmRptTransfer, FrmRptTransfer);
  Application.Run;
end.
