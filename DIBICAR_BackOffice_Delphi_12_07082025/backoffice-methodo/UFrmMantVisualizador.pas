unit UFrmMantVisualizador;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, DBCtrls, Grids, DmBD,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  Tfrmcomandas = class(TForm)
    panel: TPanel;
    cbofam: TDBLookupComboBox;
    DataSource1: TDataSource;
    Label1: TLabel;
    cbx_producto: TDBLookupComboBox;
    DataSource5: TDataSource;
    Label2: TLabel;
    Label3: TLabel;
    Button1: TcxButton;
    Button2: TcxButton;
    DBLookupComboBox1: TDBLookupComboBox;
    Label4: TLabel;
    DataSource2: TDataSource;
    Panel1: TPanel;
    cb_color: TColorBox;
    Label5: TLabel;
    Shape1: TShape;
    qSS_Query5: TADOQuery;
    qSS_Query1: TADOQuery;
    procedure cbofamClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Cb_ColorClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure cbx_productoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmcomandas: Tfrmcomandas;
  color:integer;

implementation

{$R *.dfm}

procedure Tfrmcomandas.cbofamClick(Sender: TObject);
begin
qSS_query5.Close;
qSS_query5.SQL.Clear;
qSS_query5.SQL.Add('select id_producto, descripcion from producto where id_familia = '+inttostr(cbofam.KeyValue));
qSS_query5.Open;
qSS_query5.Active;
end;

procedure Tfrmcomandas.Button1Click(Sender: TObject);
var s:string;
begin
if (cbofam.KeyValue>0) and (cbx_producto.KeyValue>0) then begin
    s:='update producto set color = '+inttostr(color)+'  where id_producto = '+inttostr(cbx_producto.KeyValue);
    ModuloBD.qSS_query2.Close;
    ModuloBD.qSS_query2.SQL.Clear;
    ModuloBD.qSS_query2.SQL.Add(s);
    ModuloBD.qSS_query2.ExecSQL;
end;
end;

procedure Tfrmcomandas.Cb_ColorClick(Sender: TObject);
begin
  FrmComandas.panel1.Color:=cb_color.Selected;
  color:=cb_color.Selected;
end;

procedure Tfrmcomandas.Button2Click(Sender: TObject);
begin
frmcomandas.Close;
end;

procedure Tfrmcomandas.cbx_productoClick(Sender: TObject);
var
  s:String;
begin
  if cbx_producto.Text <> '' then begin
      s:='select color from producto where id_producto='+IntToStr(cbx_producto.KeyValue);
      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.Add(s);
      ModuloBD.qSS_Query2.Open;
      Shape1.Brush.Color:=StringToColor(ModuloBD.qSS_Query2.FieldByName('color').AsString);
  end;
end;

end.
