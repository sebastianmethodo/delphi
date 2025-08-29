unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Encryp;

type
  TForm1 = class(TForm)
    a: TTomEncryption;
    Button1: TButton;
    Edit1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    b_decriptar: TButton;
    procedure Button1Click(Sender: TObject);
    procedure b_decriptarClick(Sender: TObject);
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
begin
   a.input:=edit1.text;
   a.action:=atEncryption;
   a.execute;
   Label1.Caption:=a.output;
   Edit2.Text:=a.Output;
   a.input:=Label1.Caption;
   a.action:=atDecryption;
   a.execute;
   Label2.Caption:=a.output;
end;

procedure TForm1.b_decriptarClick(Sender: TObject);
begin
   a.input:=Edit3.Text;
   a.action:=atDecryption;
   a.execute;
   Edit4.Text:=a.output;
end;


end.
