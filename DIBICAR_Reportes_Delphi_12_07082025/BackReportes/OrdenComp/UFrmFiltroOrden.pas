unit UFrmFiltroOrden;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, Ufrmrptorden, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroOrden = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    ordenes: TDBLookupComboBox;
    articulos: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    Panel5: TPanel;
    CheckBox5: TCheckBox;
    Label7: TLabel;
    proveedores: TDBLookupComboBox;
    DataSource3: TDataSource;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Hola: TButton;
    Orden: TADOQuery;
    articulo: TADOQuery;
    proveedor: TADOQuery;
    Ordenid_orden: TIntegerField;
    Ordennorden: TIntegerField;
    articuloid_articulo: TAutoIncField;
    articulonombre: TWideStringField;
    proveedorid_proveedor: TAutoIncField;
    proveedornombre: TWideStringField;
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
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroOrden: TFrmFiltroOrden;
  d:integer;
implementation

uses UFrmAyuda,UFrmFirma, DmBD, FuncionesGenericasMethodo;


{$R *.DFM}

procedure TFrmFiltroOrden.Button1Click(Sender: TObject);
var
check1,check2,check3,check5: string;
begin
check1:='';
check2:='';
check3:='';
check5:='';
FrmRptOrdComp.fecha.caption:='';
if (checkbox1.checked=true) then
       check1:='Norden='+inttostr(ordennorden.value);
if (checkbox2.checked=true) then
       check2:='id_articulo='+inttostr(articuloid_articulo.value);
if (checkbox3.checked=true) then
   begin
       check3:='fecha_creacion>='''+datetostr(desde.date)+''' and fecha_creacion<='''+datetostr(hasta.date)+'''';
       FrmRptOrdComp.fecha.caption:='Desde:'+datetostr(desde.date)+' - Hasta:'+datetostr(hasta.date);
   end;
if (checkbox5.checked=true) then
       check5:='id_proveedor='+inttostr(proveedorid_proveedor.value);
if (checkbox4.checked=true) then
       FrmRptordcomp.ADOQuery1.Filtered:=false else
       begin
         if (not(check1='') or not(check2='') or not(check3='') or not(check5=''))then
         FrmRptordcomp.ADOQuery1.Filtered:=true;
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
         FrmRptordcomp.ADOQuery1.Filter:=check1+check2+check3+check5;
         FrmRptordcomp.ADOTable1.open;
       end;
FrmRptOrdComp.ADOQuery1.Open;
if not FrmRptordcomp.ADOQuery1.EOF then

//   qrc_RepOC.Preview

   FrmRptordcomp.quickrep1.preview

else
   showmessage('No hay Datos Disponibles!!!');
end;

 procedure TFrmFiltroOrden.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroOrden.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
  if checkbox1.checked=true then
     ordenes.Enabled:=true
  else ordenes.Enabled:=false;
    checkbox4.checked:=false;
proveedores.Enabled:=false;
articulos.Enabled:=false;
desde.enabled:=false;
hasta.enabled:=false;
checkbox2.checked:=false;
checkbox3.checked:=false;
checkbox5.checked:=false;

end;
end;

procedure TFrmFiltroOrden.checkbox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   articulos.Enabled:=true else articulos.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroOrden.checkbox3Click(Sender: TObject);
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

procedure TFrmFiltroOrden.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
ordenes.Enabled:=false;
proveedores.Enabled:=false;
articulos.Enabled:=false;
desde.enabled:=false;
hasta.enabled:=false;
checkbox1.checked:=false;
checkbox2.checked:=false;
checkbox3.checked:=false;
checkbox5.checked:=false;
end;
end;

procedure TFrmFiltroOrden.CheckBox5Click(Sender: TObject);
begin
if d=0 then begin
if checkbox5.checked=true then
   proveedores.Enabled:=true else
    proveedores.Enabled:=false;
    checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroOrden.FormActivate(Sender: TObject);
begin
d:=4;
FrmRptOrdComp.ADOTable1.open;
FormatSettings.ShortDateFormat:='DD/MM/YYYY';
desde.date:=FrmRptOrdComp.ADOTable1DiaFiscal.value;
hasta.date:=FrmRptOrdComp.ADOTable1DiaFiscal.value;
end;

procedure TFrmFiltroOrden.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroOrden.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroOrden.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroOrden.CheckBox5MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroOrden.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroOrden.RadioButton1Click(Sender: TObject);
begin
FrmRptOrdComp.ADOQuery1.sql.Clear;
FrmRptOrdComp.ADOQuery1.sql.add('SELECT * '+
'FROM Articulo ,  Detalle_Orden , '+
' Orden ,  Proveedor '+
'WHERE ( Articulo.Id_articulo = Detalle_Orden.Id_articulo ) '+
'  AND ( Detalle_Orden.Id_orden = Orden.Id_orden ) '+
'  AND ( Proveedor.ID_Proveedor = Orden.Id_proveedor ) '+
' order by Orden.norden,Proveedor.id_proveedor ');
FrmRptOrdComp.ADOQuery1.open;
end;

procedure TFrmFiltroOrden.RadioButton2Click(Sender: TObject);
begin
FrmRptOrdComp.ADOQuery1.sql.Clear;
FrmRptOrdComp.ADOQuery1.sql.add('SELECT * '+
'FROM Articulo , Detalle_Orden , '+
'  Ordenhist as Orden  , Proveedor '+
'WHERE ( Articulo.Id_articulo = Detalle_Orden.Id_articulo ) '+
'  AND ( Detalle_Orden.Id_orden = Orden.Id_orden ) '+
'  AND ( Proveedor.ID_Proveedor = Orden.Id_proveedor ) '+
' order by Orden.norden,Proveedor.id_proveedor ');
FrmRptOrdComp.ADOQuery1.open;
end;

procedure TFrmFiltroOrden.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

end.
