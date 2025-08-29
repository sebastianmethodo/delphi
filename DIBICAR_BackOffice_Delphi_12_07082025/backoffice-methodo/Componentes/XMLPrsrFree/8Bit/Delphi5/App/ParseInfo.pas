unit ParseInfo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls;

type
  TParseDlg = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    pb: TProgressBar;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ParseDlg: TParseDlg;

implementation

{$R *.DFM}

end.
