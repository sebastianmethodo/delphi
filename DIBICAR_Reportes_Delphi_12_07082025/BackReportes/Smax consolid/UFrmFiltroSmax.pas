unit UFrmFiltroSmax;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, UFrmRptSmax, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroSmax = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    Articulo: TDBLookupComboBox;
    Label3: TLabel;
    Panel4: TPanel;
    CheckBox1: TCheckBox;
    chk_activos: TCheckBox;
    Panel2: TPanel;
    CheckBox2: TCheckBox;
    Garticulo: TDBLookupComboBox;
    DataSource2: TDataSource;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Hola: TButton;
    Panel3: TPanel;
    Label2: TLabel;
    CheckBox4: TCheckBox;
    Panel5: TPanel;
    bodega: TDBLookupComboBox;
    CheckBox3: TCheckBox;
    DataSource3: TDataSource;
    GrupoArt: TADOQuery;
    Articulos: TADOQuery;
    q_Bodega: TADOQuery;
    GrupoArtid_grupo: TIntegerField;
    GrupoArtnombre: TWideStringField;
    Articulosid_articulo: TAutoIncField;
    Articulosnombre: TWideStringField;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure HolaClick(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroSmax: TFrmFiltroSmax;
  d:integer;

implementation

uses UFrmAyuda,UFrmFirma, DmBD, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmFiltroSmax.Button1Click(Sender: TObject);
var

   check1,check2,filtroActivo: string;

   FiltroBodega,s:string;

begin

   check1:='';
   check2:='';
   FiltroBodega:='';

   if chk_activos.Checked then
      filtroActivo:=''
   else
      filtroActivo:=' and a.activo=1 ';

   if CheckBox3.Checked then
      FiltroBodega:=' and b.id_bodega='+IntToStr(bodega.KeyValue)+' ';

   if (checkbox1.checked=true) then
      check1:='id_articulo='+inttostr(articulosid_articulo.value);

   if (checkbox2.checked=true) then
      check1:='id_grupo='+inttostr(Grupoartid_grupo.value);

   if (checkbox4.checked=true) then
      FrmRptStockmax.ADOQuery1.Filtered:=false
   else
   begin

      if (not(check1=''))then
         FrmRptStockmax.ADOQuery1.Filtered:=true;

      if (not(check1='') and not(check2=''))then
         check2:='and '+check2;

      FrmRptStockmax.ADOQuery1.Filter:=check1+check2;;

   end;

   if radiobutton1.Checked=true then
   begin

      FrmRptStockMax.ADOQuery1.SQL.Clear;
      FrmRptStockMax.ADOQuery1.SQL.add('select a.id_articulo, a.nombre as anom,'
      +' u.nombre as unid, b.id_bodega, g.nombre gnom,b.nombre bnom, g.id_grupo from'
      +' Articulo a, conversion_unid c, unidad u, Grupo_articulos g,'
      +' stock_Bodega s,Bodega b where a.id_articulo=c.id_articulo and'
      +' s.id_bodega=b.id_bodega and u.id_unidad=c.id_unid_inventario and a.id_articulo=s.id_articulo'
      +' and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo '
      + filtroActivo
      +FiltroBodega
      +' and b.id_bodega <> 0 order by b.id_bodega,g.nombre,a.nombre');

   end;

   if radiobutton2.Checked=true then
   begin

      FrmRptStockMax.ADOQuery1.SQL.Clear;
      FrmRptStockMax.ADOQuery1.SQL.add('select a.id_articulo, a.nombre as anom,'
      +' u.nombre as unid, b.id_bodega, g.nombre gnom,b.nombre bnom, g.id_grupo FROM'
      +' Articulo a, conversion_unid c, unidad u, Grupo_articulos g,'
      +' stock_Bodega s,Bodega b where a.id_articulo=c.id_articulo and'
      +' s.id_bodega=b.id_bodega and u.id_unidad=c.id_unid_inventario and a.id_articulo=s.id_articulo'
      +' and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo '
      + filtroActivo
      +FiltroBodega
      +' and b.id_bodega <> 0 order by b.id_bodega,g.nombre,a.id_articulo');

   end;

   s:=FrmRptStockMax.ADOQuery1.SQL.Text;

   FrmRptStockMax.ADOQuery1.Open;
   FrmRptStockMax.ADOTable1.open;

   FormatSettings.ShortDateFormat:='DD/MM/YYYY';

   if FrmRptStockMax.ADOQuery1.EOF then
      showmessage('No hay Datos Disponibles!!!') else

   FrmRptStockMax.QuickRep1.Preview;

   FormatSettings.ShortDateFormat:='MM/DD/YYYY';

end;

 procedure TFrmFiltroSmax.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroSmax.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
if checkbox1.checked=true then
   articulo.Enabled:=true else articulo.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroSmax.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
articulo.Enabled:=false;
Garticulo.Enabled:=false;
checkbox1.checked:=false;
checkbox2.checked:=false;
end;
end;



procedure TFrmFiltroSmax.CheckBox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   Garticulo.Enabled:=true else Garticulo.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroSmax.FormActivate(Sender: TObject);
begin
d:=4;
end;

procedure TFrmFiltroSmax.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroSmax.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroSmax.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;


procedure TFrmFiltroSmax.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

procedure TFrmFiltroSmax.CheckBox3Click(Sender: TObject);
begin
  if CheckBox3.Checked then
      bodega.Enabled:=True
  else
      Bodega.Enabled:=False;
end;

end.
