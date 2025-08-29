unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids;

type
  TForm2 = class(TForm)
    ListBox1: TListBox;
    ListBox2: TListBox;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    StringGrid1: TStringGrid;
    Button3: TButton;
    Button4: TButton;
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation
uses unit1;
{$R *.DFM}

procedure TForm2.Button2Click(Sender: TObject);
begin
        close;
end;

procedure TForm2.FormActivate(Sender: TObject);
var
i:integer;
begin
        ListBox1.Items.Clear;
        For i:=0 to Form1.DBGrid1.FieldCount - 1 do
        ListBox1.Items.Add(Form1.DBGrid1.Columns.Items[i].FieldName);
        ListBox2.Items.Clear;
        For i:=0 to Form1.DBGrid2.FieldCount - 1 do
        ListBox2.Items.Add(Form1.DBGrid2.Columns.Items[i].FieldName);

end;

procedure TForm2.Button1Click(Sender: TObject);
begin
        StringGrid1.Cells[0,StringGrid1.RowCount-1]:=ListBox1.Items.Strings[ListBox1.ItemIndex];
        StringGrid1.Cells[1,StringGrid1.RowCount-1]:=ListBox2.Items.Strings[ListBox2.ItemIndex];
        StringGrid1.RowCount:=StringGrid1.RowCount+1;
end;

procedure TForm2.Button3Click(Sender: TObject);
var i:integer;
begin
for i:=0 to listbox1.items.count-1 do begin
        StringGrid1.Cells[0,StringGrid1.RowCount-1]:=ListBox1.Items.Strings[i];
        StringGrid1.Cells[1,StringGrid1.RowCount-1]:=ListBox2.Items.Strings[i];
        StringGrid1.RowCount:=StringGrid1.RowCount+1;
end;

end;

procedure TForm2.Button4Click(Sender: TObject);
begin

stringgrid1.rowcount:=2;
end;

end.
