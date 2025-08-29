unit UfrmCentro_Gasto_New;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Vcl.DBCtrls, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TFrmCentro_Gasto_New = class(TForm)
    Label2: TLabel;
    Edit1: TEdit;
    Button1: TcxButton;
    Button2: TcxButton;
    txt_estado: TEdit;
    Edit2: TEdit;
    Label1: TLabel;
    qSS_QCingreso: TADOQuery;
    DataSource1: TDataSource;
    qSS_QCingresoID_CENTROINGRESO: TIntegerField;
    qSS_QCingresoNOMBRE: TWideStringField;
    qSS_QCingresoCAJA_ASOCIADA: TWideStringField;
    qSS_QCingresosubida_cloud: TIntegerField;
    qSS_QCingresoELIMINADO: TIntegerField;
    Label3: TLabel;
    dbcbcingreso: TDBLookupComboBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCentro_Gasto_New: TFrmCentro_Gasto_New;

implementation

{$R *.dfm}

uses
  UFrmCentroGasto, DmBD;

procedure TFrmCentro_Gasto_New.Button1Click(Sender: TObject);
var
  sql: string;
begin

  if Edit1.Text = '' then
  begin
    ShowMessage('Debe ingresar Centro Gasto');
    exit;
  end;

   if txt_estado.Text = 'Nuevo' then
  begin

    sql := 'select nombre from centro_gasto where nombre=''' +
      Uppercase(Edit1.Text) + '''';
    ModuloBD.qSS_QId_Centro.Close;
    ModuloBD.qSS_QId_Centro.sql.Clear;
    ModuloBD.qSS_QId_Centro.sql.Add(sql);
    ModuloBD.qSS_QId_Centro.Open;

    if not ModuloBD.qSS_QId_Centro.Eof then
    begin
      ShowMessage('Centro Gasto ya existe');
      Edit1.Text := '';
      exit;
    end;

    sql := 'Insert into centro_gasto (nombre,id_centroingreso) ' + ' values ('+QuotedStr(
      Uppercase(Edit1.Text)) + ' ,'+inttostr(dbcbcingreso.KeyValue)+')';
    ModuloBD.qSS_QId_Centro.Close;
    ModuloBD.qSS_QId_Centro.sql.Clear;
    ModuloBD.qSS_QId_Centro.sql.Add(sql);

  end;
  if txt_estado.Text = 'Editar' then
  begin

    if Edit1.Text = '' then
    begin
      ShowMessage('Debe ingresar Centro gasto');
      exit;
    end;

    sql := 'update centro_gasto set nombre=' +QuotedStr( Uppercase(Edit1.Text)
      )+',id_centroingreso= '+inttostr(dbcbcingreso.KeyValue)+' where id=' + Edit2.Text;
    ModuloBD.qSS_QId_Centro.Close;
    ModuloBD.qSS_QId_Centro.sql.Clear;
    ModuloBD.qSS_QId_Centro.sql.Add(sql);
  end;

  try
    ModuloBD.qSS_QId_Centro.ExecSQL;
    ShowMessage('Datos Actualizados');
    FmrCentroGasto.qSS_QCGasto.Close;
    FmrCentroGasto.qSS_QCGasto.Open;
    Close;
  except
    ShowMessage('Ocurrio Un error');
    exit;
    Close;
  end;

end;

procedure TFrmCentro_Gasto_New.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmCentro_Gasto_New.FormShow(Sender: TObject);
begin
qSS_QCingreso.Close;
qSS_QCingreso.Open;

end;

end.
