unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ScrollView, PropertiesView, PropertyItems, PropertyItemClasses,
  ImgList, StdCtrls, CellEditors, XPMan;

type
  TForm1 = class(TForm)
    PropertiesView1: TPropertiesView;
    ImageList1: TImageList;
    ComboBoxEditor1: TComboBoxEditor;
    Label1: TLabel;
    CheckBox1: TCheckBox;
    Label2: TLabel;
    SpinEditor1: TSpinEditor;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    XPManifest1: TXPManifest;
    procedure PropertiesView1ToolbarClick(Sender: TObject;
      Item: TCustomPropertyItem; ButtonIndex: Integer);
    procedure FormCreate(Sender: TObject);
    procedure ComboBoxEditor1Change(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure SpinEditor1Change(Sender: TObject);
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

{$R *.dfm}

procedure TForm1.PropertiesView1ToolbarClick(Sender: TObject;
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
  PropertiesView1.DoubleBuffered := True;
  CheckBox1.Checked := PropertiesView1.EnableVisualStyles;
end;

procedure TForm1.ComboBoxEditor1Change(Sender: TObject);
begin
  if ComboBoxEditor1.ItemIndex = 0 then
  begin
    PropertiesView1.MarginColor := clBtnFace;
    PropertiesView1.Style := psDefault
  end
  else if ComboBoxEditor1.ItemIndex = 1 then
  begin
    PropertiesView1.MarginColor := clHighlight;
    PropertiesView1.Style := psOffice2003
  end else
  begin
    PropertiesView1.MarginColor := clGrayText;
    PropertiesView1.Style := psWhidbey;
  end;
end;

procedure TForm1.CheckBox1Click(Sender: TObject);
begin
  PropertiesView1.EnableVisualStyles := CheckBox1.Checked;
end;

procedure TForm1.SpinEditor1Change(Sender: TObject);
begin
  PropertiesView1.RowHeight := SpinEditor1.AsInteger;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  with PropertiesView1.Categories[2].Items[3] as TComboBoxItem do
  begin
    ItemIndex := 3;
  end;                              
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  if Assigned(PropertiesView1.SelectedItem) then
    PropertiesView1.SelectedItem.AsInteger := 10;
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  AItem: TCustomPropertyItem;
begin
  AItem := PropertiesView1.FindNextItem(PropertiesView1.SelectedItem);
  if Assigned(AItem) then PropertiesView1.SelectedItem := AItem else ShowMessage('No Item to Select');
end;

end.
