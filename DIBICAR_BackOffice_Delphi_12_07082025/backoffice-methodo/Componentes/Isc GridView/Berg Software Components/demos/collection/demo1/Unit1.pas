unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, PageView, CellEditors, Collection, StdCtrls, ExtCtrls, ShellApi;

type
  TForm1 = class(TForm)
    PageView5: TPageView;
    PageSheet10: TPageSheet;
    PageSheet11: TPageSheet;
    PageSheet12: TPageSheet;
    pgwPages: TPageView;
    pagWhidbey: TPageSheet;
    pagOneNote: TPageSheet;
    PageView1: TPageView;
    PageSheet1: TPageSheet;
    PageSheet2: TPageSheet;
    PageSheet3: TPageSheet;
    HeaderView1: THeaderView;
    HeaderView2: THeaderView;
    FlipView3: TFlipView;
    LinkView11: TLinkView;
    LinkView12: TLinkView;
    LinkView13: TLinkView;
    ViewSplit1: TViewSplit;
    FlipView1: TFlipView;
    LinkView1: TLinkView;
    LinkView3: TLinkView;
    Label1: TLabel;
    HeaderView3: THeaderView;
    Splitter1: TSplitter;
    HeaderView4: THeaderView;
    Label2: TLabel;
    Panel1: TPanel;
    AlertView1: TAlertView;
    GlyphButton3: TGlyphButton;
    FlipPanel2: TFlipPanel;
    FlipView2: TFlipView;
    FlipView5: TFlipView;
    FlipView6: TFlipView;
    FlipView7: TFlipView;
    FlipView10: TFlipView;
    procedure FormCreate(Sender: TObject);
    procedure LinkView3Click(Sender: TObject);
    procedure LinkView1Click(Sender: TObject);
    procedure GlyphButton3Click(Sender: TObject);
    procedure LinkView13Click(Sender: TObject);
    procedure LinkView12Click(Sender: TObject);
    procedure LinkView11Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
var
  C: HCURSOR;
begin
  C := LoadCursor(0, IDC_HAND);
  if C <> 0 then Screen.Cursors[crHandPoint] := C;
  pgwPages.ShowTabs := False;
end;

procedure TForm1.LinkView3Click(Sender: TObject);
begin
  pgwPages.ActivePage := pagWhidbey;
end;

procedure TForm1.LinkView1Click(Sender: TObject);
begin
  pgwPages.ActivePage := pagOneNote;
end;

procedure TForm1.GlyphButton3Click(Sender: TObject);
begin
  AlertView1.Popup;
end;

procedure TForm1.LinkView13Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar('http://www.BergSoftware.net/'), '', '', SW_NORMAL);
end;

procedure TForm1.LinkView12Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar('http://www.BergSoftware.net/index.php?section=downloads&page=downloads'), '', '', SW_NORMAL);
end;

procedure TForm1.LinkView11Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar('http://www.BergSoftware.net/index.php?section=articles&page=articles'), '', '', SW_NORMAL);
end;

end.
