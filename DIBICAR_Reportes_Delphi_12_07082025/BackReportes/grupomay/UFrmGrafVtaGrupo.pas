unit UFrmGrafVtaGrupo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, TeEngine, Series, ExtCtrls, TeeProcs, Chart, DBChart, QrTee,
  quickrpt, Db, VclTee.TeeGDIPlus, Data.Win.ADODB;

type
  TFrmGrafVtaGrupo = class(TForm)
    Button1: TButton;
    ADOQuery1: TADOQuery;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmGrafVtaGrupo: TFrmGrafVtaGrupo;

implementation

uses DmBD;

{$R *.DFM}


procedure TFrmGrafVtaGrupo.Button1Click(Sender: TObject);
begin
close;
end;

end.
