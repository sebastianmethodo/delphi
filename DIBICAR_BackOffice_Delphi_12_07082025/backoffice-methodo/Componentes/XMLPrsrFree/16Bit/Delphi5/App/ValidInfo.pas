unit ValidInfo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$IFNDEF PROFILE}  ExtCtrls;{$ENDIF}
{$IFDEF PROFILE}  ExtCtrls ,ProfInt;{$ENDIF}

type
  TValidDlg = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ValidDlg: TValidDlg;

implementation

{$R *.DFM}

end.
