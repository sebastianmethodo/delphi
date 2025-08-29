unit UFrmconfImpresoras;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, Data.Win.ADODB, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmconfImpresoras = class(TForm)
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    Nuevo: TcxButton;
    Editar: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    GroupBox2: TGroupBox;
    DBGrid1: TDBGrid;
    qSS_Query1: TADOQuery;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmconfImpresoras: TFrmconfImpresoras;

implementation

{$R *.dfm}

uses UFrmEConfImpresoras, DmBD;

procedure TFrmconfImpresoras.BtnSalirClick(Sender: TObject);
begin
 Close;
end;

procedure TFrmconfImpresoras.DBGrid1DblClick(Sender: TObject);
begin
Editar.Click;
end;

procedure TFrmconfImpresoras.EditarClick(Sender: TObject);
begin
  Application.Createform(TFrmEConfImpresoras,FrmEConfImpresoras);
  FrmEConfImpresoras.txt_codigo.Text:=DBGrid1.Fields[0].AsString;
  FrmEConfImpresoras.txt_nombre.Text:=DBGrid1.Fields[1].AsString;
  FrmEConfImpresoras.tipo.Text:=DBGrid1.Fields[3].AsString;
  FrmEConfImpresoras.fuente_tablet.text:=DBGrid1.Fields[5].AsString;
  FrmEConfImpresoras.fuente_pdv.Text:=DBGrid1.Fields[4].AsString;
  FrmEConfImpresoras.url_tablet.Text:=DBGrid1.Fields[2].AsString;
  FrmEConfImpresoras.Txt_Estado.Text:='Editar';
  FrmEConfImpresoras.GroupBox1.Caption:='Edición Impresora';
  FrmEConfImpresoras.showmodal;
  FrmEConfImpresoras.Destroy;
end;

procedure TFrmconfImpresoras.NuevoClick(Sender: TObject);
begin
  Application.Createform(TFrmEConfImpresoras,FrmEConfImpresoras);
  FrmEConfImpresoras.Txt_Estado.Text:='Nuevo';
  FrmEConfImpresoras.GroupBox1.Caption:='Nueva Impresora';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.Clear;
  ModuloBD.qSS_Q1.SQL.Add('select max(id_impresora) as codigo from impresora');
 try
  ModuloBD.qSS_Q1.Open;
  FrmEConfImpresoras.txt_codigo.Text:=IntToStr(ModuloBD.qSS_Q1.FieldByName('codigo').AsInteger+1);
Except
  begin
    Application.Title:='Aviso';
    ShowMessage('Error al obtner ultimo Codigo Impresora');
    exit;
  end;
end;
  FrmEConfImpresoras.tipo.Text:='0';
  FrmEConfImpresoras.fuente_pdv.Text:='0';
  FrmEConfImpresoras.fuente_tablet.Text:='0';
  FrmEConfImpresoras.tipo.Text:='7';
  FrmEConfImpresoras.showmodal;
  FrmEConfImpresoras.Destroy;
end;

end.
