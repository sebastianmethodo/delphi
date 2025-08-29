{
  DBPropertiesView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit DBPropertiesView;

interface

uses
  Classes, PropertiesView, PropertyItems, DBPropertyItems, DB, Dialogs;

type
  TDBPropertiesView = class;
  TPropertiesState = set of (psUpdating);

  TItemDataLink = class(TDataLink)
  private
    FProperties: TDBPropertiesView;
  protected
  	procedure ActiveChanged; override;
    procedure DataSetChanged; override;
		procedure DataSetScrolled(Distance: Integer); override;
    procedure UpdateItems;
  public
    constructor Create(AProperties: TDBPropertiesView);
  end;

  TDBPropertiesView = class(TPropertiesView)
  private
    FDataLink: TItemDataLink;
    FDataSource: TDataSource;
    FPropertiesState: TPropertiesState;
    procedure SetDataSource(const Value: TDataSource);
  protected
    procedure CreateWnd; override;
    procedure RegisterItemsIntoDesigner; override;
    procedure ValueChanged(Item: TCustomPropertyItem; const Value: WideString); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property PropertiesState: TPropertiesState read FPropertiesState;
  published
  	property DataSource: TDataSource read FDataSource write SetDataSource;
  end;

implementation

var
  Registered: Boolean = False;

{ TItemDataLink }

constructor TItemDataLink.Create(AProperties: TDBPropertiesView);
begin
  FProperties := AProperties;
end;

procedure TItemDataLink.ActiveChanged;
begin
  inherited;
  if Assigned(DataSet) then
	  if DataSet.Active then
		begin
	    UpdateItems;
		end;
end;

procedure TItemDataLink.DataSetChanged;
begin
  inherited;
  UpdateItems;
end;

procedure TItemDataLink.DataSetScrolled(Distance: Integer);
begin
  inherited;
  UpdateItems;
end;

procedure TItemDataLink.UpdateItems;
  procedure UpdateFields(AItems: TPropertyItems);
  var
    i: Integer;
  begin
    for i := 0 to AItems.Count - 1 do
      with AItems.Item[i] do
      begin
        if DataSet.FieldDefs.IndexOf(FieldName) > -1 then
        begin
         	case DataSet.FieldByName(FieldName).DataType of
            ftString, ftMemo, ftWideString: AsString := DataSet.FieldByName(FieldName).AsString;
            ftInteger, ftWord, ftSmallint, ftAutoInc, ftLargeint: AsInteger := DataSet.FieldByName(FieldName).AsInteger;
            ftFloat, ftCurrency: AsFloat := DataSet.FieldByName(FieldName).AsFloat;
            ftBoolean: AsBoolean := DataSet.FieldByName(FieldName).AsBoolean;
            else AsString := DataSet.FieldByName(FieldName).AsString;
          end;
        end;
        if AItems[i].Items.Count > 0 then UpdateFields(AItems[i].Items);
      end;
  end;
begin
  with FProperties do Include(FPropertiesState, psUpdating);
  UpdateFields(FProperties.Categories);
  with FProperties do Exclude(FPropertiesState, psUpdating);
end;

{ TDBPropertiesView }

constructor TDBPropertiesView.Create(AOwner: TComponent);
begin
  inherited;
  FDataLink := TItemDataLink.Create(Self);
end;

destructor TDBPropertiesView.Destroy;
begin
  FDataLink.Free;
  inherited;
end;

procedure TDBPropertiesView.CreateWnd;
begin
  inherited;
  if Assigned(DataSource) then FDataLink.DataSource := DataSource;
end;

procedure TDBPropertiesView.SetDataSource(const Value: TDataSource);
begin
  FDataSource := Value;
  FDataLink.DataSource := Value;
	if Assigned(Value) and Assigned(Value.DataSet) then FDataLink.ActiveChanged;
end;

procedure TDBPropertiesView.RegisterItemsIntoDesigner;
begin
  inherited;
  RegisterClasses([TDBDateItem, TDBTextualItem, TDBTrackBarItem, TDBSpinItem, TDBComboBoxItem, TDBCheckBoxItem,
    TDBColorItem, TDBFontNameItem, TDBFontStyleItem, TDBImageItem, TDBExecuteItem,
    TDBAlignmentItem, TDBVertAlignmentItem, TDBToolbarItem, TDBRadioItem]);
end;

procedure TDBPropertiesView.ValueChanged(Item: TCustomPropertyItem;
  const Value: WideString);
var
  AField: TField;
begin
  inherited;
  if psUpdating in FPropertiesState then Exit;
  if Item.FieldName = '' then Exit;
  AField := FDataLink.DataSet.FindField(Item.FieldName);
  if Assigned(AField) then
  begin
    with FDataLink do
    begin
 	    DataSet.Edit;
   	  DataSet.FieldByName(Item.FieldName).AsString := Value;
     	DataSet.Post;
    end;
  end;
end;

end.
