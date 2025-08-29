{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit Collection_prop;

interface

uses
  DesignIntf, DesignEditors, Classes, Collection,
  PageView, Dialogs;

const
  stPageViewVersion = '1.1';

type
  TPageViewComponentEditor = class(TDefaultEditor)
  public
    function GetVerb (Index: Integer): string; override;
    function GetVerbCount: Integer; override;
    procedure ExecuteVerb (Index: Integer); override;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('BergSoftware Collection', [TAlertView, TButtonView, TFlipPanel, TFlipView,
  	TGlyphView, THeaderView, TLinkView, TPageView, TViewSplit, TGlyphButton]);
  RegisterComponentEditor(TPageView, TPageViewComponentEditor);
end;

{ TPageViewComponentEditor }

procedure TPageViewComponentEditor.ExecuteVerb(Index: Integer);
var
  Page: TPageSheet;
begin
  inherited;
  with GetComponent as TPageView do
    case Index of
      0:  begin
            Page := TPageSheet(Designer.CreateComponent(TPageSheet, GetComponent, 0, 0, 100, 100));
            AddPage(Page, False);
          end;
      1:  DeletePage(ActivePage);
      2:  if ActivePage <> nil then Designer.SelectComponent(ActivePage);
      3:  ShowMessage('Copyright (C) 1996-2005 Berg' + #13#10 +
                       'Version ' + stPageViewVersion + #13#10 +
                       'http://www.BergSoftware.net/');
  end;
end;

function TPageViewComponentEditor.GetVerb(Index: Integer): string;
begin
  case Index of
    0: Result := '&New Page';
    1: Result := '&Delete Page';
    2: Result := '&Select Active Page';
    3: Result := '&Version...';
  end;
end;

function TPageViewComponentEditor.GetVerbCount: Integer;
begin
  Result := 4;
end;

end.
