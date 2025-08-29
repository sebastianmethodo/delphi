unit UFRmFiltroSubreceta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, ExtCtrls, DBCtrls;

type
  TFRmFiltroSubreceta = class(TForm)
    Panel2: TPanel;
    Label4: TLabel;
    ChBFamilia: TCheckBox;
    operador: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    CHReporte: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Panel1: TPanel;
    Label1: TLabel;
    CHBProducto: TCheckBox;
    CBProducto: TDBLookupComboBox;
    RadioGroup1: TRadioGroup;
    codigo: TRadioButton;
    nombre: TRadioButton;
    SubReceta: TTable;
    DataSource1: TDataSource;
    Articulos: TTable;
    DataSource2: TDataSource;
    ArticulosId_articulo: TAutoIncField;
    ArticulosNombre: TStringField;
    ArticulosPrecio: TCurrencyField;
    ArticulosId_bodega: TIntegerField;
    ArticulosId_grupo: TIntegerField;
    ArticulosDescripcion: TStringField;
    ArticulosPeriodo: TIntegerField;
    ArticulosMarca: TIntegerField;
    SubRecetaId_subreceta: TAutoIncField;
    SubRecetaNombre: TStringField;
    SubRecetaDescripcion: TStringField;
    SubRecetaFCreacion: TDateField;
    SubRecetaFModificacion: TDateField;
    SubRecetaCostoPorcion: TFloatField;
    SubRecetaUnidProd: TIntegerField;
    SubRecetaPrecio: TFloatField;
    Hola: TButton;
    ArticulosSinicial: TFloatField;
    ArticulosSmin: TFloatField;
    ArticulosSmax: TFloatField;
    ArticulosSfinal: TFloatField;
    Articulosactivo: TIntegerField;
    procedure ChBFamiliaClick(Sender: TObject);
    procedure CHBProductoClick(Sender: TObject);
    procedure CHReporteClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure codigoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRmFiltroSubreceta: TFRmFiltroSubreceta;

implementation

uses UFrmRptSubreceta, UfrmMenu, UCostoRecetasUpdate,UFrmAyuda;

{$R *.DFM}


procedure TFRmFiltroSubreceta.ChBFamiliaClick(Sender: TObject);
begin
     If ChBFamilia.Checked=true then
     begin
          operador.Enabled:=true;
          CHReporte.Checked:=false;
          CHBProducto.Checked:=false;
     end
     else
     begin
          operador.Enabled:=false;
     end;
end;

procedure TFRmFiltroSubreceta.CHBProductoClick(Sender: TObject);
begin
     If CHBProducto.Checked=true then
     begin
          CBProducto.Enabled:=true;
          ChBFamilia.Checked:=false;
          CHReporte.Checked:=false;
     end
     else
     begin
          CBProducto.Enabled:=false;
     end;
end;

procedure TFRmFiltroSubreceta.CHReporteClick(Sender: TObject);
begin
     If CHReporte.Checked=true then
     begin
          CHBProducto.Checked:=false;
          ChBFamilia.Checked:=false;
     end;
end;

procedure TFRmFiltroSubreceta.Button2Click(Sender: TObject);
begin
ModalResult:=1;
end;

procedure TFRmFiltroSubreceta.codigoClick(Sender: TObject);
begin
     if Codigo.Checked=true then
     begin
          with FrmRptSubreceta.QArticulo do
          begin
               sql.Clear;
               sql.Add('select * from subreceta s, subreceta_ingrediente i, articulo a where s.id_subreceta=i.id_subreceta and i.id_Articulo=a.id_articulo order by id_articulo');
               open;
          end;
     end;
end;

procedure TFRmFiltroSubreceta.Button1Click(Sender: TObject);
begin
    {If MainForm.COSTO_RECETAS_UPDATE = false then begin
      Application.CreateForm(TCostoUpdate,CostoUpdate);
      CostoUpdate.ShowModal;
      CostoUpdate.destroy;
      MainForm.COSTO_RECETAS_UPDATE:=true;
    end;}
  If MainForm.COSTO_RECETAS_UPDATE = false then begin
    Application.CreateForm(TCostoUpdate,CostoUpdate);
    CostoUpdate.Show;
    Application.ProcessMessages;
    CostoUpdate.OKClick(Sender); //actualizar costos inmediatamente sin preguntar
  //  CostoUpdate.ShowModal;
   // CostoUpdate.destroy;
    MainForm.COSTO_RECETAS_UPDATE:=true;
  end;

    with FrmRptSubreceta.QArticulo do begin
    sql.Clear;
    if Codigo.Checked=true then
       sql.Add('select * from subreceta s, subreceta_ingrediente i, articulo a '
       +'where s.id_subreceta=i.id_subreceta and i.id_Articulo=a.id_articulo order by a.id_articulo,s.nombre')
    else
       sql.Add('select * from subreceta s, subreceta_ingrediente i, articulo a '
       +'where s.id_subreceta=i.id_subreceta and i.id_Articulo=a.id_articulo order by a.nombre,s.nombre');

    open;
    end;

     if (CHReporte.Checked=true) then
     begin
          FrmRptSubreceta.QArticulo.Filtered:=false;
          FrmRptSubreceta.Table1.Active:=true;
          FrmRptSubreceta.QArticulo.Active:=true;
          FrmRptSubreceta.QuickRep1.Preview;
          FrmRptSubreceta.Table1.Active:=false;
          FrmRptSubreceta.QArticulo.Active:=false;
     end
     else
     if (ChBFamilia.Checked=true) then
     begin
          if operador.Text<>'' then
          begin
               FrmRptSubreceta.QArticulo.Filter:='id_subreceta='
                       + IntToStr(SubRecetaId_subreceta.value);
               FrmRptSubreceta.QArticulo.Filtered:=true;
               FrmRptSubreceta.Table1.Active:=true;
               FrmRptSubreceta.QArticulo.Active:=true;
               FrmRptSubreceta.QuickRep1.Preview;
               FrmRptSubreceta.Table1.Active:=false;
               FrmRptSubreceta.QArticulo.Active:=false;
          end
          else
              showmessage('Seleccione una SubReceta');
     end
     else
     if (CHBProducto.Checked=true) then
     begin
          if CBProducto.Text<>'' then
          begin
               FrmRptSubreceta.QArticulo.Filter:='id_articulo='
                        + IntToStr(ArticulosId_articulo.value); ;
               FrmRptSubreceta.QArticulo.Filtered:=true;
               FrmRptSubreceta.Table1.Active:=true;
               FrmRptSubreceta.QArticulo.Active:=true;
               FrmRptSubreceta.QuickRep1.Preview;
               FrmRptSubreceta.Table1.Active:=false;
               FrmRptSubreceta.QArticulo.Active:=false;
          end
          else
              showmessage('Seleccione un Articulo');
     end;

end;

procedure TFRmFiltroSubreceta.FormShow(Sender: TObject);
begin
Application.CreateForm(TFrmRptSubreceta,FrmRptSubreceta)
end;


procedure TFRmFiltroSubreceta.HolaClick(Sender: TObject);
begin
//Application.HelpJump('reporte_subrecetas');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

end.
