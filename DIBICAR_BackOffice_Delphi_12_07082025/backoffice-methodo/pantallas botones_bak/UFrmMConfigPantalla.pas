unit UFrmMConfigPantalla;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls,Sndkey32, Menus;

type
  TFrmMConfigPantalla = class(TForm)
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    Borrar: TBitBtn;
    BtnSalir: TBitBtn;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    DBPantalla: TDBGrid;
    Dpan: TDataSource;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Menu: TMainMenu;
    Nuevo1: TMenuItem;
    Nuevo2: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir2: TMenuItem;
    pantalla: TTable;
    pantallaId_pantalla: TIntegerField;
    pantallaNombre: TStringField;
    pantallaDescripcion: TStringField;
    Dpantalla: TTable;
    DpantallaId_pantalla: TIntegerField;
    DpantallaNombre: TStringField;
    DpantallaEtiqueta: TStringField;
    DpantallaFila: TIntegerField;
    DpantallaCol: TIntegerField;
    DpantallaAncho: TIntegerField;
    DpantallaAlto: TIntegerField;
    DpantallaFuncion: TIntegerField;
    DpantallaValor: TStringField;
    DpantallaFontColor: TStringField;
    DpantallaFontSize: TIntegerField;
    DpantallaFontName: TStringField;
    DpantallaFontStyle: TStringField;
    DpantallaBitmapFile: TStringField;
    DpantallaBitmapLayout: TStringField;
    DpantallaBitmap: TGraphicField;
    DpantallaSigPantalla: TIntegerField;
    BitBtn1: TBitBtn;
    DpantallaCopia: TTable;
    DpantallaCopiaId_pantalla: TIntegerField;
    DpantallaCopiaNombre: TStringField;
    DpantallaCopiaEtiqueta: TStringField;
    DpantallaCopiaFila: TIntegerField;
    DpantallaCopiaCol: TIntegerField;
    DpantallaCopiaAncho: TIntegerField;
    DpantallaCopiaAlto: TIntegerField;
    DpantallaCopiaFuncion: TIntegerField;
    DpantallaCopiaValor: TStringField;
    DpantallaCopiaFontColor: TStringField;
    DpantallaCopiaFontSize: TIntegerField;
    DpantallaCopiaFontName: TStringField;
    DpantallaCopiaFontStyle: TStringField;
    DpantallaCopiaBitmapFile: TStringField;
    DpantallaCopiaBitmapLayout: TStringField;
    DpantallaCopiaBitmap: TGraphicField;
    DpantallaCopiaSigpantalla: TIntegerField;
    procedure BorrarClick(Sender: TObject);
    procedure Ayuda1Click(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMConfigPantalla: TFrmMConfigPantalla;

implementation

uses UFrmConfigPantalla;

{$R *.DFM}



procedure TFrmMConfigPantalla.BorrarClick(Sender: TObject);
begin
     if MessageDlg('¿Borrar Registro ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        begin
                Dpantalla.Filter:='id_pantalla='+pantallaId_pantalla.AsString;
                Dpantalla.Filtered:=true;
                Dpantalla.First;
                while not Dpantalla.Eof do
                        Dpantalla.delete;
                Dpantalla.Filtered:=false;
                pantalla.delete;
        end;
end;

procedure TFrmMConfigPantalla.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

procedure TFrmMConfigPantalla.BtnSalirClick(Sender: TObject);
begin
close;
end;

procedure TFrmMConfigPantalla.RadioButton2Click(Sender: TObject);
begin
pantalla.IndexName:='nom';
if RadioButton2.Checked then
        pantalla.filter:='nombre='''+EBus.Text+'*'''
else
        pantalla.filter:='descripcion='''+EBus.Text+'*''';
pantalla.filtered:=true;
if EBus.Text='' then pantalla.filtered:=false;
end;

procedure TFrmMConfigPantalla.RadioButton1Click(Sender: TObject);
begin
pantalla.IndexName:='desc';
if RadioButton2.Checked then
        pantalla.filter:='nombre='''+EBus.Text+'*'''
else
        pantalla.filter:='descripcion='''+EBus.Text+'*''';
pantalla.filtered:=true;
if EBus.Text='' then pantalla.filtered:=false;
end;

procedure TFrmMConfigPantalla.EBusChange(Sender: TObject);
begin
if RadioButton2.Checked then
        pantalla.filter:='nombre='''+EBus.Text+'*'''
else
        pantalla.filter:='descripcion='''+EBus.Text+'*''';
pantalla.filtered:=true;
if EBus.Text='' then pantalla.filtered:=false;
end;

procedure TFrmMConfigPantalla.NuevoClick(Sender: TObject);
begin
pantalla.Append;
frmConfigPantalla.Query1.sql.Clear;
frmConfigPantalla.Query1.sql.Add('select max(id_pantalla) as maximo from pantalla');
frmConfigPantalla.Query1.open;
pantallaId_pantalla.Value:=frmConfigPantalla.Query1.fieldbyname('maximo').value+1;
frmConfigPantalla.accion:='nuevo';
frmConfigPantalla.ShowModal;
end;

procedure TFrmMConfigPantalla.EditarClick(Sender: TObject);
begin
frmConfigPantalla.accion:='cargar';
frmConfigPantalla.ShowModal;
end;

procedure TFrmMConfigPantalla.BitBtn1Click(Sender: TObject);
var
  nombre,id_ant:string;
begin
   if (MessageDlg('Ud. va copiar la pantalla llamada '+pantallaNombre.Value+' Esta seguro?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
          exit;
   nombre:=pantallaNombre.Value;
   id_ant:=pantallaId_pantalla.AsString;
   pantalla.Append;
   frmConfigPantalla.Query1.sql.Clear;
   frmConfigPantalla.Query1.sql.Add('select max(id_pantalla) as maximo from pantalla');
   frmConfigPantalla.Query1.open;
   pantallaId_pantalla.Value:=frmConfigPantalla.Query1.fieldbyname('maximo').value+1;
   frmConfigPantalla.Query1.close;
   pantallaNombre.Value:='Copia de '+nombre;
   pantallaDescripcion.Value:='Descripcion de '+nombre;
   pantalla.post;
   Dpantalla.Filtered:=false;
   Dpantalla.Filter:='id_pantalla='+id_ant;
   Dpantalla.Filtered:=true;
   DpantallaCopia.Active:=true;
   DpantallaCopia.Append;
   while not Dpantalla.Eof do
   begin
        DpantallaCopia.Append;
        DpantallaCopiaId_pantalla.Value:=pantallaId_pantalla.Value;
        DpantallaCopiaNombre.Value:=DpantallaNombre.Value;
        DpantallaCopiaEtiqueta.Value:=DpantallaEtiqueta.Value;
        DpantallaCopiaFila.Value:=DpantallaFila.Value;
        DpantallaCopiaCol.Value:=DpantallaCol.Value;
        DpantallaCopiaAncho.Value:=DpantallaAncho.Value;
        DpantallaCopiaAlto.Value:=DpantallaAlto.Value;
        DpantallaCopiaFuncion.Value:=DpantallaFuncion.Value;
        DpantallaCopiaValor.Value:=DpantallaValor.Value;
        DpantallaCopiaFontColor.Value:=DpantallaFontColor.Value;
        DpantallaCopiaFontSize.Value:=DpantallaFontSize.Value;
        DpantallaCopiaFontName.Value:=DpantallaFontName.Value;
        DpantallaCopiaFontStyle.Value:=DpantallaFontStyle.Value;
        DpantallaCopiaBitmapFile.Value:=DpantallaBitmapFile.Value;
        DpantallaCopiaBitmapLayout.Value:=DpantallaBitmapLayout.Value;
//        DpantallaCopiaBitmap.Value:=DpantallaBitmap.Value;
        DpantallaCopiaSigpantalla.Value:=DpantallaSigPantalla.Value;
        DpantallaCopia.Post;
        Dpantalla.Next;
   end;
   Dpantalla.Filtered:=false;
   Dpantalla.Filter:='';
   DpantallaCopia.Active:=false;
end;

procedure TFrmMConfigPantalla.FormCreate(Sender: TObject);
begin
Application.CreateForm(TFrmConfigPantalla, FrmConfigPantalla);

end;

end.
