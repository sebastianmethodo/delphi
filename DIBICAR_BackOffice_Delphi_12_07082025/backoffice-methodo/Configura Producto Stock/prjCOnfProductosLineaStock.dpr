program prjCOnfProductosLineaStock;

uses
  Forms,
  UConfProductosLineaStock in 'UConfProductosLineaStock.pas' {frmConfProductosLineaStock},
  UProductos in 'UProductos.pas' {frmProductos};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmConfProductosLineaStock, frmConfProductosLineaStock);
  Application.Run;
end.
