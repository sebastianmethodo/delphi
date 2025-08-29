unit UFrmMTipoCarta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db,
   DBGrids, sndkey32, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMTipoCarta = class(TForm)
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
    qSS_TipoCarta: TADOQuery;
    qSS_TipoCartaID_TIPO_CARTA: TAutoIncField;
    qSS_TipoCartaNOMBRE: TStringField;
    qSS_TipoCartaCODIGO: TStringField;
    qSS_TipoCartaSUBIDA_CLOUD: TIntegerField;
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
    procedure Ayuda1Click(Sender: TObject);
  private
    { Private declarations }
  public
    searchfield: string;
    { Public declarations }
  end;

var
  FrmMTipoCarta: TFrmMTipoCarta;

implementation

uses Shared, UFrmTipoCarta, UFrmNuevoTipoCarta, DmBD, UFrmBodegas, UFrmBBodega;

{$R *.DFM}



procedure TFrmMTipoCarta.BtnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmMTipoCarta.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  qSS_TipoCarta.close;
end;

procedure TFrmMTipoCarta.EditarClick(Sender: TObject);
begin

   if qSS_TipoCarta.RecordCount = 0 then begin

      ShowMessage('ERROR: no existen tipos cartas.');

      Exit;

   end;

   Application.CreateForm(TFrmNuevoTipoCarta, FrmNuevoTipoCarta);

   FrmNuevoTipoCarta.Edita := True;

   FrmNuevoTipoCarta.txt_IdTipoCarta.Text := qSS_TipoCartaID_TIPO_CARTA.AsString;

   FrmNuevoTipoCarta.txt_nombre.Text      := qSS_TipoCartaNOMBRE.AsString;

   FrmNuevoTipoCarta.txt_codigo.Text      := qSS_TipoCartaCODIGO.AsString;

   FrmNuevoTipoCarta.ShowModal;

   qSS_TipoCarta.close;

   qSS_TipoCarta.Open;

end;

procedure TFrmMTipoCarta.NuevoClick(Sender: TObject);
var

   s : string;

begin

   Application.CreateForm(TFrmNuevoTipoCarta, FrmNuevoTipoCarta);

   s := 'select max(id_tipo_carta) as maximo from tipo_carta';

   PQueryADO(ModuloBD.qSS1, s, 'o', '');

   FrmNuevoTipoCarta.txt_IdTipoCarta.Text := IntToStr(ModuloBD.qSS1.FieldByName('maximo').AsInteger + 1);

   FrmNuevoTipoCarta.Edita := False;

   FrmNuevoTipoCarta.ShowModal;

   qSS_TipoCarta.close;

   qSS_TipoCarta.Open;

end;

procedure TFrmMTipoCarta.BorrarClick(Sender: TObject);
begin

  if MessageDlg('VA A ELIMINAR UN REGISTRO' + #13#13 + ' ¿ESTA SEGURO?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
    exit;

  // Borro cabecera
  PQueryADO(ModuloBD.qSS_Q1, 'delete from Tipo_carta where ID_TIPO_CARTA= ' +
    qSS_TipoCartaID_TIPO_CARTA.AsString, 'e', 'Borrando Tipo Carta Cabecera');

  // Borro detalle
  PQueryADO(ModuloBD.qSS_Q1,
    'delete from detalle_tipo_carta where ID_TIPO_CARTA= ' +
    qSS_TipoCartaID_TIPO_CARTA.AsString, 'e', 'Borrando Tipo Carta Detalle');

  EPatron.Text := '';
  qSS_TipoCarta.close;
  qSS_TipoCarta.Open;
end;

procedure TFrmMTipoCarta.EPatronExit(Sender: TObject);
begin
  qSS_TipoCarta.close;
  qSS_TipoCarta.SQL.Text := ' select * from Tipo_carta where nombre '+
    ' like ' + quotedstr(EPatron.Text + '%');
  qSS_TipoCarta.Open;
end;

procedure TFrmMTipoCarta.RadioButton1Click(Sender: TObject);
begin
  searchfield := 'ID_TIPO_CARTA';
end;

procedure TFrmMTipoCarta.RadioButton2Click(Sender: TObject);
begin
  searchfield := 'NOMBRE';
end;

procedure TFrmMTipoCarta.FormActivate(Sender: TObject);
begin
  qSS_TipoCarta.close;
  qSS_TipoCarta.Open;
  searchfield := 'ID_TIPO_CARTA';

end;

procedure TFrmMTipoCarta.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.setfocus;
end;

procedure TFrmMTipoCarta.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

end.
