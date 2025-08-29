unit UFrmECentroIngreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Db, DBTables;

type
  TFrmECentroIngreso = class(TForm)
    GroupBox1: TGroupBox;
    Borrar: TButton;
    Cancelar: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Codigo: TEdit;
    Nombre: TEdit;
    procedure CancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmECentroIngreso: TFrmECentroIngreso;

implementation
uses UFrmMCentroIngreso;
{$R *.DFM}


procedure TFrmECentroIngreso.CancelarClick(Sender: TObject);
begin
  close;
end;

end.
