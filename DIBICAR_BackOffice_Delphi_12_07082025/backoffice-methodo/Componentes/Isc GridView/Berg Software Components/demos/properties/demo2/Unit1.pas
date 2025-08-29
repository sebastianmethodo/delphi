unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, PropertyItems, PropertyItemClasses, StdCtrls, ScrollView, PropertiesView,
  ExtCtrls, SharedCommon, ImgList, CellEditors, ComCtrls;

type
  TForm1 = class(TForm)
    PropertiesView1: TPropertiesView;
    PropertiesView2: TPropertiesView;
    Label1: TLabel;
    Label2: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    ImageList1: TImageList;
    procedure PropertiesView1SelectItem(Sender: TObject;
      Item: TCustomPropertyItem);
    procedure FormCreate(Sender: TObject);
    procedure PropertiesView1ToolbarClick(Sender: TObject;
      Item: TCustomPropertyItem; ButtonIndex: Integer);
    procedure PropertiesView1Execute(Sender: TObject;
      Item: TCustomPropertyItem);
    procedure PropertiesView1Edit(Sender: TObject;
      Item: TCustomPropertyItem; Value: WideString; var Accept: Boolean);
    procedure PropertiesView2Change(Sender: TObject;
      Item: TCustomPropertyItem; Value: WideString);
    procedure PropertiesView2Edit(Sender: TObject;
      Item: TCustomPropertyItem; Value: WideString; var Accept: Boolean);
    procedure PropertiesView1Change(Sender: TObject;
      Item: TCustomPropertyItem; Value: WideString);
    procedure PropertiesView1SuffixEdit(Sender: TObject;
      Item: TCustomPropertyItem; Value: WideString);
  private
    { Private declarations }
  public
    procedure UpdateProperties;
  end;

var
  Form1: TForm1;
  PropertiesUpdating: Boolean = False; { Used to avoid recursive update }

implementation

uses Unit2;

{$R *.dfm}

procedure TForm1.PropertiesView1SelectItem(Sender: TObject;
  Item: TCustomPropertyItem);
begin
  UpdateProperties; { update right properties view }
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  { added in run-time }
  PropertiesView2.Categories.Add(TTextualItem, 'Selected Item');
  PropertiesView2.Categories[0].Items.Add(TTextualItem, 'AsString');
  PropertiesView2.Categories[0].Items.Add(TCheckBoxItem, 'ShowText');
  PropertiesView2.Categories[0].Items.Add(TCheckBoxItem, 'Enabled');
  PropertiesView2.Categories[0].Items.Add(TCheckBoxItem, 'Visible');
  with PropertiesView2.Categories[0].Items.Add(TCheckBoxItem, 'PreviewBox') do
  begin

  end;
  with PropertiesView2.Categories[0].Items.Add(TTextualItem, 'FullText') do
  begin
    Font.Color := clBlue;
  end;
  PropertiesView2.Categories[0].Items.Add(TTextualItem, 'Font');
  with PropertiesView2.Categories[0].Items[6].Items.Add(TColorItem, 'Color') as TColorItem do
  begin
    ColorKind := ckDelphi;
  end;
  with PropertiesView2.Categories[0].Items[6].Items.Add(TFontNameItem, 'FontName') as TTextualItem do
  begin
    ShowPreview := True;
  end;
  with PropertiesView2.Categories[0].Items[6].Items.Add(TSpinItem, 'Size') as TSpinItem do
  begin
    Max := 72;
    ShowPreview := True;
  end;
  PropertiesView2.Categories[0].Items[6].Items.Add(TFontStyleItem, 'Style');
  PropertiesView2.Categories.Add(TTextualItem, 'Component');
  with PropertiesView2.Categories[1].Items.Add(TCheckBoxItem, 'Use Themes') do
  begin
    AsBoolean := True;
  end;
  with PropertiesView2.Categories[1].Items.Add(TSpinItem, 'Row Height') do
  begin
    AsInteger := PropertiesView1.RowHeight;
  end;
  PropertiesView1.SelectedItem := PropertiesView1.Categories[0];
end;

procedure TForm1.UpdateProperties;
var
  AItem: TCustomPropertyItem;
begin
  AItem := PropertiesView1.SelectedItem;
  PropertiesUpdating := True;
  PropertiesView2.Categories[0].Items[0].AsString := AItem.Value;
  PropertiesView2.Categories[0].Items[2].AsBoolean := AItem.Enabled;
  PropertiesView2.Categories[0].Items[3].AsBoolean := AItem.Visible;
  PropertiesView2.Categories[0].Items[4].AsBoolean := AItem.ShowPreview;

  if AItem is TToolbarItem then
  begin
    with AItem as TToolbarItem do
    begin
      PropertiesView2.Categories[0].Items[1].Enabled := True;
      PropertiesView2.Categories[0].Items[1].AsBoolean := ShowText;
    end;
  end else PropertiesView2.Categories[0].Items[1].Enabled := False;
  PropertiesView2.Categories[0].Items[5].AsString := AItem.FullText;
  PropertiesView2.Categories[0].Items[6].Items[0].AsString := ColorToString(AItem.Font.Color);
  PropertiesView2.Categories[0].Items[6].Items[1].AsString := AItem.Font.Name;
  PropertiesView2.Categories[0].Items[6].Items[2].AsInteger := AItem.Font.Size;
  with PropertiesView2.Categories[0].Items[6].Items[3] as TFontStyleItem do
  begin
    Buttons[0].Checked := fsBold in AItem.Font.Style;
    Buttons[1].Checked := fsItalic in AItem.Font.Style;
    Buttons[2].Checked := fsUnderline in AItem.Font.Style;
  end;

  PropertiesUpdating := False;
end;

procedure TForm1.PropertiesView1ToolbarClick(Sender: TObject;
  Item: TCustomPropertyItem; ButtonIndex: Integer);
begin
  UpdateProperties;
  if Item.ClassType = TVertAlignmentItem then ShowMessage(TToolbarItem(Item).Buttons[ButtonIndex].Text);
end;

procedure TForm1.PropertiesView1Execute(Sender: TObject;
  Item: TCustomPropertyItem);
begin
  if Item.Caption = 'TExecuteItem' then
    if Form2.ShowModal = mrOk then Item.Value := Form2.Edit1.Text;
end;

procedure TForm1.PropertiesView1Edit(Sender: TObject;
  Item: TCustomPropertyItem; Value: WideString; var Accept: Boolean);
begin
  UpdateProperties;
end;

procedure TForm1.PropertiesView2Change(Sender: TObject;
  Item: TCustomPropertyItem; Value: WideString);
begin
  if PropertiesUpdating then Exit;
  if Item.Caption = 'ShowText' then
    with Item as TToolbarItem do
      TToolbarItem(PropertiesView1.SelectedItem).ShowText := AsBoolean;

  if Item.Caption = 'Enabled' then
    with Item as TToolbarItem do
      PropertiesView1.SelectedItem.Enabled := AsBoolean;

  if Item.Caption = 'Visible' then
    with Item as TToolbarItem do
      PropertiesView1.SelectedItem.Visible := AsBoolean;

  if Item.Caption = 'PreviewBox' then
    with Item as TCheckBoxItem do TTextualItem(PropertiesView1.SelectedItem).ShowPreview := AsBoolean;

  if Item.Caption = 'Style' then
    with Item as TFontStyleItem do PropertiesView1.SelectedItem.Font.Style := StringToFontStyles(AsString);

  if Item.Caption = 'FontName' then PropertiesView1.SelectedItem.Font.Name := Value;
  if Item.Caption = 'Color' then PropertiesView1.SelectedItem.Font.Color := StringToColor(Value);
  if Item.Caption = 'Size' then PropertiesView1.SelectedItem.Font.Size := StrToInt(Value);
  if Item.Caption = 'Row Height' then PropertiesView1.RowHeight := Item.AsInteger;
  if Item.Caption = 'Use Themes' then PropertiesView1.EnableVisualStyles := Item.AsBoolean;
end;

procedure TForm1.PropertiesView2Edit(Sender: TObject;
  Item: TCustomPropertyItem; Value: WideString; var Accept: Boolean);
begin
  if Item.Caption = 'AsString' then PropertiesView1.SelectedItem.AsString := Value;
end;

procedure TForm1.PropertiesView1Change(Sender: TObject;
  Item: TCustomPropertyItem; Value: WideString);
begin
  UpdateProperties; { update right properties view }
end;

procedure TForm1.PropertiesView1SuffixEdit(Sender: TObject;
  Item: TCustomPropertyItem; Value: WideString);
begin
  UpdateProperties; { update right properties view }
end;

end.
