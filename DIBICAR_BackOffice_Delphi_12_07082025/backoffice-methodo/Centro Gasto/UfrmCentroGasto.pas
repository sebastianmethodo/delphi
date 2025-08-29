unit UfrmCentroGasto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFmrCentroGasto = class(TForm)
    LisCentroEntrega: TDBGrid;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    DataSource1: TDataSource;
    BtnSalir: TcxButton;
    qSS_QCGasto: TADOQuery;
    qSS_QCGastoID: TAutoIncField;
    qSS_QCGastonombre: TStringField;
    qSS_QCGastoid_centroingreso: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure LisCentroEntregaDblClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function LastId: Integer;

  end;

var
  FmrCentroGasto: TFmrCentroGasto;

implementation

{$R *.dfm}

uses
  UFrmCentro_Gasto_New, DmBD;

procedure TFmrCentroGasto.BorrarClick(Sender: TObject);
var
  sql: string;
begin

  if LisCentroEntrega.Fields[1].AsString = '' then
  begin
    exit;
  end;

  if MessageDlg('¿Eliminar Centro Gasto  ' + LisCentroEntrega.Fields[1].AsString
    + ' ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    sql := 'select id_centrogasto from consumo_directo where id_centrogasto=' +
      LisCentroEntrega.Fields[0].AsString;
    ModuloBD.qSS_QBorra.Close;
    ModuloBD.qSS_QBorra.sql.Clear;
    ModuloBD.qSS_QBorra.sql.Add(sql);
    ModuloBD.qSS_QBorra.open;

    if ModuloBD.qSS_QBorra.RecordCount > 0 then
    begin
      Showmessage
        ('Exsiten Consumos Directos que utlizan este Centro de Gasto. Verifiquelo por favor');
      exit;
    end;

    sql := 'delete from centro_gasto where id=' + LisCentroEntrega.Fields
      [0].AsString;
    ModuloBD.qSS_QBorra.Close;
    ModuloBD.qSS_QBorra.sql.Clear;
    ModuloBD.qSS_QBorra.sql.Add(sql);
    ModuloBD.qSS_QBorra.ExecSQL;

    // BY HSB Esto no se puede hacer.. "id_centroentrega" es u campo IDENTITY en la tabla
    { sql:='update centro_entrega set id_centroentrega=0 where id_centroentrega='+LisCentroEntrega.Fields[0].asstring;
      ModuloBD.qSS_QBorra.Close;
      ModuloBD.qSS_QBorra.SQL.Clear;
      ModuloBD.qSS_QBorra.SQL.Add(sql);
      ModuloBD.qSS_QBorra.ExecSQL; }

    qSS_QCGasto.Close;
    qSS_QCGasto.open;
  end;

end;

procedure TFmrCentroGasto.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFmrCentroGasto.EditarClick(Sender: TObject);
var
  sql: String;
begin

  Application.CreateForm(TFrmCentro_Gasto_New, FrmCentro_Gasto_New);
  FrmCentro_Gasto_New.txt_estado.Text := 'Editar';
  FrmCentro_Gasto_New.Edit2.ReadOnly := False;
  FrmCentro_Gasto_New.Edit2.Text := LisCentroEntrega.Fields[0].AsString;
  FrmCentro_Gasto_New.Edit2.ReadOnly := true;
  FrmCentro_Gasto_New.Edit1.Text := LisCentroEntrega.Fields[1].AsString;
  FrmCentro_Gasto_New.dbcbcingreso.KeyValue := LisCentroEntrega.Fields[2]
    .AsInteger;
  FrmCentro_Gasto_New.ShowModal;
  FrmCentro_Gasto_New.Destroy;
end;

procedure TFmrCentroGasto.FormShow(Sender: TObject);
begin
  qSS_QCGasto.Close;
  qSS_QCGasto.open;

end;

function TFmrCentroGasto.LastId: Integer;
begin
  result := 0;
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('centro_gasto')
    + ') as lastid';
  ModuloBD.qSS1.open;
  result := ModuloBD.qSS1.FieldByName('lastid').AsInteger + 1;

end;

procedure TFmrCentroGasto.LisCentroEntregaDblClick(Sender: TObject);
begin
  Application.CreateForm(TFrmCentro_Gasto_New, FrmCentro_Gasto_New);
  FrmCentro_Gasto_New.txt_estado.Text := 'Editar';
  FrmCentro_Gasto_New.Edit2.ReadOnly := False;
  FrmCentro_Gasto_New.Edit2.Text := LisCentroEntrega.Fields[0].AsString;
  FrmCentro_Gasto_New.Edit2.ReadOnly := true;
  FrmCentro_Gasto_New.Edit1.Text := LisCentroEntrega.Fields[1].AsString;
  FrmCentro_Gasto_New.dbcbcingreso.KeyValue := LisCentroEntrega.Fields[2]
    .AsInteger;
  FrmCentro_Gasto_New.ShowModal;
  FrmCentro_Gasto_New.Destroy;

end;

procedure TFmrCentroGasto.NuevoClick(Sender: TObject);
var
  sql: String;
begin
  Application.CreateForm(TFrmCentro_Gasto_New, FrmCentro_Gasto_New);

  FrmCentro_Gasto_New.txt_estado.Text := 'Nuevo';
  FrmCentro_Gasto_New.Edit2.ReadOnly := False;
  FrmCentro_Gasto_New.Edit2.Text := IntToStr(LastId);
  FrmCentro_Gasto_New.Edit2.ReadOnly := true;
  { sql := 'select max(id) as maximo from centro_gasto';
    ModuloBD.qSS_QId_Centro.Close;
    ModuloBD.qSS_QId_Centro.sql.Clear;
    ModuloBD.qSS_QId_Centro.sql.Add(sql);
    ModuloBD.qSS_QId_Centro.Open;

    if ModuloBD.qSS_QId_Centro.FieldByName('Maximo').AsString = '' then
    FrmCentro_Gasto_New.Edit2.Text := '1'
    else
    FrmCentro_Gasto_New.Edit2.Text :=
    IntToStr(ModuloBD.qSS_QId_Centro.FieldByName('maximo').AsInteger + 1); }

  FrmCentro_Gasto_New.ShowModal;
  FrmCentro_Gasto_New.Destroy;
end;

end.
