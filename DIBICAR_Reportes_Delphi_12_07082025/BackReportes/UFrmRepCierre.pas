unit UFrmRepCierre;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls;

type
  TFrmRepCierre = class(TForm)
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure inserta(id:integer);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRepCierre: TFrmRepCierre;

implementation

{$R *.DFM}


procedure TFrmRepCierre.FormActivate(Sender: TObject);
begin
Rpt.First;
with rpt do begin
if FindKey([2]) then CheckBox2.Checked:=true;
if FindKey([3]) then CheckBox3.Checked:=true;
if FindKey([4]) then CheckBox4.Checked:=true;
if FindKey([5]) then CheckBox5.Checked:=true;
if FindKey([6]) then CheckBox6.Checked:=true;
if FindKey([7]) then CheckBox7.Checked:=true;
if FindKey([8]) then CheckBox8.Checked:=true;
if FindKey([9]) then CheckBox9.Checked:=true;
if FindKey([10]) then CheckBox10.Checked:=true;
if FindKey([11]) then CheckBox11.Checked:=true;
if FindKey([12]) then CheckBox12.Checked:=true;
if FindKey([13]) then CheckBox13.Checked:=true;
if FindKey([14]) then CheckBox14.Checked:=true;
if FindKey([15]) then CheckBox15.Checked:=true;
if FindKey([16]) then CheckBox16.Checked:=true;
end;
end;

procedure TFrmRepCierre.inserta(id:integer);
begin
rpt.Append;
RptNrep.Value:=id;
rpt.post;
end;

procedure TFrmRepCierre.Button1Click(Sender: TObject);
begin
with rpt do
begin
while not eof do
delete;
if CheckBox2.Checked=true then inserta(2);
if CheckBox3.Checked=true then inserta(3);
if CheckBox4.Checked=true then inserta(4);
if CheckBox5.Checked=true then inserta(5);
if CheckBox6.Checked=true then inserta(6);
if CheckBox7.Checked=true then inserta(7);
if CheckBox8.Checked=true then inserta(8);
if CheckBox9.Checked=true then inserta(9);
if CheckBox10.Checked=true then inserta(10);
if CheckBox11.Checked=true then inserta(11);
if CheckBox12.Checked=true then inserta(12);
if CheckBox13.Checked=true then inserta(13);
if CheckBox14.Checked=true then inserta(14);
if CheckBox15.Checked=true then inserta(15);
if CheckBox16.Checked=true then inserta(16);
end;
close;
end;

procedure TFrmRepCierre.Button2Click(Sender: TObject);
begin
close;
end;

end.
