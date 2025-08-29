unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, DBTables, ScrollView, CustomGridViewControl,
  CustomGridView, GridView, DBGridView, Grids, DBGrids, DBCtrls, ExtCtrls, DateUtils, ShellApi,
  ImgList, ComCtrls, Menus, Mask, XPMan, Buttons;

type
  TForm1 = class(TForm)
    DBGridView1: TDBGridView;
    Table1: TTable;
    DataSource1: TDataSource;
    Button2: TButton;
    Memo1: TMemo;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Query1: TQuery;
    Button3: TButton;
    CheckBox1: TCheckBox;
    Button4: TButton;
    ImageList1: TImageList;
    CheckBox2: TCheckBox;
    Button7: TButton;
    Button8: TButton;
    ListBox1: TListBox;
    CheckBox3: TCheckBox;
    MainMenu1: TMainMenu;
    Commands1: TMenuItem;
    ChangeFieldName1: TMenuItem;
    Convert1: TMenuItem;
    ClearRows1: TMenuItem;
    SetRecordFromCode1: TMenuItem;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DBNavigator1: TDBNavigator;
    Label3: TLabel;
    DBText1: TDBText;
    Label4: TLabel;
    DBText2: TDBText;
    About1: TMenuItem;
    Label5: TLabel;
    DBText3: TDBText;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    Label6: TLabel;
    ConvertSalaryColumn1: TMenuItem;
    LastNameColumnasCoboboxColumn1: TMenuItem;
    ScrollToRow01: TMenuItem;
    CheckBox4: TCheckBox;
    PopupMenu1: TPopupMenu;
    MakeEditable1: TMenuItem;
    XPManifest1: TXPManifest;
    RowHeightofSelectedRow1: TMenuItem;
    Button1: TButton;
    Button9: TButton;
    Button5: TButton;
    SpeedButton1: TSpeedButton;
    SaveDialog1: TSaveDialog;
    procedure Button2Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Label1MouseEnter(Sender: TObject);
    procedure Label1MouseLeave(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBGridView1CellColoring(Sender: TObject; ACol, ARow: Integer;
      var CellColor, GridColor: TColor; CellState: TCellState);
    procedure CheckBox1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure DBGridView1SortColumn(Sender: TObject; ACol: Integer;
      Ascending: Boolean);
    procedure CheckBox2Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure DBGridView1SelectCell(Sender: TObject; ACol, ARow: Integer);
    procedure CheckBox3Click(Sender: TObject);
    procedure DBGridView1Change(Sender: TObject; ACol, ARow: Integer);
    procedure ChangeFieldName1Click(Sender: TObject);
    procedure Convert1Click(Sender: TObject);
    procedure ClearRows1Click(Sender: TObject);
    procedure SetRecordFromCode1Click(Sender: TObject);
    procedure About1Click(Sender: TObject);
    procedure ConvertSalaryColumn1Click(Sender: TObject);
    procedure LastNameColumnasCoboboxColumn1Click(Sender: TObject);
    procedure DBGridView1ApplyCell(Sender: TObject; ACol, ARow: Integer;
      var Value: WideString);
    procedure ScrollToRow01Click(Sender: TObject);
    procedure DBGridView1CellFormating(Sender: TObject; ACol,
      ARow: Integer; Value: WideString; var TextColor: TColor;
      var FontStyle: TFontStyles; CellState: TCellState);
    procedure CheckBox4Click(Sender: TObject);
    procedure MakeEditable1Click(Sender: TObject);
    procedure DBGridView1MeasuringRowHeight(Sender: TObject;
      Index: Integer; var RowHeight: Integer);
    procedure RowHeightofSelectedRow1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure DBGridView1AfterEdit(Sender: TObject; ACol, ARow: Integer;
      Value: WideString);
    procedure DBGridView1EditAccept(Sender: TObject; ACol, ARow: Integer;
      Value: WideString; var Accept: Boolean);
    procedure DBGridView1BeforeEdit(Sender: TObject; ACol, ARow: Integer;
      var Accept: Boolean);
    procedure DBGridView1Edit(Sender: TObject; ACol, ARow: Integer;
      Value: WideString);
    procedure Button5Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
  public

  end;

var
  Form1: TForm1;
  ColorOfRows: TColor = $00FFFAFA;

implementation

uses
	Columns, ColumnClasses, DBColumns;

{$R *.dfm}

procedure TForm1.Button2Click(Sender: TObject);
begin
  if RadioButton2.Checked	then Query1.SQL.Text := Memo1.Text;
	{ note: When you set Active to true in DataSet, Grid will be
				  automaticaly loaded with Data from DataSet. If Grid
          does not contain any column yet, columns will be added
          automaticaly. Each field in DataSet will get appropriate
          column type. }
  DBGridView1.Columns.Clear;
  DataSource1.DataSet.Active := True;
end;

procedure TForm1.RadioButton2Click(Sender: TObject);
begin
  DBGridView1.Columns.Clear;
	Memo1.Enabled := RadioButton2.Checked;
  if RadioButton2.Checked then DataSource1.DataSet := Query1 else DataSource1.DataSet := Table1;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  DataSource1.DataSet.Active := False;
  DBGridView1.Columns.Clear;
end;

procedure TForm1.Label1MouseEnter(Sender: TObject);
begin
  TLabel(Sender).Font.Style := [fsUnderline];
end;

procedure TForm1.Label1MouseLeave(Sender: TObject);
begin
  TLabel(Sender).Font.Style := [];
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  C: HCURSOR;
begin
  C := LoadCursor(0, IDC_HAND);
  if C <> 0 then Screen.Cursors[crHandPoint] := C;
  Table1.DatabaseName := ExtractFilePath(ParamStr(0)) + '..\..\data';
  Table1.TableName := 'employee';

  Query1.DatabaseName := ExtractFilePath(ParamStr(0)) + '..\..\data';
  DataSource1.DataSet := Table1;

  if CheckBox3.Checked
    then DBGridView1.DataAwareOptions := DBGridView1.DataAwareOptions + [doBufferRecords]
    else DBGridView1.DataAwareOptions := DBGridView1.DataAwareOptions - [doBufferRecords];
end;

procedure TForm1.DBGridView1CellColoring(Sender: TObject; ACol,
  ARow: Integer; var CellColor, GridColor: TColor; CellState: TCellState);
begin
 	if (not (csSelected in CellState)) and (ARow mod 2 = 0) and (CheckBox4.Checked) then CellColor := RGB(245, 245, 245);
end;

procedure TForm1.CheckBox1Click(Sender: TObject);
begin
	if CheckBox1.Checked then DBGridView1.Options := DBGridView1.Options + [goMultiSelect, goSelectFullRow]
  	else DBGridView1.Options := DBGridView1.Options - [goMultiSelect, goSelectFullRow];
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
	if not DataSource1.DataSet.Active then Exit;
  if DataSource1.DataSet is TQuery then
  begin
    ShowMessage('Rows can not be added in "ReadOnly" DataSet such as TQuery. You can activate Table DataSet and to try again.');
    Exit;
  end;
  DBGridView1.Columns[0].DefaultValue := IntToStr(Random(1000));
  DBGridView1.Columns[1].DefaultValue := 'new Last Name';
  DBGridView1.Columns[2].DefaultValue := 'new First Name';
  DBGridView1.Columns[3].DefaultValue := IntToStr(Random(100));
  DBGridView1.Columns[4].DefaultValue := DateToStr(Today);
  DBGridView1.Columns[5].DefaultValue := IntToStr(Random(2));
  DBGridView1.Columns[6].DefaultValue := IntToStr(Random(100000));
  DBGridView1.AddRow;
end;

procedure TForm1.DBGridView1SortColumn(Sender: TObject; ACol: Integer;
  Ascending: Boolean);
var
	DirectionStr: string;
begin
	if TDBCustomColumn(DBGridView1.Columns[ACol]).FieldName = '' then Exit;

	if Ascending then DirectionStr := 'ASC'
  	else DirectionStr := 'DESC';

  Query1.SQL.Text := Memo1.Text + ' ORDER BY '
  	+ TDBCustomColumn(DBGridView1.Columns[ACol]).FieldName
    + ' ' + DirectionStr;

  Query1.Open;
end;

procedure TForm1.CheckBox2Click(Sender: TObject);
begin
	if CheckBox2.Checked then DBGridView1.Options := DBGridView1.Options + [goIndicator]
  	else DBGridView1.Options := DBGridView1.Options - [goIndicator];
end;

procedure TForm1.Button7Click(Sender: TObject);
begin
	if not DataSource1.DataSet.Active then Exit;
  DBGridView1.DeleteRow(DBGridView1.SelectedRow);
  if DBGridView1.SelectedRow >= DBGridView1.RowCount then DBGridView1.SelectedRow := DBGridView1.RowCount - 1;
end;

procedure TForm1.Button8Click(Sender: TObject);
begin
	if not DataSource1.DataSet.Active then Exit;
  DataSource1.DataSet.Edit;
  DataSource1.DataSet.Fields[1].AsString := 'test';
  DataSource1.DataSet.Post;
end;

procedure TForm1.DBGridView1SelectCell(Sender: TObject; ACol,
  ARow: Integer);
begin
  ListBox1.Items.Add('OnSelect ' + IntToStr(ACol) + ', ' + IntToStr(ARow));
end;

procedure TForm1.CheckBox3Click(Sender: TObject);
begin
  DataSource1.DataSet.Active := False;
	if CheckBox3.Checked then DBGridView1.DataAwareOptions := DBGridView1.DataAwareOptions + [doBufferRecords]
  	else DBGridView1.DataAwareOptions := DBGridView1.DataAwareOptions - [doBufferRecords];
  Button9.Enabled := CheckBox3.Checked; 
end;

procedure TForm1.DBGridView1Change(Sender: TObject; ACol, ARow: Integer);
begin
  ListBox1.Items.Add('OnChange ' + IntToStr(ACol) + ', ' + IntToStr(ARow));
end;

procedure TForm1.ChangeFieldName1Click(Sender: TObject);
begin
	{ note: Here we will change FieldName for second column,
  				by setting FieldName property. Each column have
          own FieldName property }
  DBGridView1.Columns[2].Header.Caption := 'LastName (Changed)';
  TDBCustomColumn(DBGridView1.Columns[2]).FieldName := 'LastName';
end;

procedure TForm1.Convert1Click(Sender: TObject);
begin
  DBGridView1.Columns.Delete(5);
  DBGridView1.Columns.Insert(TDBImageColumn, 5);
  with DBGridView1.Columns[5] as TDBImageColumn do
  begin
	  FieldName := 'ImageNo';
  	Position := 5;
  	Header.Caption := 'Image';
  	Alignment := taCenter;
  	Images := ImageList1;
  end;
end;

procedure TForm1.ClearRows1Click(Sender: TObject);
begin
	if MessageDlg('Are you sure that you want to delete all records?', mtWarning, [mbYes, mbNo], 0) = mrYes then DBGridView1.ClearRows;
end;

procedure TForm1.SetRecordFromCode1Click(Sender: TObject);
begin
  DBGridView1.Cells[1, 2] := 'text from code';
end;

procedure TForm1.About1Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar('http://www.BergSoftware.net'), '', '', SW_NORMAL);
end;

procedure TForm1.ConvertSalaryColumn1Click(Sender: TObject);
begin
  DBGridView1.Columns.Delete(6);
  DBGridView1.Columns.Insert(TDBProgressColumn, 6);
  with DBGridView1.Columns[6] as TDBProgressColumn do
  begin
	  FieldName := 'Salary';
  	Max := 50000;
  	Margin := 3;
	  Position := 6;
  	Header.Caption := 'Image';
  	Alignment := taCenter;
  end;
end;

procedure TForm1.LastNameColumnasCoboboxColumn1Click(Sender: TObject);
begin
  DBGridView1.Columns.Delete(1);
  DBGridView1.Columns.Insert(TDBComboBoxColumn, 1);
  with DBGridView1.Columns[1] as TDBComboBoxColumn do
  begin
    FieldName := 'LastName';
    Position := 1;
    Items.Add('Al');
    Items.Add('Andrew');
    Items.Add('Ben');
    Items.Add('Jim');
    Items.Add('Jack');
    Items.Add('Steve');
  end;
end;

procedure TForm1.DBGridView1ApplyCell(Sender: TObject; ACol, ARow: Integer;
  var Value: WideString);
begin
// Comment - This lines of code will show how to change cell display in last moment
// This code will flip checkboxes in InOffice column
{*	if ACol = 7 then
		if Value = 'True' then Value := 'False' else Value := 'True'; *}
end;

procedure TForm1.ScrollToRow01Click(Sender: TObject);
begin
  DBGridView1.ScrollToRow(0);
  DBGridView1.SelectedRow := 0;
end;

procedure TForm1.DBGridView1CellFormating(Sender: TObject; ACol,
  ARow: Integer; Value: WideString; var TextColor: TColor;
  var FontStyle: TFontStyles; CellState: TCellState);
begin
  if (Value = 'Bill') or (Value = 'Parker') or (Value = 'Ann') then
  begin
    TextColor := clBlue;
    FontStyle := [fsItalic];
  end;
  if (Value = 'Lambert') or (Value = 'Osborne') then
  begin
    TextColor := clRed;
    FontStyle := [fsStrikeOut];
  end;       
end;

procedure TForm1.CheckBox4Click(Sender: TObject);
begin
  DBGridView1.Refresh;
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

procedure TForm1.DBGridView1MeasuringRowHeight(Sender: TObject;
  Index: Integer; var RowHeight: Integer);
begin
  if Index = 4 then RowHeight := 45;
end;

procedure TForm1.RowHeightofSelectedRow1Click(Sender: TObject);
begin
  ShowMessage(IntToStr(DBGridView1.RowHeight[DBGridView1.SelectedRow]));
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  ShowMessage('Total Rows: ' + IntToStr(DBGridView1.RowCount));
end;

procedure TForm1.Button9Click(Sender: TObject);
begin
  if DBGridView1.Columns.Count < 7 then
  begin
    ShowMessage('Column Not Exist.');
    Exit;
  end;
  DBGridView1.Columns[6].Footer.FormulaKind := fkSum;
  DBGridView1.CalculateFooter;
end;

procedure TForm1.DBGridView1AfterEdit(Sender: TObject; ACol, ARow: Integer;
  Value: WideString);
begin
  ListBox1.Items.Add('OnAfterEdit ' + IntToStr(ACol) + ', ' + IntToStr(ARow) + ', ' + Value);
end;

procedure TForm1.DBGridView1EditAccept(Sender: TObject; ACol,
  ARow: Integer; Value: WideString; var Accept: Boolean);
begin
  ListBox1.Items.Add('OnEditAccept ' + IntToStr(ACol) + ', ' + IntToStr(ARow) + ', ' + Value);
  if Value = '' then
  begin
    ShowMessage('OnEditAccept event - No empty values are accepted.');
    Accept := False;
  end;
end;

procedure TForm1.DBGridView1BeforeEdit(Sender: TObject; ACol,
  ARow: Integer; var Accept: Boolean);
begin
  ListBox1.Items.Add('OnBeforeEdit ' + IntToStr(ACol) + ', ' + IntToStr(ARow));
end;

procedure TForm1.DBGridView1Edit(Sender: TObject; ACol, ARow: Integer;
  Value: WideString);
begin
  ListBox1.Items.Add('OnEdit ' + IntToStr(ACol) + ', ' + IntToStr(ARow));
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
  DataSource1.DataSet.Locate('LastName', 'Brown', [loCaseInsensitive]);
end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    DBGridView1.SaveToTextFile(SaveDialog1.FileName);
  end;
end;

end.
