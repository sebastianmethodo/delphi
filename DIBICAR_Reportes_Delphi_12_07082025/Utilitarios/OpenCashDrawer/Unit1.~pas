unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, CPort,Printers,dotmatrx;

type
  TForm1 = class(TForm)
    Button1: TButton;
    ComPort: TComPort;
    Button2: TButton;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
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
Var Str:string;
begin
 {Printer.Canvas.TextOut(0,0,
  Chr(27) + CHR(112) + CHR(48) + CHR(100) + CHR(100));}
  {rinter.printerindex:=0;
  Printer.BeginDoc;
  Printer.Canvas.TextOut(0,0,
  chr(112) + 'p'+ CHR(0) + CHR(100) + CHR(250));
  Printer.canvas.font.size:=10;
  Printer.canvas.font.name:='Control';
  Printer.Canvas.TextOut(0,0,'A');
  Printer.enddoc;}
  try begin
  Form1.ComPort.open;
  Str:='0000000000';
  Form1.ComPort.WriteStr(Str);
  str:=chr(VK_ESCAPE) + 'p'+ CHR(0) + CHR(100) + CHR(250);
  Form1.ComPort.WriteStr(Str);
  Form1.ComPort.close;
  end;
  except
  end;




end;

procedure TForm1.Button2Click(Sender: TObject);
begin
BeginPrn;
Prnln(Chr(27) + CHR(112) + CHR(48) + CHR(100) + CHR(100));
EndPrn;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
BeginPrn;
Prn(Chr(27) + CHR(112) + CHR(48) + CHR(100) + CHR(100));
EndPrn;
end;

end.
