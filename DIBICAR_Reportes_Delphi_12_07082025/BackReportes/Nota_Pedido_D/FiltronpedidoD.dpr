program FiltronpedidoD;

uses
  Vcl.Forms,
  Filtronpedido in 'Filtronpedido.pas' {Filtronotapedido};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFiltronotapedido, Filtronotapedido);
  Application.Run;
end.
