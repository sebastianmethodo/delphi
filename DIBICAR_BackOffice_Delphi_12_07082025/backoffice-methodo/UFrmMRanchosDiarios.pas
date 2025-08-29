unit UFrmMRanchosDiarios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, Buttons, ExtCtrls, DmBD, shared,
  Data.Win.ADODB;

type
  TFrmMRanchosDiarios = class(TForm)
    Panel1: TPanel;
    Nuevo: TBitBtn;
    Editar: TBitBtn;
    Borrar: TBitBtn;
    DataSource1: TDataSource;
    BtnSalir: TBitBtn;
    DBGrid1: TDBGrid;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    qSS_Q1: TADOQuery;
    RadioButton3: TRadioButton;
    qSS_Q1ID: TAutoIncField;
    qSS_Q1FECHA: TDateField;
    qSS_Q1NOMBRE_DIA: TStringField;
    qSS_Q1CANT_PROGRAMADO_HIPO: TIntegerField;
    qSS_Q1CANT_PROGRAMADO_NORMAL: TIntegerField;
    qSS_Q1CANT_CONSUMO_HIPO: TIntegerField;
    qSS_Q1CANT_CONSUMO_NORMAL: TBCDField;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
        function LastId: integer;

  end;

var
  FrmMRanchosDiarios: TFrmMRanchosDiarios;

implementation

{$R *.DFM}

uses UFrmeRanchosdiarios;

procedure TFrmMRanchosDiarios.NuevoClick(Sender: TObject);
var
  s: String;
begin
  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=244';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.SQL.Clear;
  ModuloBD.qSS_Query1.SQL.add(s);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
  begin

    s := 'select conex_cloud from conf_sistema';
    ModuloBD.qSS_Query3.Close;
    ModuloBD.qSS_Query3.SQL.Clear;
    ModuloBD.qSS_Query3.SQL.add(s);
    ModuloBD.qSS_Query3.Open;

    if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then
    begin
      // Application.Title := 'Aviso';
      // ShowMessage('Conexión cloud reestablecida' + chr(13) +
      // 'Debe crear los ARTÍCULOS desde la Web.');
      Application.Title := 'Aviso';
      ShowMessage('La Gestión de PERIODO DE VENTA debe ser por el Cloud.');
      Exit;
    end;

  end;

  Application.CreateForm(TfrmeRanchosDiarios, frmeRanchosDiarios);
  frmeRanchosDiarios.Nuevo := true;
  frmeRanchosDiarios.txt_id := inttostr(LastId);

  frmeRanchosDiarios.ShowModal;
  frmeRanchosDiarios.Destroy;
end;

procedure TFrmMRanchosDiarios.EditarClick(Sender: TObject);
var
  s: String;
begin
  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=244';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.SQL.Clear;
  ModuloBD.qSS_Query1.SQL.add(s);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
  begin

    s := 'select conex_cloud from conf_sistema';
    ModuloBD.qSS_Query3.Close;
    ModuloBD.qSS_Query3.SQL.Clear;
    ModuloBD.qSS_Query3.SQL.add(s);
    ModuloBD.qSS_Query3.Open;

    if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then
    begin
      // Application.Title := 'Aviso';
      // ShowMessage('Conexión cloud reestablecida' + chr(13) +
      // 'Debe crear los ARTÍCULOS desde la Web.');
      Application.Title := 'Aviso';
      ShowMessage
        ('La Gestión de Asistencia Funcionarios debe ser por el Cloud.');
      Exit;
    end;

  end;
  Application.CreateForm(TfrmeRanchosDiarios, frmeRanchosDiarios);
  { configura los checkbox de los dias }
  frmeRanchosDiarios.nuevo := False;
  frmeRanchosDiarios.txt_id := qSS_Q1ID.AsString;
  frmeRanchosDiarios.Fecha.Date:=qSS_Q1FECHA.AsDateTime;
//  frmeRanchosDiarios.cbdias.ItemIndex:=frmeRanchosDiarios.cbdias.Items.IndexOf(trim(qSS_Q1NOMBRE_DIA.AsString));
  frmeRanchosDiarios.canrranchosnorm.Text:=qSS_Q1CANT_PROGRAMADO_NORMAL.AsString;
  frmeRanchosDiarios.cantranchoshipo.Text:=qSS_Q1CANT_PROGRAMADO_HIPO.AsString;
  frmeRanchosDiarios.totalranchos.Text:=inttostr(qSS_Q1CANT_PROGRAMADO_NORMAL.AsInteger+qSS_Q1CANT_PROGRAMADO_HIPO.AsInteger);
  frmeRanchosDiarios.validar := False;
  frmeRanchosDiarios.ShowModal;
  frmeRanchosDiarios.Destroy;
end;

procedure TFrmMRanchosDiarios.EPatronChange(Sender: TObject);
begin
  if EPatron.text = '' then
  begin
    qSS_Q1.SQL.Clear;
    qSS_Q1.SQL.add
      ('select * from control_ranchos_diarios order by fecha');

    qSS_Q1.Open;
    Exit;
  end;

  if RadioButton1.Checked then
  begin

    qSS_Q1.SQL.Clear;
    qSS_Q1.SQL.add
      ('select * from control_ranchos_diarios '
      + ' WHERE ID=' + trim(EPatron.text) +
      ' order by fecha');

    qSS_Q1.Open;
  end;

  if RadioButton2.Checked then
  begin

    qSS_Q1.SQL.Clear;
    qSS_Q1.SQL.add
      ('select * from control_ranchos_diarios '
      + ' WHERE FECHA=' + quotedstr(trim(EPatron.text)) +
      ' order by fecha');

    qSS_Q1.Open;
  end;

  if RadioButton3.Checked then
  begin

    qSS_Q1.SQL.Clear;
    qSS_Q1.SQL.add
      ('select * from control_ranchos_diarios '
      + ' WHERE NOMBRE_DIA like ' + quotedstr('%' + trim(EPatron.text)
      + '%') + ' order by fecha');

    qSS_Q1.Open;
  end;



end;

procedure TFrmMRanchosDiarios.FormShow(Sender: TObject);
begin
  qSS_Q1.SQL.Clear;
  qSS_Q1.SQL.add
    ('select * from control_ranchos_diarios order by fecha');
  qSS_Q1.Open;
end;

function TFrmMRanchosDiarios.LastId: integer;
begin
  result := 0;
  moduloBd.qSS1.close;
  moduloBd.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('control_ranchos_diarios') +
    ') as lastid';
  moduloBd.qSS1.open;
  result := moduloBd.qSS1.fieldbyname('lastid').AsInteger;

end;

procedure TFrmMRanchosDiarios.BorrarClick(Sender: TObject);
var
  s: string;
begin
  if MessageDlg('Va a eliminar este Registro. ¿Desea continuar?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    s := 'DELETE FROM control_ranchos_diarios WHERE ID=' +
      qSS_Q1ID.AsString;
    PqueryADO(ModuloBD.qSS, s, 'e', 'eliminando control rachos');
    qSS_Q1.Close;
    qSS_Q1.Open;
  end;
end;

procedure TFrmMRanchosDiarios.DBGrid1DblClick(Sender: TObject);
begin
  EditarClick(Sender);
end;

end.
