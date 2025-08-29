unit AlertaProductoSinReceta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids, Data.Win.ADODB;

type
  TUfrmAlertaProductoSinReceta = class(TForm)
    Label1: TLabel;
    Image1: TImage;
    Button2: TButton;
    Button1: TButton;
    ProductoReceta: TDBGrid;
    DataSource1: TDataSource;
    qSS_Query1: TADOQuery;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UfrmAlertaProductoSinReceta: TUfrmAlertaProductoSinReceta;

implementation


{$R *.dfm}
uses
 Main, RptProductoSinReceta, DmBD;

procedure TUfrmAlertaProductoSinReceta.Button1Click(Sender: TObject);
begin
       UfrmAlertaProductoSinReceta.Close;
       Application.CreateForm(TUfrmRptProductoSinReceta,UFrmRptProductoSinReceta);
        UFrmRptProductoSinReceta.qSS_Query1.open;
        UFrmRptProductoSinReceta.quickrep1.preview;
        UFrmRptProductoSinReceta.free;
        UFrmRptProductoSinReceta.ShowModal;

end;
procedure TUfrmAlertaProductoSinReceta.Button2Click(Sender: TObject);
begin
UfrmAlertaProductoSinReceta.Close;
end;

end.
