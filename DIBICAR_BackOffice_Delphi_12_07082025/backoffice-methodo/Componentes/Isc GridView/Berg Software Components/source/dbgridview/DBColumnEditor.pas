{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}
unit DBColumnEditor;

interface

uses
	ColumnEditor, Columns, ColumnClasses, DBColumns;

type
	TDBColumnForm = class(TColumnForm)
  protected
    function GetColumnImageIndex(ColumnClass: TColumnClass): Integer; override;
    procedure ButtonClick(ColumnCaption: string); override;
    procedure CreateButtons; override;
  end;

implementation

{ TDBColumnForm }

function TDBColumnForm.GetColumnImageIndex(
  ColumnClass: TColumnClass): Integer;
begin
  Result := -1;
  if ColumnClass = TDBTextualColumn then Result := 11;
  if ColumnClass = TDBNumericColumn then Result := 10;
  if ColumnClass = TDBImageColumn then Result := 9;
  if ColumnClass = TDBCheckBoxColumn then Result := 8;
  if ColumnClass = TDBProgressColumn then Result := 7;
  if ColumnClass = TDBDateColumn then Result := 6;
  if ColumnClass = TDBComboBoxColumn then Result := 5;
  if ColumnClass = TDBIncrementColumn then Result := 4;
  if ColumnClass = TDBRateColumn then Result := 3;
  if ColumnClass = TDBHtmlColumn then Result := 2;
  if ColumnClass = TDBGraphicColumn then Result := 1;
  if ColumnClass = TLookupColumn then Result := 0;
end;

procedure TDBColumnForm.ButtonClick(ColumnCaption: string);
begin
  if ColumnCaption = 'Textual Column' then AddColumn(TDBTextualColumn);
  if ColumnCaption = 'Numeric Column' then AddColumn(TDBNumericColumn);
  if ColumnCaption = 'Image Column' then AddColumn(TDBImageColumn);
  if ColumnCaption = 'CheckBox Column' then AddColumn(TDBCheckBoxColumn);
  if ColumnCaption = 'Progress Column' then AddColumn(TDBProgressColumn);
  if ColumnCaption = 'Date Column' then AddColumn(TDBDateColumn);
  if ColumnCaption = 'ComboBox Column' then AddColumn(TDBComboBoxColumn);
  if ColumnCaption = 'Increment Column' then AddColumn(TDBIncrementColumn);
  if ColumnCaption = 'Rate Column' then AddColumn(TDBRateColumn);
  if ColumnCaption = 'Html Column' then AddColumn(TDBHtmlColumn);
  if ColumnCaption = 'Graphic Column' then AddColumn(TDBGraphicColumn);
  if ColumnCaption = 'Lookup Column' then AddColumn(TLookupColumn);
end;

procedure TDBColumnForm.CreateButtons;
begin
  AddButton('Lookup Column', 'TLOOKUPCOLUMN');
  inherited;
end;

end.
