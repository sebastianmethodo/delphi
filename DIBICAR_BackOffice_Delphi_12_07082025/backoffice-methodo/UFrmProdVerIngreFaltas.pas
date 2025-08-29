unit UFrmProdVerIngreFaltas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, Buttons, ExtCtrls, DmBD, shared,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmProdVerIngreFalta = class(TForm)
    Panel1: TPanel;
    Editar: TBitBtn;
    DataSource1: TDataSource;
    BtnSalir: TBitBtn;
    DBGrid1: TDBGrid;
    MemIngreFalta: TFDMemTable;
    MemIngreFaltacodart: TIntegerField;
    MemIngreFaltanombreart: TStringField;
    MemIngreFaltacantidadfalta: TFloatField;
    MemIngreFaltaUnidad: TStringField;
    procedure EditarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    bodegaorigen:integer;
  end;

var
  FrmProdVerIngreFalta: TFrmProdVerIngreFalta;


implementation

{$R *.DFM}

uses UFrmSolicituPedido;

procedure TFrmProdVerIngreFalta.EditarClick(Sender: TObject);
begin
  Application.CreateForm(TFrmSolicituPedido, FrmSolicituPedido);
  FrmSolicituPedido.Estado.Caption := 'Produccion';
  FrmSolicituPedido.ShowModal;
  close;
end;

end.
