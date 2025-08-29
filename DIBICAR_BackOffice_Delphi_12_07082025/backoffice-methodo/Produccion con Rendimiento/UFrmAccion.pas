unit UFrmAccion;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TFrmAccion = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    RdEdita: TRadioButton;
    RdRinde: TRadioButton;
    RdImprime: TRadioButton;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAccion: TFrmAccion;

implementation

uses Unit1, UProduccionArticulos;

{$R *.dfm}

procedure TFrmAccion.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmAccion.Button1Click(Sender: TObject);
begin
   if RdEdita.Checked then
       frmMProduccionArticulos.Editar.Click
   else
      if RdRinde.Checked then
          frmMProduccionArticulos.BitBtn1.Click
      else
         if RdImprime.Checked then
             frmMProduccionArticulos.BtImprime.Click
         else begin
              ShowMessage('Debe seleccionar una acción');
              Exit;
      end;
   FrmAccion.Close;
end;

end.
