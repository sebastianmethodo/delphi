unit UFrmPrototipoER;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBTables;

type
  TFrmPrototipoER = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Database1: TDatabase;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPrototipoER: TFrmPrototipoER;

implementation

uses UFrmEstadoResulltados;

{$R *.dfm}

procedure TFrmPrototipoER.Button2Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFrmPrototipoER.Button1Click(Sender: TObject);
begin


   Application.CreateForm(TFrmEstadoResultados, FrmEstadoResultados);
   FrmEstadoResultados.Show;
end;

end.
