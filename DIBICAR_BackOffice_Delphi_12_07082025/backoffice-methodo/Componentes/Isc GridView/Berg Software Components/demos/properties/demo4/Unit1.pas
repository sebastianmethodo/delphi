unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ScrollView, PropertiesView, DBPropertiesView, DB, DBTables,
  Grids, DBGrids, PropertyItems, PropertyItemClasses, ImgList, XPMan,
  ExtCtrls, DBCtrls;

type
  TForm1 = class(TForm)
    DBPropertiesView1: TDBPropertiesView;
    DataSource1: TDataSource;
    ImageList1: TImageList;
    DBNavigator1: TDBNavigator;
    XPManifest1: TXPManifest;
    Table1: TTable;
    procedure DBPropertiesView1ToolbarClick(Sender: TObject;
      Item: TCustomPropertyItem; ButtonIndex: Integer);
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

procedure TForm1.DBPropertiesView1ToolbarClick(Sender: TObject;
  Item: TCustomPropertyItem; ButtonIndex: Integer);
begin
  if Item.Items.Count > 0 then
  begin
    with Item as TToolbarItem do
    begin
      ExpandLock := Buttons[ButtonIndex].Checked;
      if Buttons.Count = 3 then
        if ButtonIndex = 0 then Item.Visible := False;
    end;
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Table1.DatabaseName := ExtractFilePath(ParamStr(0)) + '..\..\data';
  Table1.TableName := 'employee';
  Table1.Active := True;
  DBPropertiesView1.Categories[0].ItemByName['tablename'].AsString := Table1.TableName;
  DBPropertiesView1.Categories[0].ItemByName['tableactive'].AsBoolean := Table1.Active;
  DBPropertiesView1.Categories[0].ItemByName['reccount'].AsInteger := Table1.RecordCount;
end;

end.
