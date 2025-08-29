unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, DBTables, Grids, DBGrids,unit2, Gauges;

type
  TForm1 = class(TForm)
    origen: TTable;
    destino: TTable;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    tablaorigen: TEdit;
    tabladestino: TEdit;
    Abrirorigen: TButton;
    Abrirdestino: TButton;
    Copiar: TButton;
    Label3: TLabel;
    Label4: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Label5: TLabel;
    Button1: TButton;
    Button2: TButton;
    Gauge1: TGauge;
    ComboBox1: TComboBox;
    BD: TEdit;
    Label6: TLabel;
    bddestino: TEdit;
    Label7: TLabel;
    procedure AbrirorigenClick(Sender: TObject);
    procedure AbrirdestinoClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CopiarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
implementation

{$R *.DFM}

procedure TForm1.AbrirorigenClick(Sender: TObject);
var
i:integer;
begin
   origen.close;
   Origen.DatabaseName:=bd.text;
   origen.TableName:=tablaorigen.Text;
   origen.open;
   ComboBox1.Items.Clear;
   For i:=0 to DBGrid1.FieldCount - 1 do
   ComboBox1.Items.Add(DBGrid1.Columns.Items[i].FieldName);
end;

procedure TForm1.AbrirdestinoClick(Sender: TObject);
begin
   destino.close;
   destino.DatabaseName:=bddestino.text;
   destino.TableName:=tabladestino.Text;
   destino.open;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
        close;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
        Form2.ShowModal;
end;

procedure TForm1.CopiarClick(Sender: TObject);
var
i:integer;
begin
        origen.Filtered:=false;
        origen.Filter:=ComboBox1.Text+'>='+Edit1.Text+' and '+ComboBox1.Text+'<='+Edit2.Text;
        origen.Filtered:=true;
        Gauge1.Progress:=0;
        Gauge1.MaxValue:=origen.RecordCount;
        origen.First;
        while not origen.Eof do
        begin
          destino.append;
          for i:=1 to Form2.StringGrid1.RowCount-2 do
             if Form2.StringGrid1.Cells[1,i]<> '' then
              destino.FieldByName(Form2.StringGrid1.Cells[1,i]).value:=
              origen.FieldByName(Form2.StringGrid1.Cells[0,i]).value;
          destino.Post;
          origen.Next;
          Gauge1.Progress:=Gauge1.Progress+1;
        end;
        origen.Filtered:=false;
end;

end.
