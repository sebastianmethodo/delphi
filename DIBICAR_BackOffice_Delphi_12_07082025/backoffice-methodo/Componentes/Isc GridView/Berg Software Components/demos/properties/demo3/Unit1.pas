unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ScrollView, PropertiesView, ComCtrls, StdCtrls, PropertyItems,
  ImgList, ExtCtrls, Grids, ValEdit, XPMan, CellEditors, ToolWin, Menus;

type
  TForm1 = class(TForm)
    ImageList1: TImageList;
    Panel2: TPanel;
    btnAdd: TButton;
    XPManifest1: TXPManifest;
    Panel3: TPanel;
    PropertiesView1: TPropertiesView;
    Panel1: TPanel;
    Label2: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    Edit2: TEdit;
    Edit4: TEdit;
    Button1: TButton;
    Edit6: TEdit;
    Button6: TButton;
    Edit7: TEdit;
    StatusBar1: TStatusBar;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ImageList2: TImageList;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    btnBold: TToolButton;
    Label1: TLabel;
    SpinEditor1: TSpinEditor;
    Label5: TLabel;
    TextualEditor1: TTextualEditor;
    btnItalic: TToolButton;
    btnUnderline: TToolButton;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Exit1: TMenuItem;
    View1: TMenuItem;
    Style1: TMenuItem;
    DefaultLook1: TMenuItem;
    DelphiLook1: TMenuItem;
    BlackLook1: TMenuItem;
    ColorPickerEditor1: TColorPickerEditor;
    ToolButton4: TToolButton;
    ShowGridLines1: TMenuItem;
    ShowItemsImage1: TMenuItem;
    Label7: TLabel;
    SpinEditor2: TSpinEditor;
    ListBox1: TListBox;
    PopupMenu1: TPopupMenu;
    Delete1: TMenuItem;
    procedure PropertiesView1SelectItem(Sender: TObject;
      AItem: TCustomPropertyItem);
    procedure Button1Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure PropertiesView1Change(Sender: TObject;
      Item: TCustomPropertyItem; Value: WideString);
    procedure PropertiesView1Execute(Sender: TObject;
      Item: TCustomPropertyItem);
    procedure btnAddClick(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure btnBoldClick(Sender: TObject);
    procedure SpinEditor1Change(Sender: TObject);
    procedure btnItalicClick(Sender: TObject);
    procedure btnUnderlineClick(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure DefaultLook1Click(Sender: TObject);
    procedure DelphiLook1Click(Sender: TObject);
    procedure BlackLook1Click(Sender: TObject);
    procedure ColorPickerEditor1Change(Sender: TObject);
    procedure ShowGridLines1Click(Sender: TObject);
    procedure ShowItemsImage1Click(Sender: TObject);
    procedure SpinEditor2Change(Sender: TObject);
    procedure PropertiesView1Edit(Sender: TObject;
      Item: TCustomPropertyItem; Value: WideString; var Accept: Boolean);
    procedure Delete1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
	PropertyItemClasses, Unit2;

{$R *.dfm}

procedure TForm1.PropertiesView1SelectItem(Sender: TObject;
  AItem: TCustomPropertyItem);
begin
  Edit2.Text := AItem.FullText;
  TextualEditor1.Text := IntToStr(AItem.AbsoluteIndex);
  Edit6.Text := IntToStr(AItem.Index);
  Edit7.Text := AItem.Value;
  btnBold.Down := fsBold in AItem.Font.Style;
  btnItalic.Down := fsItalic in AItem.Font.Style;
  btnUnderline.Down := fsUnderline in AItem.Font.Style;
  ColorPickerEditor1.SelectedColor := AItem.Color;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  PropertiesView1.SelectedItem := PropertiesView1.FindItem(StrToInt(Edit4.Text));
//  PropertiesView1.SelectedItem := PropertiesView1.Items[2].Items[1];
end;

procedure TForm1.Button6Click(Sender: TObject);
var
	i: Integer;
  Item: TCustomPropertyItem;
begin
  Form2.Show;
  Form2.Memo1.Clear;
	for i := 0 to PropertiesView1.ItemCount - 1 do
	begin
  	Item := PropertiesView1.FindItem(i);
		Form2.Memo1.Lines.Add(Item.Caption + ' = ' + Item.FullText);
	end;
end;

procedure TForm1.PropertiesView1Change(Sender: TObject;
  Item: TCustomPropertyItem; Value: WideString);
begin
  Edit2.Text := Item.FullText;
  ListBox1.Items.Add('OnChange: ' + Value);
end;

procedure TForm1.PropertiesView1Execute(Sender: TObject;
  Item: TCustomPropertyItem);
begin
	if not (Item is TImageItem) then
	begin
	  ShowMessage('OnExecute Event. Here can be displayed modal dialog for setting Value.');
    Item.Value := 'New Value';
	end;
end;

procedure TForm1.btnAddClick(Sender: TObject);
begin
  with PropertiesView1 do
  begin
    Categories.Add(TTextualItem, 'Font', '');
    with Categories[0].Items.Add(TFontNameItem, 'Font Name', 'Tahoma') as TFontNameItem do
    begin
      ShowPreview := True;
    end;
    Categories[0].Items.Add(TFontStyleItem, 'Font Style', '');
    Categories[0].Items.Add(TAlignmentItem, 'Alignment', '');
    Categories[0].Items.Add(TCheckBoxItem, 'StrikeThrough', '');

    Categories.Add(TTextualItem, 'Samples');
    Categories[1].Items.Add(TTextualItem, 'Size');
    Categories[1].Items[0].Items.Add(TSpinItem, 'Border Size', '15');
    with Categories[1].Items[0].Items.Add(TSpinItem, 'Line Width', '2') as TSpinItem do
    begin
      ShowSuffix := True;
      SuffixValue := 'pt';
      Suffixes.Add('%');
      Suffixes.Add('pt');
      Suffixes.Add('px');
      Suffixes.Add('mm');
    end;

    with Categories[1].Items[0].Items.Add(TImageItem, 'Image') as TImageItem do
    begin
      ImageIndex := 1;
      ShowPreview := True;
    end;
    Categories[1].Items[0].Items[2].ImageIndex := 2;
    Categories[1].Items[0].Items.Add(TTextualItem, 'Image Size');

    with Categories[1].Items[0].Items[3].Items.Add(TSpinItem, 'Width (Disabled)', '120') do
    begin
      Enabled := False;
    end;
    Categories[1].Items[0].Items[3].Items.Add(TSpinItem, 'Height', '90');

    Categories.Add(TTextualItem, 'Color Properties');
    with Categories[2].Items.Add(TColorItem, 'Delphi Color', 'clGreen') as TColorItem do
    begin
      ImageIndex := 3;
      ShowPreview := True;
    end;
    with Categories[2].Items.Add(TColorItem, 'Web Color', '#ff00ff') as TColorItem do
    begin
      ImageIndex := 4;
      ShowPreview := True;
      ColorKind := ckWeb;
    end;

    Categories.Add(TTextualItem, 'Misc', '');
    with Categories[3].Items.Add(TTextualItem, '(name)', '') do
    begin
      Font.Style := [fsBold];
    end;
    Categories[3].Items.Add(TSpinItem, 'Height', '100');
    Categories[3].Items.Add(TSpinItem, 'Width', '200');
    with Categories[3].Items.Add(TComboBoxItem, 'List', '') as TComboBoxItem do
    begin
      EmptyValue := 'Click and type here';
	    Lines.Add('First item');
	    Lines.Add('Second item');
	    Lines.Add('Third item');
	    Lines.Add('Test item');
	    Lines.Add('Next item');
    end;
    Categories[3].Items.Add(TCheckBoxItem, 'Visible', '');
    Categories[3].Items.Add(TExecuteItem, 'Dialog', '');
    Categories.Add(TTextualItem, 'Common');
    Categories[4].Items.Add(TTextualItem, 'Reference', '');
    Categories[4].Items[0].Font.Color := clRed;
  end;

  btnAdd.Enabled := False;
  StatusBar1.Panels[0].Text := IntToStr(PropertiesView1.ItemCount) + ' Items Added';
end;

procedure TForm1.ToolButton1Click(Sender: TObject);
begin
  if Assigned(PropertiesView1.SelectedItem) then PropertiesView1.SelectedItem.Delete;
end;

procedure TForm1.ToolButton2Click(Sender: TObject);
begin
  PropertiesView1.Categories.Clear;
  btnAdd.Enabled := True;
end;

procedure TForm1.btnBoldClick(Sender: TObject);
begin
  if Assigned(PropertiesView1.SelectedItem) then
    if TToolButton(Sender).Down
      then PropertiesView1.SelectedItem.Font.Style := PropertiesView1.SelectedItem.Font.Style + [fsBold]
        else PropertiesView1.SelectedItem.Font.Style := PropertiesView1.SelectedItem.Font.Style - [fsBold];
end;

procedure TForm1.SpinEditor1Change(Sender: TObject);
begin
  PropertiesView1.RowHeight := SpinEditor1.AsInteger;
end;

procedure TForm1.btnItalicClick(Sender: TObject);
begin
  if Assigned(PropertiesView1.SelectedItem) then
    if TToolButton(Sender).Down
      then PropertiesView1.SelectedItem.Font.Style := PropertiesView1.SelectedItem.Font.Style + [fsItalic]
        else PropertiesView1.SelectedItem.Font.Style := PropertiesView1.SelectedItem.Font.Style - [fsItalic];

end;

procedure TForm1.btnUnderlineClick(Sender: TObject);
begin
  if Assigned(PropertiesView1.SelectedItem) then
    if TToolButton(Sender).Down
      then PropertiesView1.SelectedItem.Font.Style := PropertiesView1.SelectedItem.Font.Style + [fsUnderline]
        else PropertiesView1.SelectedItem.Font.Style := PropertiesView1.SelectedItem.Font.Style - [fsUnderline];

end;

procedure TForm1.Exit1Click(Sender: TObject);
begin
  Close;
end;

procedure TForm1.DefaultLook1Click(Sender: TObject);
var
	i: integer;
begin
  PropertiesView1.Color := clWindow;
  PropertiesView1.MarginColor := clBtnFace;
  PropertiesView1.GridColor := clBtnFace;
  PropertiesView1.CategoriesColor := clBtnFace;
  PropertiesView1.SelectionColor := clHighlight;
  PropertiesView1.EnableVisualStyles := True;
	for i := 0 to PropertiesView1.ItemCount - 1 do
  begin
  	with PropertiesView1.FindItem(i) do
    begin
      Color := PropertiesView1.Color;
      Font.Color := clWindowText;
      ValueFont.Color := clWindowText;
    end;
  end;
end;

procedure TForm1.DelphiLook1Click(Sender: TObject);
var
  i: Integer;
begin
  PropertiesView1.GridColor := clGrayText;
  PropertiesView1.Color := clBtnFace;
  PropertiesView1.MarginColor := clBtnFace;
  PropertiesView1.CategoriesColor := clBtnFace;
  PropertiesView1.SelectionColor := clHighlight;
  PropertiesView1.EnableVisualStyles := False;
	for i := 0 to PropertiesView1.ItemCount - 1 do
  begin
  	with PropertiesView1.FindItem(i) do
    begin
      Color := PropertiesView1.Color;
      if Level = 0 then Font.Color := clPurple else Font.Color := clWindowText;
      ValueFont.Color := clWindowText;
    end;
  end;
  PropertiesView1.Style := psDefault;
end;

procedure TForm1.BlackLook1Click(Sender: TObject);
var
	i: integer;
begin
  PropertiesView1.Color := $00383838;
  PropertiesView1.MarginColor := clBlack;
  PropertiesView1.GridColor := clBlack;
  PropertiesView1.CategoriesColor := $00282828;
  PropertiesView1.SelectionColor := $00A0A0A0;
  PropertiesView1.EnableVisualStyles := False;
	for i := 0 to PropertiesView1.ItemCount - 1 do
  begin
  	with PropertiesView1.FindItem(i) do
    begin
      Color := PropertiesView1.Color;
      Font.Color := clWhite;
      ValueFont.Color := clWhite;
    end;
  end;
end;

procedure TForm1.ColorPickerEditor1Change(Sender: TObject);
begin
  if Assigned(PropertiesView1.SelectedItem) then
  begin
    PropertiesView1.SelectedItem.Color := ColorPickerEditor1.SelectedColor;
  end;
end;

procedure TForm1.ShowGridLines1Click(Sender: TObject);
begin
  if TMenuItem(Sender).Checked
    then PropertiesView1.Options := PropertiesView1.Options + [poGrid]
      else PropertiesView1.Options := PropertiesView1.Options - [poGrid];
end;

procedure TForm1.ShowItemsImage1Click(Sender: TObject);
begin
	if TMenuItem(Sender).Checked then
    PropertiesView1.Options := PropertiesView1.Options + [poImages] else
	    PropertiesView1.Options := PropertiesView1.Options - [poImages];
end;

procedure TForm1.SpinEditor2Change(Sender: TObject);
begin
  PropertiesView1.SuffixWidth := SpinEditor2.AsInteger;

end;

procedure TForm1.PropertiesView1Edit(Sender: TObject;
  Item: TCustomPropertyItem; Value: WideString; var Accept: Boolean);
begin
  ListBox1.Items.Add('OnEdit: ' + Value);
end;

procedure TForm1.Delete1Click(Sender: TObject);
begin
  if Assigned(PropertiesView1.SelectedItem) then
  begin
    PropertiesView1.SelectedItem.Delete;
  end;
end;

end.
