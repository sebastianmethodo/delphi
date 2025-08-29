unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, ScrollView, CustomGridViewControl, CustomGridView,
  DBGridView, ExtCtrls, DBCtrls, StdCtrls, Mask;

type
  TForm1 = class(TForm)
    MasterTable: TADOTable;
    DetailTable: TADOTable;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    ADOConnection1: TADOConnection;
    Panel1: TPanel;
    DBGridView1: TDBGridView;
    Panel2: TPanel;
    DBGridView2: TDBGridView;
    Splitter1: TSplitter;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
var
  SourceStr: string;
begin
  SourceStr := ExtractFilePath(ParamStr(0)) + '..\data\dbdemos.mdb';
  ADOConnection1.Close;
  ADOConnection1.ConnectionString :=	'Provider=Microsoft.Jet.OLEDB.4.0;' +
  																		'User ID=Admin;' +
                                      'Data Source=' + SourceStr + ';' +
                                      'Mode=ReadWrite;Extended Properties="";' +
                                      'Jet OLEDB:System database="";' +
                                      'Jet OLEDB:Registry Path="";' +
                                      'Jet OLEDB:Database Password="";' +
                                      'Jet OLEDB:Engine Type=5;' +
                                      'Jet OLEDB:Database Locking Mode=1;' +
                                      'Jet OLEDB:Global Partial Bulk Ops=2;' +
                                      'Jet OLEDB:Global Bulk Transactions=1;' +
                                      'Jet OLEDB:New Database Password="";' +
                                      'Jet OLEDB:Create System Database=False;' +
                                      'Jet OLEDB:Encrypt Database=False;' +
                                      'Jet OLEDB:Don' + Char(39) + 't Copy Locale on Compact=False;' +
                                      'Jet OLEDB:Compact Without Replica Repair=False;' +
                                      'Jet OLEDB:SFP=False';
  ADOConnection1.Open;
  MasterTable.Close;
  DetailTable.Close;
  MasterTable.Open;
  DetailTable.Open;
end;

end.
