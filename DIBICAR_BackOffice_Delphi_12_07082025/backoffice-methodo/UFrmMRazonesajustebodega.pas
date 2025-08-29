unit UFrmMRazonesajustebodega;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db, DBGrids,
  sndkey32, shared, Data.Win.ADODB, DmBD, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMRazonesAjustebodega = class(TForm)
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
    DataSource2: TDataSource;
    qryexecute: TADOQuery;
    QryRebajesImpreID: TAutoIncField;
    QryRebajesImpreNOMBRE: TStringField;
    QryRebajesImpreACTIVO: TIntegerField;
    QryRebajesImpreSUBIDA_CLOUD: TIntegerField;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure NuevoClick(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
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
  FrmMRazonesAjustebodega: TFrmMRazonesAjustebodega;

implementation

{$R *.DFM}

uses UfrmeRazonesajusteBodega;

procedure TFrmMRazonesAjustebodega.BorrarClick(Sender: TObject);
begin

  if MessageDlg('Va a eliminar la Razon. ¿Desea continuar?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then
  begin

    qryexecute.Close;
    qryexecute.sql.Text := 'delete from Razones_ajuste_bodega where ID=' +
      DBGrid1.DataSource.DataSet.FieldByName('ID').AsString;
    qryexecute.ExecSQL;

  end;
  QryRebajesImpre.Close;
  QryRebajesImpre.Open;
end;

procedure TFrmMRazonesAjustebodega.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmMRazonesAjustebodega.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  QryRebajesImpre.Close;
  QryRebajesImpre.Open;
end;

procedure TFrmMRazonesAjustebodega.NuevoClick(Sender: TObject);
var
  max: integer;
begin

  Application.CreateForm(TfrmeRazonesajusteBodega, frmeRazonesajusteBodega);
  QryRebajesImpre.append;
  frmeRazonesajusteBodega.Nuevo := true;
  frmeRazonesajusteBodega.txt_id.Text := '';
  frmeRazonesajusteBodega.txt_nombre.Text := '';
  frmeRazonesajusteBodega.chkactivo.Checked := true;

  frmeRazonesajusteBodega.Caption := 'Agregar Razones Ajuste Bodega';
  frmeRazonesajusteBodega.showmodal;
  frmeRazonesajusteBodega.Destroy;
end;

procedure TFrmMRazonesAjustebodega.EditarClick(Sender: TObject);
begin

   Application.CreateForm(TfrmeRazonesajusteBodega, frmeRazonesajusteBodega);

   QryRebajesImpre.Edit;

   frmeRazonesajusteBodega.txt_id.Text     := QryRebajesImpreID.AsString;
   frmeRazonesajusteBodega.txt_nombre.Text := QryRebajesImpreNOMBRE.AsString;

   if   QryRebajesImpreACTIVO.AsInteger = 1
   then frmeRazonesajusteBodega.chkactivo.Checked := true
   else frmeRazonesajusteBodega.chkactivo.Checked := false;

   frmeRazonesajusteBodega.Nuevo   := false;
   frmeRazonesajusteBodega.Caption := 'Modificar Razones Ajuste Bodega';

   frmeRazonesajusteBodega.showmodal;
   frmeRazonesajusteBodega.Destroy;

end;

procedure TFrmMRazonesAjustebodega.EPatronChange(Sender: TObject);
var
   s : string;
begin

   s := 'select * from razones_ajuste_bodega where Nombre Like ''%' + EPatron.Text + '%''';

   QryRebajesImpre.Close;
   QryRebajesImpre.sql.Text := s;
   QryRebajesImpre.Open;

   DBGrid1.Refresh;

end;

procedure TFrmMRazonesAjustebodega.RadioButton1Click(Sender: TObject);
begin
  QryRebajesImpre.Close;
  QryRebajesImpre.sql.Text :=
    'select * from razones_ajuste_bodega order by id ';
  QryRebajesImpre.Open;

end;

procedure TFrmMRazonesAjustebodega.RadioButton2Click(Sender: TObject);
begin
  QryRebajesImpre.Close;
  QryRebajesImpre.sql.Text :=
    'select * from razones_ajuste_bodega order by Nombre ';
  QryRebajesImpre.Open;
end;

function TFrmMRazonesAjustebodega.ultid: integer;
begin
  //
  { Result := 0;
    qryexecute.Close;
    qryexecute.sql.Text := 'select max(ID_IMPRESORA) as ultid from impresora';
    qryexecute.Open;
    Result := qryexecute.FieldByName('ultid').AsInteger; }
end;

procedure TFrmMRazonesAjustebodega.FormActivate(Sender: TObject);
begin

  QryRebajesImpre.Close;
  QryRebajesImpre.Open;

end;

procedure TFrmMRazonesAjustebodega.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMRazonesAjustebodega.DBGrid1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin

  if (Key in [VK_RETURN]) then
    EditarClick(Sender);

end;

end.
