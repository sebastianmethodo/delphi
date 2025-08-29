unit UFrmFiltroSubRecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls;

type
  TFrmFiltroSubrecetas = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Button2: TButton;
    Articulos: TTable;
    DataSource1: TDataSource;
    SubRecetas: TTable;
    DataSource2: TDataSource;
    Articulo: TDBLookupComboBox;
    Subreceta: TDBLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Hola: TButton;
    ArticulosId_articulo: TAutoIncField;
    ArticulosNombre: TStringField;
    ArticulosPrecio: TCurrencyField;
    ArticulosSinicial: TFloatField;
    ArticulosSmin: TFloatField;
    ArticulosSmax: TFloatField;
    ArticulosId_bodega: TIntegerField;
    ArticulosId_grupo: TIntegerField;
    ArticulosDescripcion: TStringField;
    ArticulosSfinal: TFloatField;
    ArticulosPeriodo: TIntegerField;
    ArticulosMarca: TIntegerField;
    ArticulosImpuesto1: TFloatField;
    ArticulosImpuesto2: TFloatField;
    SubRecetasId_subreceta: TAutoIncField;
    SubRecetasNombre: TStringField;
    SubRecetasDescripcion: TStringField;
    SubRecetasFCreacion: TDateField;
    SubRecetasFModificacion: TDateField;
    SubRecetasCostoPorcion: TFloatField;
    SubRecetasUnidProd: TIntegerField;
    SubRecetasPrecio: TFloatField;
    SubRecetasporciones: TFloatField;
    Articulosactivo: TIntegerField;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroSubrecetas: TFrmFiltroSubrecetas;
  d:integer;
implementation

uses UFrmRptSubrecetas, UfrmMenu, UCostoRecetasUpdate, UFrmUtilitarios,UFrmAyuda;

{$R *.DFM}

procedure TFrmFiltroSubrecetas.Button1Click(Sender: TObject);
var
  check1,check2: string;
  Orden:string;
begin
  
  If MainForm.COSTO_RECETAS_UPDATE = false then begin
    Application.CreateForm(TCostoUpdate,CostoUpdate);
    CostoUpdate.Show;
    Application.ProcessMessages;
    CostoUpdate.OKClick(Sender); //actualizar costos inmediatamente sin preguntar
    MainForm.COSTO_RECETAS_UPDATE:=true;
  end;
  
check1:='';
check2:='';
if (checkbox1.checked=true) then
       check1:=' and a.id_articulo='+inttostr(articulosid_articulo.value);
if (checkbox2.checked=true) then
       check2:=' and r.id_Subreceta='+inttostr(Subrecetasid_SubReceta.value);
if (checkbox4.checked=true) then
       FrmRptSubrecetas.Query1.Filtered:=false;

   if RadioButton1.Checked then
       Orden:=' ORDER by r.id_subreceta'
   else
       Orden:=' ORDER BY r.nombre';

FrmRptSubrecetas.Query1.SQL.Clear;
FrmRptSubrecetas.Query1.SQL.Add(lowercase('SELECT * '+
'FROM Subreceta r ,Subreceta_ingrediente i, Articulo A '+
'WHERE ( a.Id_articulo = i.Id_Articulo ) '+
'  AND ( r.id_Subreceta = i.Id_Subreceta ) '
+ check1+check2
+Orden));

FrmRptSubrecetas.Query1.open;
if FrmRptSubrecetas.Query1.EOF then
  showmessage('No hay Datos Disponibles!!!') else
  begin
    FrmRptSubrecetas.table1.open;
    FrmRptSubrecetas.quickrep1.preview;
  end;
FrmRptSubrecetas.Query1.close;
FrmRptSubrecetas.Table1.close;
end;

procedure TFrmFiltroSubrecetas.Button2Click(Sender: TObject);
begin
 //ModalResult:=1;
 Close;
end;

procedure TFrmFiltroSubrecetas.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
if checkbox1.checked=true then
   articulo.Enabled:=true else articulo.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroSubrecetas.checkbox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   Subreceta.Enabled:=true else Subreceta.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroSubrecetas.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
articulo.Enabled:=false;
Subreceta.Enabled:=false;
checkbox1.checked:=false;
checkbox2.checked:=false;
end;
end;

procedure TFrmFiltroSubrecetas.FormActivate(Sender: TObject);
var
i:integer;
begin
d:=4;
FrmRptSubrecetas.Table1.open;
SubRecetas.open;
Articulos.open;
end;

procedure TFrmFiltroSubrecetas.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroSubrecetas.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroSubrecetas.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroSubrecetas.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroSubrecetas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Subrecetas.close;
Articulos.close;
end;


procedure TFrmFiltroSubrecetas.HolaClick(Sender: TObject);
begin
//Application.HelpJump('reporte_Subrecetas');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFiltroSubrecetas.FormShow(Sender: TObject);
begin
  Application.CreateForm(TFrmRptSubrecetas,FrmRptSubrecetas);
end;

end.
