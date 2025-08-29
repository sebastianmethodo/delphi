unit UFrmAlarmaStockCritico;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, jpeg, ExtCtrls, DB, DBTables,
  Vcl.Imaging.pngimage, Data.Win.ADODB;

type
  TFrmAlarmaStockCritico = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Image1: TImage;
    QAlarms: TADOQuery;
    procedure BtnAceptarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAlarmaStockCritico: TFrmAlarmaStockCritico;

implementation

{$R *.dfm}

uses
  Main, UFrmRptStockCritico, DmBD;

procedure TFrmAlarmaStockCritico.BtnAceptarClick(Sender: TObject);
begin
  FrmAlarmaStockCritico.Close;
end;

procedure TFrmAlarmaStockCritico.Button1Click(Sender: TObject);
begin
  FrmAlarmaStockCritico.Close;
end;

procedure TFrmAlarmaStockCritico.Button2Click(Sender: TObject);
begin
  Application.CreateForm(TFrmRptStockCritico, FrmRptStockCritico);
  FrmRptStockCritico.qSS_Query1.open;
  FrmRptStockCritico.quickrep1.preview;
  FrmRptStockCritico.free;
  FrmRptStockCritico.ShowModal;
end;

procedure TFrmAlarmaStockCritico.FormActivate(Sender: TObject);
begin
  // MainForm.Timer1.Enabled:=false;
end;

end.
