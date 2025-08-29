unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DotmatrX;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Label1: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
const
  cLen = 48;
var
  i:integer;
begin
  BeginPrn;
  PrnLn(CBrush('Some demo price.',cLen));
  PrnLn(Fill('-',cLen));
  PrnLn(CBrush('Pos N',5)+'|'+
        CBrush('Name',20)+'|'+
        CBrush('Quantity',10)+'|'+
        CBrush('Cost',10)
        );
  PrnLn(Fill('-',cLen));
  i:=10;
  while i > 0 do
    begin
    Prn(RBrush(IntToStr(10-i)+'.',5)+'|');
    PrnLn(LBrush('Name '+Chr(Round(Random(i+100)+32)),20)+'|'+
          RBrush(IntToStr(Round(Random(i+1000))),10)+'|'+
          RBrush(IntToStr(Round(Random(i+100))),10)
          );
    dec(i);
    end;
  PrnLn(Fill('-',cLen));
  PrnLn(RBrush('Totally',26)+'|'+
        RBrush(IntToStr(Round(Random(i+1000))),10)+'|'+
        RBrush(IntToStr(Round(Random(i+100))),10)
        );
  PrnLn(Fill('-',cLen));
  PrnLn('');
  PrnLn('');
  PrnLn(Label1.Caption);
  EndPrn;
end;

end.
