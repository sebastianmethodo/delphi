unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TForm1 = class(TForm)
    Edit1: TEdit;
    Button1: TButton;
    Edit2: TEdit;
    Button2: TButton;
    Edit3: TEdit;
    Label1: TLabel;
    cbx_dias: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    function SoloNumeros(s:string):string;
    function Encri(s:string):string;
    function Encri2(s:string):string;
    function Decri(s:string):string;
    function Decri2(s:string):string;
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
 edit2.Text:=Encri2(edit1.text);

end;

function TForm1.SoloNumeros(s:string):string;
var i:integer;
begin
  result:='';
  for i:=1 to length(s) do begin
    If ord(s[i]) in [48..57] then
      result:=result+s[i];
  end;
end;

function TForm1.Encri(s:string):string;
var i,j:integer;
    tmp:string;
begin
  result:='';
  j:=1;
  for i:=1 to length(s) do begin
    case j of
      1 : begin
            tmp:=IntToStr(strToInt(s[i])+3);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            inc(j);
          end;
      2 : begin
            tmp:=IntToStr(strToInt(s[i])+1);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            inc(j);
          end;
      3 : begin
            tmp:=IntToStr(strToInt(s[i])+2);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            j:=1;
          end;
    end;
  end;
end;

function TForm1.Decri(s:string):string;
var i,j:integer;
    tmp:string;
begin
  result:='';
  j:=1;
  for i:=1 to length(s) do begin
    case j of
      1 : begin
            tmp:=IntToStr(strToInt(s[i])-3+10);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            inc(j);
          end;
      2 : begin
            tmp:=IntToStr(strToInt(s[i])-1+10);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            inc(j);
          end;
      3 : begin
            tmp:=IntToStr(strToInt(s[i])-2+10);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            j:=1;
          end;
    end;
  end;
end;

function TForm1.Decri2(s:string):string;
var i,j:integer;
    tmp:string;
begin
  result:='';
  j:=1;
  for i:=1 to length(s) do begin
    if (i<>2) and (i<>3) and (i<>5) and (i<>6) and (i<>8) and (i<>9) and (i<>11) and (i<>12) then begin
      case j of
        1 : begin
              tmp:=IntToStr(strToInt(s[i])-3+10);
              if length(tmp)=2 then
                tmp:=copy(tmp,2,1);
              result:=result+tmp;
              inc(j);
            end;
        2 : begin
              tmp:=IntToStr(strToInt(s[i])-1+10);
              if length(tmp)=2 then
                tmp:=copy(tmp,2,1);
              result:=result+tmp;
              inc(j);
            end;
        3 : begin
              tmp:=IntToStr(strToInt(s[i])-2+10);
              if length(tmp)=2 then
                tmp:=copy(tmp,2,1);
              result:=result+tmp;
              j:=1;
            end;
      end;
    end;
  end;
end;

Function TForm1.Encri2(s:string):string;
var i,j:integer;
    tmp:string;
begin
  randomize;
  result:='';
  j:=1;
  for i:=1 to length(s) do begin
    case j of
      1 : begin
            tmp:=IntToStr(strToInt(s[i])+3);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            inc(j);
          end;
      2 : begin
            tmp:=IntToStr(strToInt(s[i])+1);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            inc(j);
          end;
      3 : begin
            tmp:=IntToStr(strToInt(s[i])+2);
            if length(tmp)=2 then
              tmp:=copy(tmp,2,1);
            result:=result+tmp;
            j:=1;
          end;
    end;
    if (i=1) then
      result := result + copy(cbx_dias.Text,1,1) + IntTostr(random(10));
    if (i=2) then
      result := result + copy(cbx_dias.Text,2,1) + IntTostr(random(10));
    if (i=3) then
      result := result + copy(cbx_dias.Text,3,1) + IntTostr(random(10));
    if (i=4) then
      result := result + copy(cbx_dias.Text,4,1) + IntTostr(random(10));

  end;
end;



procedure TForm1.Button2Click(Sender: TObject);
begin
  edit3.Text:=Decri2(edit2.text);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  cbx_dias.ItemIndex:=0;
end;

end.
