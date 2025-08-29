{
  Common
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}
unit PropertiesView_prop;

interface

uses
  Classes, DesignIntf, DesignEditors, PropertiesView, PropertyItems, PropertyItemClasses,
  ItemsEditor, Forms;

const
	stVersion = '2.5';

type
  TPropertiesViewComponentEditor = class(TDefaultEditor) { Pop-up menu }
  public
    function GetVerb (Index: Integer): string; override;
    function GetVerbCount: Integer; override;
    procedure Edit; override;
    procedure EditProperty(const Prop: IProperty; var Continue: Boolean); override;
    procedure ExecuteVerb (Index: Integer); override;
  end;

  TItemFormClass = class of TItemForm;

  TItemsProperty = class(TPropertyEditor)
  private
    function ShowForm(Owner: TPersistent): Boolean;
  protected
    function GetItemFormClass: TItemFormClass; virtual;
  public
    function GetAttributes: TPropertyAttributes; override;
    function GetValue: string; override;
    procedure Edit; override;
  end;

  TItemCaptionProperty = class(TPropertyEditor)
  private
  	procedure FindEditorWindow;
  public
    function GetValue: string; override;
		procedure SetValue(const Value: string); override;
  end;


implementation

uses
  Controls, Dialogs;

{ TPropertiesViewComponentEditor }

procedure TPropertiesViewComponentEditor.Edit;
begin
  inherited;

end;

procedure TPropertiesViewComponentEditor.EditProperty(const Prop: IProperty; var Continue: Boolean);
begin
  inherited;
  if (Prop.GetName = 'Categories') then
  begin
    Continue := False;
    Prop.Edit; { call TItemsProperty.Edit }
  end;
end;

procedure TPropertiesViewComponentEditor.ExecuteVerb(Index: Integer);
begin
  inherited;
  case Index of
    0: Edit;
    1: ShowMessage('Copyright (C) 1996-2005 Berg' + #13#10 +
                   'Version ' + stVersion + #13#10 +
                   'http://www.BergSoftware.net/');
    2:  with GetComponent as TPropertiesView do
          if Associate <> nil then
          begin
            LoadProperties(Categories.Add(TTextualItem, Associate.Name, Associate.ClassName));
          end;
  end;
end;

function TPropertiesViewComponentEditor.GetVerb(Index: Integer): string;
begin
  case Index of
    0: Result := 'Items Editor...';
    1: Result := 'Version...';
    2: Result := 'Load Properties';
  end;
end;

function TPropertiesViewComponentEditor.GetVerbCount: Integer;
begin
  Result := 3;
end;

{ TItemsProperty }

function TItemsProperty.ShowForm(Owner: TPersistent): Boolean;
var
  i: Integer;
  Form: TCustomForm;
begin
  { try to locate form with
    same owner to show it again }
  Result := False;
  for i := 0 to Screen.FormCount - 1 do
  begin
    Form := Screen.Forms[i];
    if Form is TItemForm then
      if TItemForm(Form).OwnerControl = Owner then
      begin
        Form.Show;
        if Form.WindowState = wsMinimized then Form.WindowState := wsNormal;
        Result := True;
        Exit;
      end;
  end;
end;

function TItemsProperty.GetAttributes: TPropertyAttributes;
begin
  Result := inherited GetAttributes + [paDialog, paReadOnly];
end;

function TItemsProperty.GetValue: string;
begin
  Result := '(TPropertyItems)';
end;

function TItemsProperty.GetItemFormClass: TItemFormClass;
begin
  Result := TItemForm;
end;

procedure TItemsProperty.Edit;
var
  EditorForm: TItemForm;
begin
  inherited;
  if not ShowForm(GetComponent(0)) then { form is already showed }
  begin { else create new form }
    EditorForm := GetItemFormClass.Create(Application);
    try
      EditorForm.OwnerControl := GetComponent(0);
      EditorForm.Designer := Self.Designer;
      EditorForm.WindowState := wsNormal;
      EditorForm.Show;
    except
      EditorForm.Free;
    end;
  end;
end;

{ TItemCaptionProperty }

procedure TItemCaptionProperty.FindEditorWindow;
var
  i: Integer;
  Form: TCustomForm;
begin
  for i := 0 to Screen.FormCount - 1 do
  begin
    Form := Screen.Forms[i];
    if Form is TItemForm then
      if TItemForm(Form).EditingItem = GetComponent(0) then
      begin
        TItemForm(Form).UpdateItem(TCustomPropertyItem(GetComponent(0)));
      end;
  end;
end;

function TItemCaptionProperty.GetValue: string;
begin
  Result := TCustomPropertyItem(GetComponent(0)).Caption;
end;

procedure TItemCaptionProperty.SetValue(const Value: string);
begin
  inherited;
	TCustomPropertyItem(GetComponent(0)).Caption := Value;
  FindEditorWindow;
end;

end.
