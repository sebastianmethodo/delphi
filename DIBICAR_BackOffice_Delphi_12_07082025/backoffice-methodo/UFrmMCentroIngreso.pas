unit UFrmMCentroIngreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Sndkey32, Db,
  DBGrids, UFrmCentroIngreso, UFrmBCentroIngreso, shared, dmBd,
  Vcl.Imaging.pngimage, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMCentroIngreso = class(TForm)
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    Panel1: TPanel;
    BtnSalir: TcxButton;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox3: TGroupBox;
    EPatron: TEdit;
    Ayuda1: TMenuItem;
    Image1: TImage;
    qSS_Q_CentrosIngreso: TADOQuery;
    qSS_Q_CentrosIngresoID_CENTROINGRESO: TIntegerField;
    qSS_Q_CentrosIngresoNOMBRE: TWideStringField;
    qSS_Q_CentrosIngresoCAJA_ASOCIADA: TWideStringField;
    qSS_Q_CentrosIngresosubida_cloud: TIntegerField;
    qSS_Q_CentrosIngresoELIMINADO: TIntegerField;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditarClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure Image1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMCentroIngreso: TFrmMCentroIngreso;

implementation

uses UFrmEditCentroIngreso;

{$R *.DFM}

procedure TFrmMCentroIngreso.BtnSalirClick(Sender: TObject);
begin
  // CIngreso.Active:=False;
  // CIngreso.Close;
  close;
end;

procedure TFrmMCentroIngreso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  // CIngreso.close;
  qSS_Q_CentrosIngreso.close;
end;

procedure TFrmMCentroIngreso.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.SetFocus;
end;

procedure TFrmMCentroIngreso.EditarClick(Sender: TObject);
begin
  Application.CreateForm(TfrmEditCentroIngreso, frmEditCentroIngreso);
  frmEditCentroIngreso.Codigo.text := DBGrid1.Fields[0].asstring;
  frmEditCentroIngreso.Nombre.text := DBGrid1.Fields[1].asstring;
  frmEditCentroIngreso.Caja_asociada.ItemIndex :=
    frmEditCentroIngreso.Caja_asociada.Items.IndexOf
    (DBGrid1.Fields[2].asstring);
  frmEditCentroIngreso.ShowModal;
  frmEditCentroIngreso.Destroy;
end;

procedure TFrmMCentroIngreso.NuevoClick(Sender: TObject);
var
  max: integer;
begin
  Application.CreateForm(TfrmCentroIngreso, frmCentroIngreso);
  frmCentroIngreso.ShowModal;
  frmCentroIngreso.Destroy;

  // BY HSB refrescar grilla
  qSS_Q_CentrosIngreso.SQL.clear;
  qSS_Q_CentrosIngreso.SQL.add
    ('select * from centro_ingreso order by id_centroingreso');
  qSS_Q_CentrosIngreso.Open;

end;

procedure TFrmMCentroIngreso.BorrarClick(Sender: TObject);
var
  s: string;
begin

  s := 'Select count(*) from fpago_mesa where id_centroingreso = ' +
    DBGrid1.Fields[0].asstring;
  PQueryADO(MODULOBD.qSS_QAdd, s, 'o', 'Busca C Ingreso.');

  If MODULOBD.qSS_QAdd.Fields[0].asinteger > 0 then
  begin
    showmessage('No se puede eliminar este Centro de Ingreso, ' + chr(13) +
      'pues tiene pagos relacionados.');
    exit;
  end;

  s := 'Select count(*) from fpago_mesahist where id_centroingreso = ' +
    DBGrid1.Fields[0].asstring;
  PQueryADO(MODULOBD.qSS_QAdd, s, 'o', 'Busca C Ingreso.');

  If MODULOBD.qSS_QAdd.Fields[0].asinteger > 0 then
  begin
    showmessage('No se puede eliminar este Centro de Ingreso, ' + chr(13) +
      'pues tiene pagos relacionados.');
    exit;
  end;

  s := 'select count(*) from operador where id_centroingreso = ' +
    DBGrid1.Fields[0].asstring;
  PQueryADO(MODULOBD.qSS_QAdd, s, 'o', 'Busca C Ingreso.');

  If MODULOBD.qSS_QAdd.Fields[0].asinteger > 0 then
  begin
    showmessage('No se puede eliminar este Centro de Ingreso, ' + chr(13) +
      'pues tiene operadores asociados.');
    exit;
  end;

  If Application.messagebox('¿Esta seguro?', 'Borrar Centro de Ingreso.',
    MB_YESNO) = IDYES then
  begin
    s := 'delete from centro_ingreso where id_centroingreso = ' + DBGrid1.Fields
      [0].asstring;
    PQueryADO(MODULOBD.qSS_QAdd, s, 'e', 'Borrar C Ingreso.');
    qSS_Q_CentrosIngreso.close;
    qSS_Q_CentrosIngreso.Open;
  end;

  // BY HSB refrescar grilla
  qSS_Q_CentrosIngreso.SQL.clear;
  qSS_Q_CentrosIngreso.SQL.add
    ('select * from centro_ingreso order by id_centroingreso');
  qSS_Q_CentrosIngreso.Open;

  MODULOBD.qSS_QAdd.close;

end;

procedure TFrmMCentroIngreso.EPatronExit(Sender: TObject);
begin
  qSS_Q_CentrosIngreso.Filter := 'Nombre=' + chr(39) + EPatron.text + '*'
    + chr(39);
  qSS_Q_CentrosIngreso.Filtered := true;
  if (qSS_Q_CentrosIngreso.eof) then
  begin
    qSS_Q_CentrosIngreso.Filtered := false;
    EPatron.text := '';
  end;
end;

procedure TFrmMCentroIngreso.RadioButton1Click(Sender: TObject);
begin
  qSS_Q_CentrosIngreso.close;
  qSS_Q_CentrosIngreso.SQL.clear;
  qSS_Q_CentrosIngreso.SQL.add
    ('select * from centro_ingreso order by id_centroingreso');
  qSS_Q_CentrosIngreso.Open;
end;

procedure TFrmMCentroIngreso.RadioButton2Click(Sender: TObject);
begin
  qSS_Q_CentrosIngreso.close;
  qSS_Q_CentrosIngreso.SQL.clear;
  qSS_Q_CentrosIngreso.SQL.add('select * from centro_ingreso order by nombre');
  qSS_Q_CentrosIngreso.Open;

end;

procedure TFrmMCentroIngreso.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = chr(13) then
    FrmMCentroIngreso.EditarClick(Sender);
end;

procedure TFrmMCentroIngreso.FormCreate(Sender: TObject);
begin
  qSS_Q_CentrosIngreso.SQL.clear;
  qSS_Q_CentrosIngreso.SQL.add
    ('select * from centro_ingreso order by id_centroingreso');
  qSS_Q_CentrosIngreso.Open;
end;

procedure TFrmMCentroIngreso.Image1Click(Sender: TObject);
var
  s: String;
begin
  if MessageDlg('¿DESEA SINCRONIZAR CENTROS INGRESO?', mtCustom, [mbYes, mbNo],
    0) = mrNo then
  begin
    exit;
  end;
  s := 'Update centro_ingreso set subida_cloud=0';
  MODULOBD.qSS_QAct.close;
  MODULOBD.qSS_QAct.SQL.clear;
  MODULOBD.qSS_QAct.SQL.add(s);
  MODULOBD.qSS_QAct.ExecSQL;

  Application.Title := 'Aviso';
  showmessage('Actualización finalizada');
end;

end.
