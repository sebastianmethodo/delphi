unit UFrmMPeriodoAtencion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db, DBGrids,
  sndkey32, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMPeriodoAtencion = class(TForm)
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
    qSS_PeriodoAtencion: TADOQuery;
    qSS_PeriodoAtencionid_periodoatencion: TAutoIncField;
    qSS_PeriodoAtencionnombre: TWideStringField;
    qSS_PeriodoAtencionhorainicio: TStringField;
    qSS_PeriodoAtencionhorafin: TStringField;
    qSS_PeriodoAtencionlun: TIntegerField;
    qSS_PeriodoAtencionmar: TIntegerField;
    qSS_PeriodoAtencionmie: TIntegerField;
    qSS_PeriodoAtencionjue: TIntegerField;
    qSS_PeriodoAtencionvie: TIntegerField;
    qSS_PeriodoAtencionsab: TIntegerField;
    qSS_PeriodoAtenciondom: TIntegerField;
    qSS_PeriodoAtencionactivo: TIntegerField;
    chk_muestrainactivos: TCheckBox;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EditarClick(Sender: TObject);
    procedure DataSource1DataChange(Sender: TObject; Field: TField);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure chk_muestrainactivosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMPeriodoAtencion: TFrmMPeriodoAtencion;

implementation

uses DmBD, Shared, UFrmEPeriodoAtencion;

{$R *.DFM}

procedure TFrmMPeriodoAtencion.BtnSalirClick(Sender: TObject);
begin

   close;

end;

procedure TFrmMPeriodoAtencion.chk_muestrainactivosClick(Sender: TObject);
var

   s : string;

begin

   if chk_muestrainactivos.Checked then begin

      s := 'select id_periodoatencion, nombre, convert(varchar,horainicio,8) as [horainicio], convert(varchar,horafin,8) as [horafin], '
         + 'lun, mar, mie, jue, vie, sab, dom, activo from periodo_atencion '
         + 'where activo = 1 or activo = 0';

      qSS_PeriodoAtencion.Close;

      qSS_PeriodoAtencion.SQL.Clear;

      qSS_PeriodoAtencion.SQL.Add(s);

      qSS_PeriodoAtencion.Open;

   end
   else begin

      s := 'select id_periodoatencion, nombre, convert(varchar,horainicio,8) as [horainicio], convert(varchar,horafin,8) as [horafin], '
         + 'lun, mar, mie, jue, vie, sab, dom, activo from periodo_atencion '
         + 'where activo = 1';

      qSS_PeriodoAtencion.Close;

      qSS_PeriodoAtencion.SQL.Clear;

      qSS_PeriodoAtencion.SQL.Add(s);

      qSS_PeriodoAtencion.Open;

   end;

end;

procedure TFrmMPeriodoAtencion.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFrmMPeriodoAtencion.EditarClick(Sender: TObject);
begin

    Application.CreateForm(tfrmePeriodoAtencion, frmePeriodoAtencion);

    FrmEPeriodoAtencion.hinicio.Time := qSS_PeriodoAtencion.fieldbyname('horainicio').asDatetime;
    FrmEPeriodoAtencion.hfin.Time    := qSS_PeriodoAtencion.fieldbyname('horafin').asDatetime;

    if   qSS_PeriodoAtencion.FieldByName('lun').Value=1
    then FrmEPeriodoAtencion.ckLun.Checked := True;

    if   qSS_PeriodoAtencion.FieldByName('mar').Value=1
    then FrmEPeriodoAtencion.ckMar.Checked := True;

    if   qSS_PeriodoAtencion.FieldByName('mie').Value=1
    then FrmEPeriodoAtencion.ckMie.Checked := True;

    if   qSS_PeriodoAtencion.FieldByName('jue').Value=1
    then FrmEPeriodoAtencion.ckJue.Checked := True;

    if   qSS_PeriodoAtencion.FieldByName('vie').Value=1
    then FrmEPeriodoAtencion.ckVie.Checked := True;

    if   qSS_PeriodoAtencion.FieldByName('sab').Value=1
    then FrmEPeriodoAtencion.ckSab.Checked := True;

    if   qSS_PeriodoAtencion.FieldByName('dom').Value=1
    then FrmEPeriodoAtencion.ckDom.Checked := True;

    FrmEPeriodoAtencion.Txt_Codigo.Text := qSS_PeriodoAtencion.FieldByName('id_periodoatencion').AsString;
    FrmEPeriodoAtencion.Txt_Nombre.Text := qSS_PeriodoAtencion.FieldByName('nombre').AsString;

    frmePeriodoAtencion.Caption := 'Editar Periodo Atención';
    FrmEPeriodoAtencion.tag     := 2; // 2 = editar  // 1 = nuevo

    FrmEPeriodoAtencion.showmodal;
    FrmEPeriodoAtencion.Destroy;

end;

procedure TFrmMPeriodoAtencion.DataSource1DataChange(Sender: TObject;
  Field: TField);
begin
dbgrid1.refresh;
end;

procedure TFrmMPeriodoAtencion.NuevoClick(Sender: TObject);
var
   max:integer;
   s:string;
begin

   Application.CreateForm(tfrmePeriodoAtencion,frmePeriodoAtencion);

   s:='select max(id_periodoatencion)+1 as maximo from periodo_atencion';
   PQueryADO(ModuloBD.qSS1,s,'o','');

   frmePeriodoAtencion.Txt_Codigo.Text := ModuloBD.qSS1.FieldByName('maximo').AsString;
   frmePeriodoAtencion.Txt_Nombre.Text := '';
   frmePeriodoAtencion.hinicio.Time    := Time;
   frmePeriodoAtencion.hfin.Time       := Time;
   frmePeriodoAtencion.ckLun.Checked   := False;
   frmePeriodoAtencion.ckMar.Checked   := False;
   frmePeriodoAtencion.ckMie.Checked   := False;
   frmePeriodoAtencion.ckJue.Checked   := False;
   frmePeriodoAtencion.ckVie.Checked   := False;
   frmePeriodoAtencion.ckSab.Checked   := False;
   frmePeriodoAtencion.ckDom.Checked   := False;

   frmePeriodoAtencion.Caption := 'Agregar Periodo Atención';
   frmePeriodoAtencion.tag     := 1; // 2 = editar  // 1 = nuevo

   frmePeriodoAtencion.showmodal;
   frmePeriodoAtencion.Destroy;

end;


procedure TFrmMPeriodoAtencion.BorrarClick(Sender: TObject);
var

   s : strinG;

begin

   if qSS_PeriodoAtencion.RecordCount = 0 then begin

      ShowMessage('No existen registros que inactivar !');

      Exit;

   end;

   if MessageDlg('¿Esta seguro?', mtWarning, mbOkCancel, 0)=mrOk then begin

      s := 'update periodo_atencion set activo = 0 where id_periodoatencion = ' + qSS_PeriodoAtencionid_periodoatencion.AsString;

      PQueryADO(ModuloBD.qSS, s, 'e', '');

      qSS_PeriodoAtencion.Close;

      qSS_PeriodoAtencion.Open;

      DBGrid1.Refresh;

   end;

end;

procedure TFrmMPeriodoAtencion.EPatronKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
if (Key = VK_RETURN) then
   DBGrid1.SetFocus;

end;

procedure TFrmMPeriodoAtencion.DBGrid1KeyPress(Sender: TObject;
  var Key: Char);
begin
if key=chr(13) then FrmMPeriodoAtencion.EditarClick(Sender);
end;

end.
