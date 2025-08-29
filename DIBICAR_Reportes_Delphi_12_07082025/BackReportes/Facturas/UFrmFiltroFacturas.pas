unit UFrmFiltroFacturas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls;

type
  TFrmFiltroFacturas = class(TForm)
    Button1: TButton;
    Panel2: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    factura: TTable;
    DataSource1: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    Panel5: TPanel;
    CheckBox5: TCheckBox;
    Label7: TLabel;
    Guia: TTable;
    D_Orden: TTable;
    D_F_R: TTable;
    D_Factura: TTable;
    DataSource4: TDataSource;
    GuiaId_guia: TIntegerField;
    GuiaNGuia: TStringField;
    GuiaId_orden: TIntegerField;
    GuiaFecha: TDateField;
    GuiaEstado: TStringField;
    GuiaId_factura: TIntegerField;
    D_F_RId_Factura: TIntegerField;
    D_F_RId_articulo: TIntegerField;
    D_F_RCantidad: TFloatField;
    D_F_RPrecio: TCurrencyField;
    D_OrdenId_orden: TIntegerField;
    D_OrdenId_articulo: TIntegerField;
    D_OrdenCantidad: TFloatField;
    D_OrdenPrecio: TFloatField;
    D_FacturaId_Factura: TIntegerField;
    D_FacturaId_articulo: TIntegerField;
    D_FacturaCantidad: TFloatField;
    D_FacturaPrecio: TCurrencyField;
    facturaId_factura: TIntegerField;
    facturaNFactura: TStringField;
    facturaId_proveedor: TIntegerField;
    facturaFecha: TDateField;
    facturaTotal: TCurrencyField;
    facturaObservacion: TStringField;
    facturaObservacionUsuario: TStringField;
    Query1: TQuery;
    Query1id_guia: TIntegerField;
    Query1NGuia: TStringField;
    Query1id_orden: TIntegerField;
    Query1Fecha: TDateField;
    Query1Estado: TStringField;
    Query1Id_factura: TIntegerField;
    Query1ID_modifica: TIntegerField;
    Query1id_guia_1: TIntegerField;
    Query1ID_Proveedor: TIntegerField;
    Query1Id_articulo: TIntegerField;
    Query1Nombre: TStringField;
    Query1Pinicial: TStringField;
    Query1Pfinal: TStringField;
    Query1Cinicial: TStringField;
    Query1Cfinal: TStringField;
    Query1Ucompra: TStringField;
    Query1Marca: TIntegerField;
    Query1Fecha_1: TStringField;
    Query1id_orden_1: TIntegerField;
    Query1Id_articulo_1: TIntegerField;
    Query1Cantidad: TFloatField;
    Query1Precio: TFloatField;
    GroupBox1: TGroupBox;
    RBActuales: TRadioButton;
    RBHistoricos: TRadioButton;
    ProgressBar1: TProgressBar;
    Hola: TButton;
    articulos: TEdit;
    proveedores: TEdit;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox3Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure CheckBox5Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox5MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure RBHistoricosClick(Sender: TObject);
    procedure RBActualesClick(Sender: TObject);
    procedure preparatmp;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroFacturas: TFrmFiltroFacturas;
  d:integer;
implementation



{$R *.DFM}

procedure TFrmFiltroFacturas.Button1Click(Sender: TObject);
var
check1,check2,check3,check5: string;
begin
FrmRptFactura.Table1.open;
check1:='';
check2:='';
check3:='';
check5:='';
FrmRptFactura.fecha.Caption:='';
if (checkbox2.checked=true) then
       check2:='nombre='+#39+articulos.text+'*'+#39;
if (checkbox3.checked=true) then
   begin
       check3:='fecha>='+chr(39)+datetostr(desde.date)+chr(39)+' and '+'fecha<='+chr(39)+datetostr(hasta.date)+chr(39);
       FrmRptFactura.fecha.caption:='Desde: '+datetostr(desde.date)+' - Hasta: '+datetostr(hasta.date);
   end;
if (checkbox5.checked=true) then
       check5:='proveedor='+#39+proveedores.text+'*'+#39;
if (checkbox4.checked=true) then
       FrmRptfactura.Query1.Filtered:=false else
       begin
         if (not(check1='') or not(check2='') or not(check3='') or not(check5=''))then
         FrmRptfactura.Query1.Filtered:=true;
         if (not(check1='') and not(check2=''))then
         check2:=' and '+check2;
         if (not(check2='') and not(check3=''))then
         check2:=check2+' and ';
         if (not(check3='') and not(check5=''))then
         check5:=' and '+check5;
         if (not(check1='') and (check2='') and not(check3=''))then
         check3:=' and '+check3;
         if (not(check2='') and (check3='') and not(check5=''))then
         check5:=' and '+check5;
         if (not(check1='') and (check2='') and (check3='') and not(check5=''))then
         check5:=' and '+check5;
         //showmessage(check1+check2+check3+check5);
         FrmRptfactura.Query1.Filter:=check1+check2+check3+check5;
         FrmRptFactura.Table1.Open;
       end;
preparatmp;
FrmRptfactura.query1.close;
FrmRptfactura.query1.open;
if (not FrmRptfactura.query1.eof)then
begin
  FrmRptfactura.quickrep1.preview;
end else showmessage ('No hay Datos Disponibles!!!');
FrmRptfactura.query1.close;
FrmRptfactura.Table1.close;
Button1.Visible:=true;
Button2.Visible:=true;
ProgressBar1.Position:=0;
end;

 procedure TFrmFiltroFacturas.Button2Click(Sender: TObject);
begin
FrmRptFactura.Table1.close;
close;
end;

procedure TFrmFiltroFacturas.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroFacturas.checkbox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   articulos.Enabled:=true else articulos.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroFacturas.checkbox3Click(Sender: TObject);
begin
if d=0 then begin
if checkbox3.checked=true then
   begin
     desde.enabled:=true;
      hasta.enabled:=true;
   end else
   begin
     desde.enabled:=false;
     hasta.enabled:=false;
   end;
   checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroFacturas.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
articulos.Enabled:=false;
desde.enabled:=false;
hasta.enabled:=false;
checkbox2.checked:=false;
checkbox3.checked:=false;
checkbox5.checked:=false;   
end;
end;

procedure TFrmFiltroFacturas.CheckBox5Click(Sender: TObject);
begin
if d=0 then begin
if checkbox5.checked=true then
   proveedores.Enabled:=true else proveedores.Enabled:=false;
checkbox4.checked:=false;
end;
end;


function buscarfac(id: integer):integer;
begin
UFrmFiltroFacturas.FrmFiltroFacturas.Guia.first;
 while ((not FrmFiltroFacturas.guia.eof)and(FrmFiltroFacturas.guiaid_orden.value<>id)) do
 FrmFiltroFacturas.guia.next;
 buscarfac:=FrmFiltroFacturas.guiaid_factura.value;
end;



procedure TFrmFiltroFacturas.FormActivate(Sender: TObject);
begin
d:=4;
ProgressBar1.Position:=0;
FrmRptFactura.Table1.open;
FormatSettings.ShortDateFormat:='DD/MM/YYYY';
desde.date:=FrmRptFactura.Table1diafiscal.value;
hasta.date:=FrmRptFactura.Table1diafiscal.value;
factura.open;
D_Orden.open;
D_F_R.open;
Guia.open;
D_Factura.open;
end;


procedure TFrmFiltroFacturas.preparatmp;
begin
 D_F_R.First;
 ProgressBar1.max:=D_F_R.RecordCount+D_Orden.RecordCount+D_Factura.RecordCount;
 while (not D_F_R.EOF)do
 begin
  D_F_R.delete;
  ProgressBar1.StepIt;
 end;
 factura.first;
 D_orden.First;
  //AGREGANDO DETALLE DE ORDENES
  while (not D_orden.EOF)do
   begin
   ProgressBar1.StepIt;
   query1.close;
   query1.Params[0].asinteger:=D_ordenid_orden.value;
   query1.open;
   query1.Filter:='id_articulo='+D_ordenid_articulo.asstring;
   query1.Filtered:=true;
   D_F_R.append;
   if query1.EOF then
      begin
           D_F_Rid_articulo.value:=D_ordenid_articulo.value;
           D_F_Rcantidad.value:=D_ordencantidad.value;
           D_F_Rprecio.value:=D_ordenprecio.value;
           D_F_Rid_factura.value:=buscarfac(D_ordenid_orden.value);
      end else
      begin
           query1.Last;
           D_F_Rid_articulo.value:=query1id_articulo.value;
           D_F_Rcantidad.value:=strtofloat(query1cfinal.value);
           D_F_Rprecio.value:=strtofloat(query1pfinal.value);
           D_F_Rid_factura.value:=query1id_factura.Value;
      end;
   D_F_R.post;
   D_orden.next;
   end;
  //AGREGANDO DETALLE DE FACTURAS
  D_factura.first;
  while (not D_factura.EOF)do
   begin
   ProgressBar1.StepIt;
   D_F_R.append;
   D_F_Rid_articulo.value:=D_Facturaid_articulo.value;
   D_F_Rcantidad.value:=D_Facturacantidad.value;
   D_F_Rprecio.value:=D_Facturaprecio.value;
   D_F_Rid_factura.value:=D_Facturaid_Factura.value;
   D_F_R.post;
   D_Factura.next;
   end;
end;

procedure TFrmFiltroFacturas.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroFacturas.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroFacturas.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroFacturas.CheckBox5MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroFacturas.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroFacturas.FormCreate(Sender: TObject);
begin
Application.CreateForm(TFrmRptFactura,FrmRptFactura);
end;

procedure TFrmFiltroFacturas.RBHistoricosClick(Sender: TObject);
begin
guia.close;
guia.TableName:='guiahist.db';
guia.Open;
D_FaCTURA.close;
D_FaCTURA.TableName:='Detalle_Facturahist.db';
D_FaCTURA.Open;
d_orden.close;
d_orden.TableName:='detalle_ordenhist.db';
d_orden.Open;
factura.close;
factura.TableName:='facturahist.db';
factura.Open;

FrmRptFactura.Query1.SQL.Clear;
FrmRptFactura.Query1.SQL.Add('SELECT   P.id_proveedor,P.nombre as Proveedor,'
+'  f.id_factura,a.nombre,'
+'  d.cantidad,d.precio,F.fecha,P.rut,P.dv,F.nfactura,'
+'  a.id_articulo,F.total'
+' FROM FacturaHist F,  Proveedor P ,'
+'  Articulo A, Det_Fact_Rep D'
+' WHERE ( P.id_proveedor = F.id_proveedor )'
+'  AND  ( D.Id_Factura = F.Id_Factura )'
+'  AND ( A.Id_articulo = D.Id_articulo )'
+' order by id_proveedor,id_factura');

FrmRptFactura.Query1.open;

end;


procedure TFrmFiltroFacturas.RBActualesClick(Sender: TObject);
begin
guia.close;
guia.TableName:='guia.db';
guia.Open;
D_FaCTURA.close;
D_FaCTURA.TableName:='Detalle_Factura.db';
D_FaCTURA.Open;
d_orden.close;
d_orden.TableName:='detalle_orden.db';
d_orden.Open;
factura.close;
factura.TableName:='factura.db';
factura.Open;
FrmRptFactura.Query1.SQL.Clear;
FrmRptFactura.Query1.SQL.Add('SELECT   P.id_proveedor,P.nombre as Proveedor,'
+'  f.id_factura,a.nombre,'
+'  d.cantidad,d.precio,F.fecha,P.rut,P.dv,F.nfactura,'
+'  a.id_articulo,F.total'
+' FROM Factura F,  Proveedor P ,'
+'  Articulo A, Det_Fact_Rep D'
+' WHERE ( P.id_proveedor = F.id_proveedor )'
+'  AND  ( D.Id_Factura = F.Id_Factura )'
+'  AND ( A.Id_articulo = D.Id_articulo )'
+' order by id_proveedor,id_factura');

FrmRptFactura.Query1.open;
end;

procedure TFrmFiltroFacturas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

factura.close;
D_Orden.close;
D_F_R.close;
Guia.close;
D_Factura.close;
end;


procedure TFrmFiltroFacturas.HolaClick(Sender: TObject);
begin
Application.HelpJump('reporte_facturas');
end;

end.
