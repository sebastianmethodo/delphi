unit UFrmTomaInv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables,UFrmRptTomaInv, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,shared;

type
  TFrmFiltroTomainv = class(TForm)
    Button1: TButton;
    Panel2: TPanel;
    Button2: TButton;
    bodegas: TTable;
    DataSource2: TDataSource;
    bodega: TDBLookupComboBox;
    Label4: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    bodegasId_bodega: TIntegerField;
    bodegasNombre: TStringField;
    bodegasDescripcion: TStringField;
    CheckBox2: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    Hola: TButton;
    Panel1: TPanel;
    Label1: TLabel;
    chkarticulo: TCheckBox;
    cbarticulo: TComboBox;
    Panel3: TPanel;
    chkProveedor: TCheckBox;
    cbProveedor: TComboBox;
    Label2: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTomainv: TFrmFiltroTomainv;
  d:integer;
implementation

uses DmBD;


{$R *.DFM}

procedure TFrmFiltroTomainv.Button1Click(Sender: TObject);
var
flart,s,flidbod: string;
begin
Application.Createform(TFrmRptTomInv,FrmRptTomInv);
flart:='';
flidBod:='';
FrmRptTominv.sfiltro.caption:='';
FrmRptTominv.sfiltro2.caption:='';

if (checkbox2.checked=true) then begin//BODEGA PARTICULAR
    flidbod:=' and b.id_bodega='+inttostr(bodegasid_bodega.value);
    FrmRptTominv.sfiltro.caption:='BODEGA: '+BODEGA.TEXT;
end;
if (chkarticulo.checked=true) then begin//articulo PARTICULAR
    s:='select id_articulo from articulo where nombre="'+ cbarticulo.text+'"';
    PQuery(ModuloBD.qvacia3,s,'o','TomaInventario:seleccionando el articulo');
    flart:=' and a.id_articulo='+ModuloBD.qvacia3.fieldbyname('id_articulo').asstring;
end;
//
if (chkProveedor.checked=true) then begin//Proveedor PARTICULAR
    s:='select id_proveedor from Proveedor where nombre="'+ cbProveedor.text+'"';
    PQuery(ModuloBD.qvacia3,s,'o','TomaInventario:seleccionando el proveedor');
    flart:=' and p.id_proveedor='+ModuloBD.qvacia3.fieldbyname('id_proveedor').asstring;
    FrmRptTominv.sfiltro2.caption:='PROVEEDOR: '+cbProveedor.TEXT;
end;

    FrmRptTomInv.Query1.SQL.Clear;
    FrmRptTomInv.Query1.SQL.add('select * from Articulo a, conversion_unid c, '
    +'unidad u, Grupo_articulos g,Stock_Bodega s,Bodega b, Proveedor p, artprov ap where '
    +'a.id_articulo=c.id_articulo and s.id_bodega=b.id_bodega and '
    +'u.id_unidad=c.id_unid_inventario '
    +'and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo '
    +'and a.id_articulo=ap.id_articulo and ap.id_proveedor=p.id_proveedor '
    + flart
    + flidbod
    +' order by s.id_bodega,g.nombre,secuencia');

if radiobutton1.Checked=true then
   begin
    FrmRptTomInv.Query1.SQL.Clear;
    FrmRptTomInv.Query1.SQL.add('select * from Articulo a, conversion_unid c, '
    +'unidad u, Grupo_articulos g,Stock_Bodega s,Bodega b, Proveedor p, artprov ap where '
    +'a.id_articulo=c.id_articulo and s.id_bodega=b.id_bodega and '
    +'u.id_unidad=c.id_unid_inventario '
    +'and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo '
    +'and a.id_articulo=ap.id_articulo and ap.id_proveedor=p.id_proveedor '
    + flart
    + flidbod
    +' order by s.id_bodega,g.nombre,secuencia');
   end;
if radiobutton2.Checked=true then
   begin
   FrmRptTomInv.Query1.SQL.Clear;
     FrmRptTomInv.Query1.SQL.add('select * from Articulo a, conversion_unid c, '
    +'unidad u, Grupo_articulos g,Stock_Bodega s,Bodega b, Proveedor p, artprov ap where '
    +'a.id_articulo=c.id_articulo and s.id_bodega=b.id_bodega and '
    +'u.id_unidad=c.id_unid_inventario '
    +'and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo '
    +'and a.id_articulo=ap.id_articulo and ap.id_proveedor=p.id_proveedor '
    + flart
    + flidbod
    +' order by s.id_bodega,g.nombre,a.nombre');
   end;
if radiobutton3.Checked=true then
   begin
   FrmRptTomInv.Query1.SQL.Clear;
    FrmRptTomInv.Query1.SQL.add('select * from Articulo a, conversion_unid c, '
    +'unidad u, Grupo_articulos g,Stock_Bodega s,Bodega b, Proveedor p, artprov ap where '
    +'a.id_articulo=c.id_articulo and s.id_bodega=b.id_bodega and '
    +'u.id_unidad=c.id_unid_inventario '
    +'and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo '
    +'and a.id_articulo=ap.id_articulo and ap.id_proveedor=p.id_proveedor '
    + flart
    + flidbod
    +' order by s.id_bodega,g.nombre,a.id_articulo');
   end;

//inputbox('','',FrmRptTomInv.Query1.sql.text);

FrmRptTomInv.Query1.open;
FrmRptTomInv.Query2.open;
FrmRptTomInv.sistema.Open;
if FrmRptTomInv.Query1.EOF then
showmessage('No hay Datos Disponibles!!!') else
FrmRpttominv.quickrep1.preview;
FrmRptTomInv.Query1.close;
FrmRptTomInv.Query2.close;
FrmRptTomInv.sistema.close;
end;

 procedure TFrmFiltroTomainv.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroTomainv.checkbox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   bodega.Enabled:=true else bodega.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroTomainv.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
bodega.Enabled:=false;
checkbox2.checked:=false;
end;
end;



procedure TFrmFiltroTomainv.FormActivate(Sender: TObject);
begin
d:=4;
bodegas.open;
end;

procedure TFrmFiltroTomainv.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroTomainv.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroTomainv.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
bodegas.close;
end;


procedure TFrmFiltroTomainv.HolaClick(Sender: TObject);
begin
Application.HelpJump('stock');
end;

procedure TFrmFiltroTomainv.FormCreate(Sender: TObject);
begin
  llenarcombo(cbarticulo,'articulo order by nombre','nombre');
  llenarcombo(cbProveedor,'proveedor order by nombre','nombre');
end;

end.
