unit UFrmMRebajesImpre;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db, DBGrids,
  uFrmRebajesImpre, sndkey32, shared, Data.Win.ADODB, DmBD, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMRebajesImpre = class(TForm)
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
    QryRebajesImpre: TADOQuery;
    QryRebajesImpreID_IMPRESORA: TIntegerField;
    QryRebajesImpreNOMBRE: TWideStringField;
    QryRebajesImpreTIPO: TIntegerField;
    QryRebajesImpreCOMANDA: TIntegerField;
    QryRebajesImpreCOMANDA_TABLET: TIntegerField;
    QryRebajesImpreNOMBRE_TABLET: TWideStringField;
    QryRebajesImpreID_BODEGA_REBAJE: TIntegerField;
    QryBodega: TADOQuery;
    DataSource2: TDataSource;
    QryBodegaID_BODEGA: TIntegerField;
    QryBodegaNOMBRE: TWideStringField;
    QryBodegaDESCRIPCION: TWideStringField;
    QryBodegaEXTERNA: TIntegerField;
    QryBodegaID_CLIENTE: TIntegerField;
    QryBodegaID_LOCAL: TIntegerField;
    QryBodegaMERMA: TIntegerField;
    QryBodegaBODEGA_SOFTLAND: TWideStringField;
    QryBodegaFBH_ID: TIntegerField;
    QryBodegaSUBIDA_CLOUD: TIntegerField;
    QryBodegaELIMINADO: TIntegerField;
    qryexecute: TADOQuery;
    QryRebajesImprenombrebodega: TWideStringField;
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
    function ultid: integer;
  end;

var
  FrmMRebajesImpre: TFrmMRebajesImpre;

implementation

{$R *.DFM}

procedure TFrmMRebajesImpre.BorrarClick(Sender: TObject);
begin
  if MessageDlg('Va a eliminar la Impresora. ¿Desea continuar?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then
  begin
    qryexecute.Close;
    qryexecute.sql.Text := 'delete from impresora where ID_IMPRESORA=' +
      DBGrid1.DataSource.DataSet.FieldByName('ID_IMPRESORA').AsString;
    qryexecute.ExecSQL;

  end;
  QryRebajesImpre.Close;
  QryRebajesImpre.Open;
end;

procedure TFrmMRebajesImpre.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmMRebajesImpre.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  QryRebajesImpre.Close;
  QryRebajesImpre.Open;
end;

procedure TFrmMRebajesImpre.NuevoClick(Sender: TObject);
var
  max: integer;
begin

  Application.CreateForm(TFrmRebajesImpre, FrmRebajesImpre);
  QryRebajesImpre.append;
  QryRebajesImpreID_BODEGA_REBAJE.AsInteger:=1;
  QryRebajesImpreID_IMPRESORA.AsInteger:=ultid+1;
  FrmRebajesImpre.Caption := 'Agregar Rebaje Impresora';
  FrmRebajesImpre.showmodal;
  FrmRebajesImpre.Destroy;
end;

procedure TFrmMRebajesImpre.EditarClick(Sender: TObject);
begin
  Application.CreateForm(TFrmRebajesImpre, FrmRebajesImpre);
  QryRebajesImpre.Edit;
  FrmRebajesImpre.Caption := 'Modificar Rebaje Impresora';
  FrmRebajesImpre.showmodal;
  FrmRebajesImpre.Destroy;

end;

procedure TFrmMRebajesImpre.EPatronChange(Sender: TObject);
begin
  QryRebajesImpre.Close;
  QryRebajesImpre.sql.Text := 'select * from impresora where Nombre Like ' +
    chr(39) + EPatron.Text + '%' + chr(39);
  QryRebajesImpre.Open;

end;

procedure TFrmMRebajesImpre.EPatronExit(Sender: TObject);
begin

  EPatron.Text := '';

end;

procedure TFrmMRebajesImpre.RadioButton1Click(Sender: TObject);
begin
  QryRebajesImpre.Close;
  QryRebajesImpre.sql.Text := 'select * from impresora order by id_impresora ';
  QryRebajesImpre.Open;

end;

procedure TFrmMRebajesImpre.RadioButton2Click(Sender: TObject);
begin
  QryRebajesImpre.Close;
  QryRebajesImpre.sql.Text := 'select * from impresora order by Nombre ';
  QryRebajesImpre.Open;
end;

function TFrmMRebajesImpre.ultid: integer;
begin
  //
  Result := 0;
  qryexecute.Close;
  qryexecute.sql.Text := 'select max(ID_IMPRESORA) as ultid from impresora';
  qryexecute.Open;
  Result := qryexecute.FieldByName('ultid').AsInteger;
end;

procedure TFrmMRebajesImpre.FormActivate(Sender: TObject);
begin
  qryexecute.Close;
  qryexecute.sql.Text := 'update impresora set ID_BODEGA_REBAJE=1 where ID_BODEGA_REBAJE is null';
  qryexecute.ExecSQL;

  QryBodega.Close;
  QryBodega.Open;
  QryRebajesImpre.Close;
  QryRebajesImpre.Open;
end;

procedure TFrmMRebajesImpre.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.SetFocus;
end;

procedure TFrmMRebajesImpre.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMRebajesImpre.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_RETURN]) then
    EditarClick(Sender);

end;

end.
