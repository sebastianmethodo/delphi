unit UFrmMUnidades;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db, DBGrids,
  UFrmUnidades,sndkey32, shared, Data.Win.ADODB, DmBD, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMUnidades = class(TForm)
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
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    Ayuda1: TMenuItem;
    tSSunidades: TADOQuery;
    tSSunidadesID_UNIDAD: TIntegerField;
    tSSunidadesNOMBRE: TWideStringField;
    tSSunidadesABREV: TWideStringField;
    tSSunidadesSUBIDA_CLOUD: TIntegerField;
    tSSunidadesELIMINADO: TIntegerField;
    tSSunidadesACTIVO: TIntegerField;
    chk_muestrainactivos: TCheckBox;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure NuevoClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure chk_muestrainactivosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    unidad:Integer; //PARA DETERMINAR UNIDAD FUENTE EN ARTICULOS
  end;

var
  FrmMUnidades: TFrmMUnidades;

implementation

uses UFrmIngArt, UFrmEArticulos, UFrmMArticulos, UFrmNuevoUnidades;


{$R *.DFM}

procedure TFrmMUnidades.BorrarClick(Sender: TObject);
var

   s : string;

begin

   if tSSunidades.RecordCount = 0 then begin

      ShowMessage('No existen registros que inactivar!');

      Exit;

   end;

   s := 'update unidad set activo=0, subida_cloud=0 where id_unidad = ' + tSSunidadesID_UNIDAD.AsString;

   PQueryADO(ModuloBD.qSS, s, 'e', '');

   tSSunidades.Close;

   tSSunidades.Open;

end;

procedure TFrmMUnidades.BtnSalirClick(Sender: TObject);
begin

  close;

end;

procedure TFrmMUnidades.chk_muestrainactivosClick(Sender: TObject);
begin

   if chk_muestrainactivos.Checked then begin

      tSSunidades.Filter := 'activo = 1 or activo = 0';

      tSSunidades.Refresh;

   end
   else begin

      tSSunidades.Filter := 'activo = 1';

      tSSunidades.Refresh;

   end;

end;

procedure TFrmMUnidades.FormClose(Sender: TObject; var Action: TCloseAction);
begin

   Action := caFree;

   tSSunidades.close;
   tSSUnidades.Filter   := '';
   tSSUnidades.Filtered := False;

end;


procedure TFrmMUnidades.NuevoClick(Sender: TObject);
var
   max:integer;
begin

   max := 0;

   tSSunidades.First;

   while (not tSSunidades.eof) do begin

      if   (tSSunidadesid_unidad.value> max)
      then max:=tSSunidadesid_unidad.value;

      tSSunidades.next;

   end;

   Application.CreateForm(TFrmNuevoUnidades, FrmNuevoUnidades);


   FrmNuevoUnidades.txt_Codigo.Text := IntToStr(max + 1);

   FrmNuevoUnidades.Edita := False;

   FrmNuevoUnidades.ShowModal;

   FrmNuevoUnidades.Release;

end;

procedure TFrmMUnidades.EditarClick(Sender: TObject);
begin

   DBGrid1.OnDblClick(SENDER);

end;

procedure TFrmMUnidades.EPatronChange(Sender: TObject);
begin

   tSSUnidades.close;
   tSSUnidades.sql.Text := 'select * from unidad where Nombre Like ''' + EPatron.Text + '%' + '''';
   tSSUnidades.open;

end;

procedure TFrmMUnidades.EPatronExit(Sender: TObject);
begin

    EPatron.Text := '';

end;

procedure TFrmMUnidades.RadioButton1Click(Sender: TObject);
begin

  tSSUnidades.close;
  tSSUnidades.sql.Text := 'select * from unidad order by id_unidad ';
  tSSUnidades.open;

end;

procedure TFrmMUnidades.RadioButton2Click(Sender: TObject);
begin

  tSSUnidades.close;
  tSSUnidades.sql.Text := 'select * from unidad order by Nombre ';
  tSSUnidades.open;

end;


procedure TFrmMUnidades.FormActivate(Sender: TObject);
begin

   tSSunidades.open;

   if (FrmArticulos.Visible) then begin

      Case Unidad of

         1: EPatron.text := FrmArticulos.Cbx_Compra.Text;
         2: EPatron.text := FrmArticulos.Cbx_Inventario.text;
         3: EPatron.text := FrmArticulos.Cbx_Receta.text;

      end;

      if (EPatron.text <> '')  then begin

         tSSUnidades.Filter   := 'Nombre='+#39+EPatron.text+'*'+#39;
         tSSUnidades.Filtered := True;

      end;

      FrmMUnidades.DBGrid1.Refresh;
      FrmMUnidades.DBGrid1.setfocus;

   end;

   if (FrmEArticulos.Visible) then begin

      Case Unidad of

         1: EPatron.text := FrmEArticulos.Cbx_Compra.Text;
         2: EPatron.text := FrmEArticulos.Cbx_Inventario.text;
         3: EPatron.text := FrmEArticulos.Cbx_Receta.text;

      end;

      if (EPatron.text <> '')  then begin

         tSSUnidades.Filter   := 'Nombre='+#39+EPatron.text+'*'+#39;
         tSSUnidades.Filtered := True;

      end;

      FrmMUnidades.DBGrid1.Refresh;
      FrmMUnidades.DBGrid1.setfocus;

   end;

end;

procedure TFrmMUnidades.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
   DBGrid1.SetFocus;
end;

procedure TFrmMUnidades.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_RETURN]) then
     DBGrid1DblClick(sender);

end;

procedure TFrmMUnidades.DBGrid1DblClick(Sender: TObject);
begin

   //ShowMessage('No se puede editar las unidades');

   if (frmEArticulos.visible) then begin

      case Unidad of

         1:
         begin

            FrmEArticulos.iducompra := tSSunidades.fieldbyname('id_unidad').asInteger;
            FrmEArticulos.lblprecio.caption := FrmEArticulos.cbx_Compra.text;

         end;

         2:
         begin

            FrmMUnidades.Hide;

            FrmEArticulos.SetConvInventario;

            FrmEArticulos.iduinventario := tSSunidades.fieldbyname('id_unidad').asInteger;

         end;

         3:
         begin

            FrmMUnidades.Hide;
            FrmEArticulos.SetConvReceta;
            FrmEArticulos.idureceta := tSSunidades.fieldbyname('id_unidad').asInteger;

         end;

      end;

   end
   else
   if (frmArticulos.visible) then begin

      case Unidad of

         1:
         begin

            FrmArticulos.iducompra:=
            tSSunidades.fieldbyname('id_unidad').asInteger;
            FrmArticulos.lblprecio.caption := FrmArticulos.cbx_Compra.text;

         end;

         2:
         begin

            FrmMUnidades.Hide;
            FrmArticulos.SetConvInventario;
            FrmArticulos.iduinventario := TSSunidades.fieldbyname('id_unidad').asInteger;

         end;

         3:
         begin

            FrmMUnidades.Hide;
            FrmArticulos.SetConvReceta;
            FrmArticulos.idureceta := tSSunidades.fieldbyname('id_unidad').asInteger;

         end;

      end;

   end
   else begin

      Application.CreateForm(TFrmNuevoUnidades, FrmNuevoUnidades);

      FrmNuevoUnidades.Edita := True;

      FrmNuevoUnidades.txt_Codigo.Text := tSSunidadesID_UNIDAD.AsString;

      FrmNuevoUnidades.txt_Nombre.Text := tSSunidadesNOMBRE.AsString;

      FrmNuevoUnidades.txt_Abrev.Text  := tSSunidadesABREV.AsString;

      if   tSSunidadesACTIVO.AsInteger = 1
      then FrmNuevoUnidades.chk_activo.Checked := True
      else FrmNuevoUnidades.chk_activo.Checked := False;

      FrmNuevoUnidades.showmodal;

      FrmNuevoUnidades.Release;

   end;

end;

end.
