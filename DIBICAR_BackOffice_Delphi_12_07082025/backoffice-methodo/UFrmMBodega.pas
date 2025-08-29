unit UFrmMBodega;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db,
  DBTables, DBGrids, UFrmBodegas, UFrmBBodega, sndkey32, Data.Win.ADODB, DmBD,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMBodega = class(TForm)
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
    tSSbodega: TADOTable;
    tSSbodegaID_BODEGA: TIntegerField;
    tSSbodegaNOMBRE: TWideStringField;
    tSSbodegaDESCRIPCION: TWideStringField;
    tSSbodegaEXTERNA: TIntegerField;
    tSSbodegaID_CLIENTE: TIntegerField;
    tSSbodegaID_LOCAL: TIntegerField;
    tSSbodegaMERMA: TIntegerField;
    tSSbodegaBODEGA_SOFTLAND: TWideStringField;
    tSSbodegaFBH_ID: TIntegerField;
    tSSbodegaSUBIDA_CLOUD: TIntegerField;
    tSSbodegaELIMINADO: TIntegerField;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMBodega: TFrmMBodega;

implementation

uses UFrmIngArt, UFrmEArticulos, DecGral, Shared;

{$R *.DFM}

procedure TFrmMBodega.BtnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmMBodega.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  tSSbodega.close;
end;

procedure TFrmMBodega.EditarClick(Sender: TObject);
begin

   if (FrmEArticulos.visible) then begin

      FrmEArticulos.id_bodega := tSSbodegaID_BODEGA.AsInteger;
      FrmEArticulos.SetRebajeInventario;
      close;
      exit;

   end
   else
   if (FrmArticulos.visible) then begin

      FrmArticulos.id_bodega := tSSbodegaID_BODEGA.AsInteger;
      FrmArticulos.SetRebajeInventario;
      close;
      exit;

   end;

   if tSSbodegaID_BODEGA.value <> 0 then begin

      Application.CreateForm(TFrmBodegas, FrmBodegas);

      // BY HSB
      if not TienePrivilegio(Operador, 271) then begin

         FrmBodegas.Txt_NomBodega.Enabled      := True;
         FrmBodegas.Txt_Descripcion.Enabled    := True;
         FrmBodegas.Txt_Descripcion.Enabled    := True;
         FrmBodegas.CHExterna.Enabled          := True;
         FrmBodegas.chk_merma.Enabled          := True;
         FrmBodegas.Txt_CodigoSoftland.Enabled := True;

      end
      else begin

         FrmBodegas.Txt_NomBodega.Enabled      := False;
         FrmBodegas.Txt_Descripcion.Enabled    := False;
         FrmBodegas.Txt_Descripcion.Enabled    := False;
         FrmBodegas.CHExterna.Enabled          := False;
         FrmBodegas.chk_merma.Enabled          := False;
         FrmBodegas.Txt_CodigoSoftland.Enabled := False;

      end;

      FrmBodegas.Caption       := 'Editar Bodegas';
      FrmBodegas.Txt_tipo.Text := 'EDITAR';

      FrmBodegas.showmodal;
      FrmBodegas.Destroy;

   end
   else Showmessage('No Hay Bodegas Para Editar!!!');

end;

procedure TFrmMBodega.NuevoClick(Sender: TObject);
var
  max: integer;
  s: string;

begin

   EPatron.Text := '';
   max := 0;

   s := 'select max(id_bodega) as maximo from bodega';
   ModuloBD.qSS_QBod.close;
   ModuloBD.qSS_QBod.SQL.Clear;
   ModuloBD.qSS_QBod.SQL.Add(s);
   ModuloBD.qSS_QBod.Open;

   max := ModuloBD.qSS_QBod.FieldByName('maximo').AsInteger + 1;

   Application.CreateForm(TFrmBodegas, FrmBodegas);

   FrmBodegas.Txt_IdBod.Text := IntToStr(max);
   FrmBodegas.Txt_tipo.Text := 'NUEVO';
   FrmBodegas.Caption := 'Agregar Bodegas';

   FrmBodegas.showmodal;
   FrmBodegas.Destroy;

end;

procedure TFrmMBodega.BorrarClick(Sender: TObject);
begin

  Showmessage('Proceso en re-construcción...');

end;

procedure TFrmMBodega.EPatronExit(Sender: TObject);
begin
  tSSbodega.Filter := 'id_bodega>0 and Nombre=' + chr(39) + EPatron.Text + '*'
    + chr(39);
  tSSbodega.Filtered := True;
  if (tSSbodega.eof) then
  begin
    tSSbodega.Filtered := False;
    EPatron.Text := '';
  end;
end;

procedure TFrmMBodega.RadioButton1Click(Sender: TObject);
begin
  tSSbodega.IndexFieldNames := 'id_bodega';
end;

procedure TFrmMBodega.RadioButton2Click(Sender: TObject);
begin
  tSSbodega.IndexFieldNames := 'Nombre';
end;

procedure TFrmMBodega.FormActivate(Sender: TObject);
begin

   tSSbodega.Open;

   if (FrmArticulos.visible = True) then begin

      EPatron.Text := FrmArticulos.Cbx_Bodega.Text;

      if (EPatron.Text <> '') then begin

         tSSbodega.Filter := 'Nombre=' + #39 + EPatron.Text + '*' + #39;
         tSSbodega.Filtered := True;

      end;

      FrmMBodega.DBGrid1.Refresh;
      FrmMBodega.DBGrid1.setfocus;

   end;

   if (FrmEArticulos.visible = True) then begin

      EPatron.Text := FrmEArticulos.Cbx_Bodega.Text;

      if (EPatron.Text <> '') then begin

         tSSbodega.Filter := 'Nombre=' + #39 + EPatron.Text + '*' + #39;
         tSSbodega.Filtered := True;

      end;

      FrmMBodega.DBGrid1.Refresh;
      FrmMBodega.DBGrid1.setfocus;

   end;

end;

procedure TFrmMBodega.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.setfocus;
end;

procedure TFrmMBodega.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = chr(13) then
    FrmMBodega.EditarClick(Sender);
end;

procedure TFrmMBodega.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

end.
