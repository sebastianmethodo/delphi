{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}
unit DBGridView_prop;

interface

uses
	DesignIntf, DesignEditors, Classes, GridView_prop, DBGridView, DBColumnEditor, Columns, DBColumns;

type
  TDBColumnsProperty = class(TColumnsProperty)
  protected
  	function GetColumnFormClass: TColumnFormClass; override;
  public
    function GetValue: string; override;
  end;

  TFieldNameProperty = class(TPropertyEditor)
  public
    function GetAttributes: TPropertyAttributes; override;
		function GetValue: string; override;
    procedure GetValues(Proc: TGetStrProc); override;
    procedure SetValue(const Value: string); override;
  end;

  TLookupListProperty = class(TPropertyEditor)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

  TLookupKeyFieldProperty = class(TLookupListProperty)
  public
		function GetValue: string; override;
    procedure SetValue(const Value: string); override;
  end;

  TLookupListFieldProperty = class(TLookupListProperty)
  public
		function GetValue: string; override;
    procedure SetValue(const Value: string); override;
  end;

implementation

{ TDBColumnsProperty }

function TDBColumnsProperty.GetColumnFormClass: TColumnFormClass;
begin
  Result := TDBColumnForm;
end;

{ TFieldsListProperty }

function TFieldNameProperty.GetAttributes: TPropertyAttributes;
begin
	Result := [paValueList];
end;

function TFieldNameProperty.GetValue: string;
begin
	Result := (GetComponent(0) as TDBCustomColumn).FieldName;
end;

procedure TFieldNameProperty.GetValues(Proc: TGetStrProc);
var
  i: Integer;
  Column: TCustomColumn;
  Grid: TDBGridView;
begin
  Column := GetComponent(0) as TCustomColumn;
  Grid := TDBGridView(Column.GridComponent);
	if Assigned(Grid.DataSource) and Assigned(Grid.DataSource.DataSet) then
	  for i := 0 to Grid.DataSource.DataSet.FieldCount - 1 do
	    Proc(Grid.DataSource.DataSet.Fields[i].FieldName);
end;

procedure TFieldNameProperty.SetValue(const Value: string);
begin
  inherited;
	(GetComponent(0) as TDBCustomColumn).FieldName := Value;
end;

function TDBColumnsProperty.GetValue: string;
begin
  Result := '(TDBColumns)';
end;

{ TLookupListProperty }

function TLookupListProperty.GetAttributes: TPropertyAttributes;
begin
	Result := [paValueList];
end;

procedure TLookupListProperty.GetValues(Proc: TGetStrProc);
var
  i: Integer;
  Column: TLookupColumn;
begin
  Column := GetComponent(0) as TLookupColumn;
	if Assigned(Column.ListDataSource) and Assigned(Column.ListDataSource.DataSet) then
	  for i := 0 to Column.ListDataSource.DataSet.FieldCount - 1 do
	    Proc(Column.ListDataSource.DataSet.Fields[i].FieldName);
end;

{ TLookupKeyFieldListProperty }

function TLookupKeyFieldProperty.GetValue: string;
begin
	Result := (GetComponent(0) as TLookupColumn).KeyFieldName;
end;

procedure TLookupKeyFieldProperty.SetValue(const Value: string);
begin
  inherited;
	(GetComponent(0) as TLookupColumn).KeyFieldName := Value;
end;

{ TLookupListFieldProperty }

function TLookupListFieldProperty.GetValue: string;
begin
	Result := (GetComponent(0) as TLookupColumn).ListFieldName;
end;

procedure TLookupListFieldProperty.SetValue(const Value: string);
begin
  inherited;
	(GetComponent(0) as TLookupColumn).ListFieldName := Value;
end;

end.
