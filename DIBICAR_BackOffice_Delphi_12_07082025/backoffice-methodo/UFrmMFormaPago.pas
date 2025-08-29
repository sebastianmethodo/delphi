unit UFrmMFormaPago;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db, Data.Win.ADODB,
  DBGrids, UfrmFormapago, sndkey32, DmBD, shared, Vcl.Imaging.pngimage,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMFormapago = class(TForm)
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
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    Ayuda1: TMenuItem;
    Image1: TImage;
    tSSTPago: TADOTable;
    tSSTPagovalor1: TFloatField;
    tSSTPagoID_TIPOPAGO: TIntegerField;
    tSSTPagonombre: TWideStringField;
    tSSTPagoDESCRIPCION: TWideStringField;
    tSSTPagoVALOR: TFloatField;
    tSSTPagoPRIORIDAD: TIntegerField;
    tSSTPagoFACTOR: TSmallintField;
    tSSTPagoID_PROPINA: TIntegerField;
    tSSTPagoID_FISCAL: TIntegerField;
    tSSTPagoTRIBUTA_DOBLE: TIntegerField;
    tSSTPagoPAGA_PROPINA: TIntegerField;
    tSSTPagoPROPINA_LIBRE: TIntegerField;
    tSSTPagoFACTOR_EXTRA: TIntegerField;
    tSSTPagoSUBIDA_CLOUD: TIntegerField;
    tSSTPagoELIMINADO: TIntegerField;
    tSSTPagoIMPRIME_COMENTARIO: TIntegerField;
    tSSTPagoUSA_API_FUNCIONARIOS: TIntegerField;
    tSSTPagoCENTRALIZADO: TIntegerField;
    tSSTPagoID_COMISION: TStringField;
    tSSTPagoACTIVO: TIntegerField;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EditarClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure Ayuda1Click(Sender: TObject);
    procedure SetRadioButtons(activos: boolean);
    procedure Image1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMFormapago: TFrmMFormapago;
  prioridad, factor: integer;
  valor: real;

implementation

{$R *.DFM}

procedure TFrmMFormapago.SetRadioButtons(activos: boolean);
begin
  FrmFormaPago.RadioButton1.Enabled := activos;
  FrmFormaPago.RadioButton2.Enabled := activos;
  FrmFormaPago.RadioButton3.Enabled := activos;
  FrmFormaPago.RadioButton4.Enabled := activos;
  FrmFormaPago.RadioButton5.Enabled := activos;
  FrmFormaPago.RadioButton6.Enabled := activos;
  FrmFormaPago.RadioButton7.Enabled := activos;
  FrmFormaPago.RadioButton8.Enabled := activos;
  FrmFormaPago.RadioButton10.Enabled := activos;
end;

procedure TFrmMFormapago.BtnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmMFormapago.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  tSSTPago.close;
end;

procedure TFrmMFormapago.Image1Click(Sender: TObject);
var
  s: String;
begin
  if MessageDlg('¿DESEA SINCRONIZAR LAS FORMAS DE PAGO ?', mtCustom,
    [mbYes, mbNo], 0) = mrNo then
  begin
    exit;
  end;
  s := 'Update tipo_pago set subida_cloud=0';
  ModuloBD.qSS_QAct.close;
  ModuloBD.qSS_QAct.SQL.Clear;
  ModuloBD.qSS_QAct.SQL.Add(s);
  ModuloBD.qSS_QAct.ExecSQL;

  Application.Title := 'Aviso';
  ShowMessage('Actualización finalizada');
end;

procedure TFrmMFormapago.EditarClick(Sender: TObject);
begin

  if TSSTPagoId_TipoPago.value <> 0 then
  begin
    Application.CreateForm(TfrmFormapago, FrmFormaPago);
    FrmFormaPago.ESTA_EDITANDO := true;
    SetRadioButtons(false); // Deshabilitados

    // FrmMFormapago.TPagoId_TipoPago.Value:=FPAGO_ANTERIOR;

    FrmFormaPago.Caption := 'Editar Forma de Pago';
    FrmMFormapago.tSSTPago.edit;
    FrmFormaPago.RadioButton1.Checked := false;
    FrmFormaPago.RadioButton2.Checked := false;
    FrmFormaPago.RadioButton3.Checked := false;
    FrmFormaPago.RadioButton4.Checked := false;
    FrmFormaPago.RadioButton5.Checked := false;
    FrmFormaPago.RadioButton6.Checked := false;
    FrmFormaPago.RadioButton7.Checked := false;
    FrmFormaPago.RadioButton8.Checked := false;
    FrmFormaPago.RadioButton9.Checked := false;
    FrmFormaPago.RadioButton10.Checked := false;
    if (tSSTPagoId_TipoPago.value >= 1000) and (tSSTPagoId_TipoPago.value <= 1999)
    then
    begin
      FrmFormaPago.RadioButton1.Checked := true;
    end;
    if (tSSTPagoId_TipoPago.value >= 2000) and (tSSTPagoId_TipoPago.value <= 2999)
    then
    begin
      FrmFormaPago.RadioButton4.Checked := true;
    end;
    if (tSSTPagoId_TipoPago.value >= 3000) and (tSSTPagoId_TipoPago.value <= 3999)
    then
    begin
      FrmFormaPago.RadioButton5.Checked := true;
    end;
    if (tSSTPagoId_TipoPago.value >= 4000) and (tSSTPagoId_TipoPago.value <= 4999)
    then
    begin
      FrmFormaPago.RadioButton6.Checked := true;
    end;
    if (tSSTPagoId_TipoPago.value >= 5000) and (tSSTPagoId_TipoPago.value <= 5999)
    then
    begin
      FrmFormaPago.RadioButton7.Checked := true;
    end;
    if (tSSTPagoId_TipoPago.value >= 6000) and (tSSTPagoId_TipoPago.value <= 6999)
    then
    begin
      FrmFormaPago.RadioButton2.Checked := true;
    end;
    if (tSSTPagoId_TipoPago.value >= 7000) and (tSSTPagoId_TipoPago.value <= 7999)
    then
    begin
      if tSSTPagoPropina_Libre.value = 0 then
        FrmFormaPago.RadioButton3.Checked := true
      else
        FrmFormaPago.RadioButton10.Checked := true;
    end;
    if (tSSTPagoId_TipoPago.value >= 8000) and (tSSTPagoId_TipoPago.value <= 8999)
    then
    begin
      FrmFormaPago.RadioButton8.Checked := true;
    end;
    if (tSSTPagoId_TipoPago.value >= 9000) and (tSSTPagoId_TipoPago.value <= 9999)
    then
    begin
      FrmFormaPago.RadioButton9.Checked := true;
    end;

    FrmFormaPago.showmodal;
    FrmFormaPago.Destroy;
  end
  else
    ShowMessage('No Hay Formas de Pago Para Editar!!!');
end;

procedure TFrmMFormapago.NuevoClick(Sender: TObject);
begin

  tSSTPago.Append;
  Application.CreateForm(TfrmFormapago, FrmFormaPago);
  FrmFormaPago.ESTA_EDITANDO := false;
  SetRadioButtons(true); // habilitados

  FrmFormaPago.Caption := 'Agregar Forma de Pago';
  ModuloBD.qSS_Query1.SQL.Clear;
  ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor ' +
    'from tipo_pago ' + 'where id_tipopago>=1000 and ' + 'id_tipopago<=1999');
  ModuloBD.qSS_Query1.open;
  if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger < 1000) then
    tSSTPagoId_TipoPago.value := 1000
  else
    tSSTPagoId_TipoPago.value := ModuloBD.qSS_Query1.FieldByName('mayor')
      .asinteger + 1;
  FrmFormaPago.showmodal;
  FrmFormaPago.Destroy;
end;

procedure TFrmMFormapago.BorrarClick(Sender: TObject);
Var
  ok: boolean;
begin
  ok := true;
  if MessageDlg('Esta Ud. seguro de borrar este registro???', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then
  Begin
    PQueryADO(ModuloBD.qSS,
      'SELECT count(id_tipopago) as cuantos FROM fpago_mesa WHERE id_tipopago='
      + tSSTPagoId_TipoPago.AsString, 'o', 'Eliminando FormaPago');
    If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.FieldByName('cuantos').AsString <> '0' then
        ok := false;

    PQueryADO(ModuloBD.qSS,
      'SELECT count(id_tipopago) as cuantos FROM fpago_mesahist WHERE id_tipopago='
      + tSSTPagoId_TipoPago.AsString, 'o', 'Eliminando FormaPago');
    If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.FieldByName('cuantos').AsString <> '0' then
        ok := false;

    If ok then
      tSSTPago.delete
    else
      ShowMessage('No se puede Eliminar esta Forma de Pago,' + chr(13) +
        'pues tiene ventas relacionadas.');
  end;

end;

procedure TFrmMFormapago.EPatronExit(Sender: TObject);
begin
  tSSTPago.Filter := 'Nombre=' + chr(39) + EPatron.Text + '*' + chr(39);
  tSSTPago.Filtered := true;
  if (tSSTPago.Eof) then
  begin
    tSSTPago.Filtered := false;
    EPatron.Text := '';
  end;
end;

procedure TFrmMFormapago.RadioButton1Click(Sender: TObject);
begin
  tSSTPago.IndexFieldNames := 'id_TipoPago';
end;

procedure TFrmMFormapago.RadioButton2Click(Sender: TObject);
begin
  tSSTPago.IndexFieldNames := 'Descripcion';
end;

procedure TFrmMFormapago.FormActivate(Sender: TObject);
begin
  tSSTPago.open;
end;

procedure TFrmMFormapago.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.SetFocus;
end;

procedure TFrmMFormapago.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = chr(13) then
    FrmMFormapago.EditarClick(Sender);
end;

procedure TFrmMFormapago.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

end.
