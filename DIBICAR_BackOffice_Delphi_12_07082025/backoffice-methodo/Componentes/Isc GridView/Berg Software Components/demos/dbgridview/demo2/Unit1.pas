unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ADODB, DB, ScrollView, CustomGridViewControl, CustomGridView,
  GridView, DBGridView, StdCtrls, ComCtrls, ExtCtrls, SharedCommon, Menus,
  XPMan, Grids, DBGrids, Columns, DBColumns, ImgList, Mask, DBCtrls;

type
  TForm1 = class(TForm)
    DataSource1: TDataSource;
    SaveDialog1: TSaveDialog;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Exit1: TMenuItem;
    XPManifest1: TXPManifest;
    StatusBar1: TStatusBar;
    ExportToCSV1: TMenuItem;
    PopupMenu1: TPopupMenu;
    MakeEditable1: TMenuItem;
    ImageList1: TImageList;
    Select1: TMenuItem;
    SelectFullRow1: TMenuItem;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Memo1: TMemo;
    Button2: TButton;
    Button4: TButton;
    DBGridView1: TDBGridView;
    GroupBox1: TGroupBox;
    DBEdit1: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    DBNavigator1: TDBNavigator;
    procedure DBGridView1SortColumn(Sender: TObject; ACol: Integer;
      Ascending: Boolean);
    procedure Button2Click(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure ExportToCSV1Click(Sender: TObject);
    procedure DBGridView1InputAccept(Sender: TObject; var Accept: Boolean);
    procedure DBGridView1SelectCell(Sender: TObject; ACol, ARow: Integer);
    procedure DBGridView1FooterClick(Sender: TObject; ACol: Integer);
    procedure MakeEditable1Click(Sender: TObject);
    procedure SelectFullRow1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses Unit2;

{$R *.dfm}

procedure TForm1.DBGridView1SortColumn(Sender: TObject; ACol: Integer;
  Ascending: Boolean);
var
	DirectionStr: string;
begin
  if RadioButton2.Checked then { Query }
  begin
    if Ascending then DirectionStr := 'ASC'
      else DirectionStr := 'DESC';

    DataModule2.ADOQuery1.SQL.Text := Memo1.Text + ' ORDER BY '
      + TDBCustomColumn(DBGridView1.Columns[ACol]).FieldName
      + ' ' + DirectionStr;

    DataSource1.DataSet.Active := True;
  end else
  begin
	  if Ascending then DirectionStr := 'ASC'
  	  else DirectionStr := 'DESC';

    DataModule2.ADOTable1.Sort := TDBCustomColumn(DBGridView1.Columns[ACol]).FieldName + ' ' + DirectionStr;
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  if RadioButton1.Checked then
  begin
    DataSource1.DataSet := DataModule2.ADOTable1;
  end else
  begin
    DataModule2.ADOQuery1.SQL.Text := Memo1.Text;
    DataModule2.ADOQuery1.Open;
    DataSource1.DataSet := DataModule2.ADOQuery1;
  end;
  DataSource1.DataSet.Active := True;
  StatusBar1.Panels[0].Text := 'DataSet Active. Total ' + IntToStr(DBGridView1.RowCount) + ' rows.';
end;

procedure TForm1.Exit1Click(Sender: TObject);
begin
  Close;
end;

procedure TForm1.RadioButton1Click(Sender: TObject);
begin
  Memo1.Enabled := False;
end;

procedure TForm1.RadioButton2Click(Sender: TObject);
begin
  Memo1.Enabled := True;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  DataSource1.DataSet.Active := False;
end;

procedure TForm1.ExportToCSV1Click(Sender: TObject);
begin
  if SaveDialog1.Execute then
    DBGridView1.SaveToTextFile(SaveDialog1.FileName);
end;

procedure TForm1.DBGridView1InputAccept(Sender: TObject;
  var Accept: Boolean);
var
  i: Integer;
begin
  Accept := False;
  if DataSource1.DataSet is TADOQuery then
  begin
    ShowMessage('You can not add new record in read-only DataSet.');
    Exit;
  end;
  for i := 0 to DBGridView1.Columns.Count - 1 do
  begin
    if DBGridView1.Columns[i].InputValue <> '' then Accept := True;
  end;
end;

procedure TForm1.DBGridView1SelectCell(Sender: TObject; ACol,
  ARow: Integer);
begin
  StatusBar1.Panels[1].Text := 'Current Cell: ' + IntToStr(ACol) + ',' + IntToStr(ARow);
end;

procedure TForm1.DBGridView1FooterClick(Sender: TObject; ACol: Integer);
begin
  case DBGridView1.Columns[ACol].Field.DataType of
    ftInteger, ftSmallint, ftFloat: DBGridView1.CalculateFooter;
  end;
end;

procedure TForm1.MakeEditable1Click(Sender: TObject);
begin
	if RadioButton2.Checked then
  begin
    MessageDlg('You can not edit read-only DataSet. Select From Table radio button to edit TTable.', mtWarning, [mbOk], 0);
    Exit;
  end;
  if (DBGridView1.SelectedColumn >= 0) and (DBGridView1.SelectedColumn < DBGridView1.Columns.Count) then
  begin
    DBGridView1.Columns[DBGridView1.SelectedColumn].Options := DBGridView1.Columns[DBGridView1.SelectedColumn].Options + [coEditing];
  end;
end;

procedure TForm1.SelectFullRow1Click(Sender: TObject);
begin
	if TMenuItem(Sender).Checked then DBGridView1.Options := DBGridView1.Options + [goSelectFullRow]
  	else DBGridView1.Options := DBGridView1.Options - [goSelectFullRow];

end;

end.
