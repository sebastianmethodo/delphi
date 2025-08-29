unit UFrmRptCDiaria;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls;

type
  TFrmCDiariaHist = class(TForm)
    DateTimePicker1: TDateTimePicker;
    Label1: TLabel;
    Aceptar: TButton;
    Cancelar: TButton;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCDiariaHist: TFrmCDiariaHist;

implementation

{$R *.DFM}

procedure TFrmCDiariaHist.FormActivate(Sender: TObject);
begin
Date;
end;

end.
