unit UFrmLibreFormaPago;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,ufrmpropinaformapago;

type
  TFrmLibreFormaPago = class(TForm)
    GroupBox1: TGroupBox;
    Efectivo: TRadioButton;
    Con_Propina: TRadioButton;
    Sin_Propina: TRadioButton;
    Egreso: TRadioButton;
    Descuento: TRadioButton;
    Propina: TRadioButton;
    Salir: TButton;
    procedure SalirClick(Sender: TObject);
    procedure Con_PropinaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmLibreFormaPago: TFrmLibreFormaPago;

implementation

{$R *.DFM}

procedure TFrmLibreFormaPago.SalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmLibreFormaPago.Con_PropinaClick(Sender: TObject);
begin
Application.CreateForm(TFrmPropinaFormaPago,FrmPropinaFormaPago);
FrmPropinaFormaPago.ShowModal;
//FrmPropinaFormaPago.Destroy;
end;

end.
