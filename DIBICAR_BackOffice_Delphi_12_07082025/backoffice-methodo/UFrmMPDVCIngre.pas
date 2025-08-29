unit UFrmMPDVCIngre;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db, DBGrids,
  UFrmRebajesImpre, sndkey32, shared, Data.Win.ADODB, DmBD, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMPDVCIngre = class(TForm)
    Panel1: TPanel;
    BtnSalir: TcxButton;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    QryRebajePCCing: TADOQuery;
    QryCingreso: TADOQuery;
    DataSource2: TDataSource;
    qryexecute: TADOQuery;
    QryCingresoID_CENTROINGRESO: TIntegerField;
    QryCingresoNOMBRE: TWideStringField;
    QryCingresoCAJA_ASOCIADA: TWideStringField;
    QryCingresosubida_cloud: TIntegerField;
    QryCingresoELIMINADO: TIntegerField;
    QryRebajePCCingID: TAutoIncField;
    QryRebajePCCingNOMBRE_PC: TStringField;
    QryRebajePCCingID_CENTROINGRESO: TIntegerField;
    QryRebajePCCingnombrecingreso: TStringField;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure NuevoClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EPatronChange(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMPDVCIngre: TFrmMPDVCIngre;

implementation

{$R *.DFM}

uses UFrmPDVCIngre;

procedure TFrmMPDVCIngre.BorrarClick(Sender: TObject);
begin
  if MessageDlg('Va a eliminar el Registro. ¿Desea continuar?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then
  begin
    qryexecute.Close;
    qryexecute.sql.Text := 'delete from rebaje_pc_cingreso where ID=' +
      DBGrid1.DataSource.DataSet.FieldByName('ID').AsString;
    qryexecute.ExecSQL;
  end;
  QryRebajePCCing.Close;
  QryRebajePCCing.Open;
end;

procedure TFrmMPDVCIngre.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmMPDVCIngre.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  QryRebajePCCing.Close;
  QryRebajePCCing.Open;
end;

procedure TFrmMPDVCIngre.NuevoClick(Sender: TObject);
begin
  Application.CreateForm(TFrmPDVCIngre, FrmPDVCIngre);
  QryRebajePCCing.append;
  QryRebajePCCingID_CENTROINGRESO.AsInteger:=1;
  FrmPDVCIngre.Caption := 'Agregar Nombre PDV por Centro Ingreso';
  FrmPDVCIngre.showmodal;
  FrmPDVCIngre.Destroy;
end;

procedure TFrmMPDVCIngre.EditarClick(Sender: TObject);
begin
  Application.CreateForm(TFrmPDVCIngre, FrmPDVCIngre);
  QryRebajePCCing.Edit;
  FrmPDVCIngre.Caption := 'Modificar Rebaje Nombre PDV por Centro Ingreso';
  FrmPDVCIngre.showmodal;
  FrmPDVCIngre.Destroy;
end;

procedure TFrmMPDVCIngre.EPatronChange(Sender: TObject);
begin
  QryRebajePCCing.Close;
  QryRebajePCCing.sql.Text := 'select * from rebaje_pc_cingreso where NOMBRE_PC Like ' +
    chr(39) + EPatron.Text + '%' + chr(39);
  QryRebajePCCing.Open;

end;

procedure TFrmMPDVCIngre.EPatronExit(Sender: TObject);
begin

  EPatron.Text := '';

end;

procedure TFrmMPDVCIngre.RadioButton1Click(Sender: TObject);
begin
  QryRebajePCCing.Close;
  QryRebajePCCing.sql.Text := 'select * from rebaje_pc_cingreso order by id ';
  QryRebajePCCing.Open;

end;

procedure TFrmMPDVCIngre.RadioButton2Click(Sender: TObject);
begin
  QryRebajePCCing.Close;
  QryRebajePCCing.sql.Text := 'select * from rebaje_pc_cingreso order by NOMBRE_PC ';
  QryRebajePCCing.Open;
end;


procedure TFrmMPDVCIngre.FormActivate(Sender: TObject);
begin
  qryexecute.Close;
  qryexecute.sql.Text := 'update rebaje_pc_cingreso set ID_CENTROINGRESO=1 where ID_CENTROINGRESO=null';
  qryexecute.ExecSQL;

  QryRebajePCCing.Close;
  QryRebajePCCing.Open;
  QryCingreso.Close;
  QryCingreso.Open;
end;

procedure TFrmMPDVCIngre.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.SetFocus;
end;

procedure TFrmMPDVCIngre.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMPDVCIngre.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_RETURN]) then
    EditarClick(Sender);

end;

end.
