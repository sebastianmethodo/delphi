unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, QuickRpt, DB, DBTables;

type
  TForm1 = class(TForm)
    QRCompositeReport1: TQRCompositeReport;
    Button1: TButton;
    Button2: TButton;
    Database1: TDatabase;
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button2Click(Sender: TObject);
begin
      Application.Terminate;
end;

end.
