unit UFrmVentaFutura;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmVentaFutura = class(TForm)
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    PnlDetalle: TPanel;
    Label1: TLabel;
    txt_idmesa: TEdit;
    txt_ndocto: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    txt_tipodocto: TEdit;
    Edit5: TEdit;
    Label4: TLabel;
    DateIngreso: TDateTimePicker;
    DateEntrega: TDateTimePicker;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    DateRetiro: TDateTimePicker;
    txt_cliente: TEdit;
    Label8: TLabel;
    GroupBox2: TGroupBox;
    VentaPedido: TStringGrid;
    Label9: TLabel;
    txt_tipopago: TEdit;
    GroupBox3: TGroupBox;
    Button3: TcxButton;
    BCuenta: TEdit;
    Chk_cuenta: TRadioButton;
    chk_cliente: TRadioButton;
    chk_fecha: TRadioButton;
    DataVentas: TDataSource;
    Button4: TcxButton;
    Fdesde: TDateTimePicker;
    FHasta: TDateTimePicker;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Button1: TcxButton;
    Button2: TcxButton;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    GroupBox4: TGroupBox;
    chk_todos: TRadioButton;
    chk_pendientes: TRadioButton;
    chk_entregados: TRadioButton;
    chk_anulados: TRadioButton;
    Button5: TcxButton;
    FRetiro: TEdit;
    FIngreso: TEdit;
    FEntrega: TEdit;
    qSS_QVentas: TADOQuery;
    procedure Button4Click(Sender: TObject);
    procedure Chk_cuentaClick(Sender: TObject);
    procedure chk_clienteClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure BCuentaKeyPress(Sender: TObject; var Key: Char);
    procedure chk_todosClick(Sender: TObject);
    procedure chk_entregadosClick(Sender: TObject);
    procedure chk_anuladosClick(Sender: TObject);
    procedure chk_pendientesClick(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmVentaFutura: TFrmVentaFutura;

implementation

{$R *.dfm}
uses
  MAIN, DmBD, UFrmRptVentaFutura;

procedure TFrmVentaFutura.BCuentaKeyPress(Sender: TObject; var Key: Char);
var
opcion,s:string;
begin
if Chk_cuenta.Checked then
begin
 If not (key in ['0'..'9',chr(8)]) then
   key:=chr(0);
end;

end;

procedure TFrmVentaFutura.Button1Click(Sender: TObject);
var
s,id_operador:String;
i:integer;
begin

Application.Title:='Aviso';
    if MessageDlg('El pedido realizado por '+txt_cliente.Text+#13+
    'N° Cuenta    '+txt_idmesa.Text+#13+
    'N° Documento '+txt_ndocto.Text+#13+#13+
    '¿ESTÁ SEGURO?',mtCustom, [mbYes, mbNo], 0) = mrNo then
       begin
        exit;
       end;

     ModuloBD.qSS_QFiltro.sql.Clear;
     ModuloBD.qSS_QFiltro.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
     ModuloBD.qSS_QFiltro.open;
     id_operador:=ModuloBD.qSS_QFiltro.fieldbyname('id_operador').asstring;

s:='update venta_futura set estado=1,id_operador_finaliza='+id_operador+',fecha_entrega='''+DateToStr(Now)+''' where id_mesa='+txt_idmesa.Text;
  ModuloBD.qSS_QDetalleMesa.Close;
  ModuloBD.qSS_QDetalleMesa.SQL.Clear;
  ModuloBD.qSS_QDetalleMesa.SQL.Add(s);
  ModuloBD.qSS_QDetalleMesa.ExecSQL;

s:='select * from venta_futura where id_mesa='+txt_idmesa.Text+' and fecha_retiro is NULL';
  ModuloBD.qSS_QDetalleMesa.Close;
  ModuloBD.qSS_QDetalleMesa.SQL.Clear;
  ModuloBD.qSS_QDetalleMesa.SQL.Add(s);
  ModuloBD.qSS_QDetalleMesa.open;
if ModuloBD.qSS_QDetalleMesa.RecordCount>0 then
  begin
    s:='update venta_futura set fecha_retiro='''+DateToStr(Now)+''' where id_mesa='+txt_idmesa.Text;
      ModuloBD.qSS_QDetalleMesa.Close;
      ModuloBD.qSS_QDetalleMesa.SQL.Clear;
      ModuloBD.qSS_QDetalleMesa.SQL.Add(s);
      ModuloBD.qSS_QDetalleMesa.ExecSQL;
  end;

 Application.Title:='Aviso';
 ShowMessage('Pedido Entregado');

qSS_QVentas.Close;
qSS_QVentas.Open;
Button5.Click;

PnlDetalle.SendToBack;
DBGrid1.Enabled:=True;

end;

procedure TFrmVentaFutura.Button2Click(Sender: TObject);
var
i:integer;
begin
PnlDetalle.SendToBack;
chk_fecha.Checked:=True;
DBGrid1.Enabled:=True;
end;

procedure TFrmVentaFutura.Button3Click(Sender: TObject);
var
s,opcion,opcion2:String;
begin
if BCuenta.Text<>'' then
begin
if Chk_cuenta.Checked then
    opcion:=' and vf.id_mesa like ''%'+BCuenta.Text+'%'' ';
if chk_cliente.Checked then
    opcion:=' and cli.nombre like ''%'+BCuenta.Text+'%'' ';
if chk_fecha.Checked then
     opcion:=' and vf.fecha_ingreso>='''+DateToStr(Fdesde.Date)+''' and vf.fecha_ingreso<='''+DateToStr(Fdesde.Date)+''' ';

if chk_todos.Checked then
    opcion2:='';

if chk_pendientes.Checked then
    opcion2:=' and vf.estado=0 ';

if chk_anulados.Checked then
    opcion2:=' and vf.estado=2 ';

if chk_entregados.Checked then
    opcion2:=' and vf.estado=1 ';


 s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada'' ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto'+opcion+opcion2;
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;

if qSS_QVentas.RecordCount=0 then
begin
  s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada'' ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto';
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;
end;
end;


end;

procedure TFrmVentaFutura.Button4Click(Sender: TObject);
begin
 close;
end;

procedure TFrmVentaFutura.Button5Click(Sender: TObject);
var
ss:String;
begin
 Application.CreateForm(TFrmRptVentaFutura,FrmRptVentaFutura);
     FrmRptVentaFutura.qSS_Q2.Close;
     FrmRptVentaFutura.qSS_Q2.SQL.Clear;
       FrmRptVentaFutura.qSS_Q2.SQL.Add('  select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,'
           +'td.DOCUMENTO as tdocto,(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada''  ELSE ''Entregado'' END ) as estado,'
           +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
           +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
           +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja,'
           +'(Select top 1 tp.nombre from tipo_pago tp,fpago_mesa fph where tp.id_tipopago=fph.id_tipopago and fph.id_mesa='+txt_idmesa.Text+' ) as pago,'
           +'(Select op.nombre from operador op,mesa fph where op.id_operador=fph.creador and fph.id_mesa='+txt_idmesa.Text+') as operador  '
           +' from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
           +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and vf.id_mesa='+txt_idmesa.Text+' and td.ID_TIPODOCTO=vf.tipo_docto');
     FrmRptVentaFutura.qSS_Q2.Open;


     if FrmRptVentaFutura.qSS_Q2.RecordCount=0 then
       begin
         FrmRptVentaFutura.qSS_Q2.Close;
         FrmRptVentaFutura.qSS_Q2.SQL.Clear;
         FrmRptVentaFutura.qSS_Q2.SQL.Add('  select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,'
         +'td.DOCUMENTO as tdocto,(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada''  ELSE "Entregado" END ) as estado,'
         +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
         +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
         +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja,'
         +'(Select top 1 tp.nombre from tipo_pago tp,fpago_mesahist fph where tp.id_tipopago=fph.id_tipopago and fph.id_mesa='+txt_idmesa.Text+' ) as pago,'
         +'(Select op.nombre from operador op,mesahist fph where op.id_operador=fph.creador and fph.id_mesa='+txt_idmesa.Text+') as operador  '
         +' from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
         +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and vf.id_mesa='+txt_idmesa.Text+' and td.ID_TIPODOCTO=vf.tipo_docto');
         ModuloBD.qSS_Q2.Open;
       end;

          FrmRptVentaFutura.qSS_Q1.Close;
          FrmRptVentaFutura.qSS_Q1.SQL.Clear;
          FrmRptVentaFutura.qSS_Q1.SQL.Add('Select pe.id_producto,pro.descripcion as descripcion,pe.cantidad,'
          +'pe.preciounit,(pe.cantidad*pe.preciounit) as Total '
          +' from pedido pe,producto pro where pe.id_mesa='+txt_idmesa.Text
          +' and pro.id_producto=pe.id_producto Order by pro.descripcion Asc');
          FrmRptVentaFutura.qSS_Q1.Open;

     if FrmRptVentaFutura.qSS_Q1.RecordCount=0 then
        begin
          FrmRptVentaFutura.qSS_Q1.Close;
          FrmRptVentaFutura.qSS_Q1.SQL.Clear;
          FrmRptVentaFutura.qSS_Q1.SQL.Add('Select id_producto,desc_prod as descripcion,cantidad,preciounit,(cantidad*preciounit) as Total '
          +'from ventahist where id_mesa='+txt_idmesa.Text+' Order by desc_prod Asc');
          FrmRptVentaFutura.qSS_Q1.Open;
        end;

     FrmRptVentaFutura.quickrep1.preview ;
     FrmRptVentaFutura.free;
end;

procedure TFrmVentaFutura.chk_anuladosClick(Sender: TObject);
var
s:String;
begin
if chk_anulados.Checked=True then
begin
 s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada'' ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto and vf.estado=2';
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;

  BCuenta.Text:='';
  qSS_QVentas.Close;
  qSS_QVentas.Open;
  chk_todos.Checked:=False;
  chk_pendientes.Checked:=False;
  chk_entregados.Checked:=False;
end;
end;

procedure TFrmVentaFutura.chk_clienteClick(Sender: TObject);
var
s:String;
begin
if chk_cliente.Checked then
begin

 s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada'' ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto';
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;

  BCuenta.Text:='';
  BCuenta.Enabled:=True;
  Fdesde.Enabled:=False;
  FHasta.Enabled:=False;
  Chk_cuenta.Checked:=False;
  chk_fecha.Checked:=False;
  label10.Enabled:=False;
  label11.Enabled:=False;
  end;

end;

procedure TFrmVentaFutura.Chk_cuentaClick(Sender: TObject);
var
s:String;
begin
if Chk_cuenta.Checked then
begin
  BCuenta.Text:='';
  BCuenta.Enabled:=True;
  Fdesde.Enabled:=False;
  FHasta.Enabled:=False;
  chk_cliente.Checked:=False;
  chk_fecha.Checked:=False;

 s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada''  ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto';
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;
  label10.Enabled:=False;
  label11.Enabled:=False;

end;
end;

procedure TFrmVentaFutura.chk_entregadosClick(Sender: TObject);
var
s:String;
begin
if chk_entregados.Checked=True then
begin

 s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada'' ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto and vf.estado=1';
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;


  BCuenta.Text:='';
  qSS_QVentas.Close;
  qSS_QVentas.Open;
  chk_todos.Checked:=False;
  chk_pendientes.Checked:=False;
  chk_anulados.Checked:=False;
end;
end;

procedure TFrmVentaFutura.chk_fechaClick(Sender: TObject);
Var
S:String;
begin
if chk_fecha.Checked then
begin

 s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada'' ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto';
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;

  BCuenta.Text:='';
  BCuenta.Enabled:=False;
  Fdesde.Enabled:=True;
  FHasta.Enabled:=True;
  chk_cliente.Checked:=False;
  Chk_cuenta.Checked:=False;
  label10.Enabled:=True;
  label11.Enabled:=True;
end;

end;

procedure TFrmVentaFutura.chk_pendientesClick(Sender: TObject);
var
s:String;
begin
if chk_pendientes.Checked=True then
begin
 s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada'' ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto and vf.estado=0';
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;




  BCuenta.Text:='';
  qSS_QVentas.Close;
  qSS_QVentas.Open;
  chk_todos.Checked:=False;
  chk_anulados.Checked:=False;
  chk_entregados.Checked:=False;
end;
end;

procedure TFrmVentaFutura.chk_todosClick(Sender: TObject);
var
s:String;
begin
if chk_todos.Checked=True then
begin
 s:='select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
    +'(CASE WHEN vf.estado=0 THEN ''Pendiente'' WHEN vf.estado=2 THEN ''Anulada'' ELSE ''Entregado'' END ) as estado,'
    +'(CASE WHEN vf.fecha_ingreso is Null then ''-'' ELSE vf.fecha_ingreso END) as FIngreso,'
    +'(CASE WHEN vf.fecha_entrega is Null then ''-'' ELSE vf.fecha_entrega END) as FEntrega,'
    +'(CASE WHEN vf.fecha_retiro is Null then ''-'' ELSE vf.fecha_retiro END) as FRetiro,vf.nombre_caja '
    +'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td '
    +'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipopago and td.ID_TIPODOCTO=vf.tipo_docto';
 qSS_QVentas.Close;
 qSS_QVentas.SQL.Clear;
 qSS_QVentas.SQL.Add(s);
 qSS_QVentas.Open;



  BCuenta.Text:='';
  qSS_QVentas.Close;
  qSS_QVentas.Open;
  chk_entregados.Checked:=False;
  chk_pendientes.Checked:=False;
  chk_anulados.Checked:=False;
end;
end;

procedure TFrmVentaFutura.DBGrid1DblClick(Sender: TObject);
var
s,id:String;
sg:TStringList;
i:integer;
begin
if Button5.Visible=False then
Button5.Visible:=True;

if VentaPedido.Visible=False then
  VentaPedido.Visible:=True;

for I := 0 to VentaPedido.RowCount do
begin
 VentaPedido.Rows[i].Clear;
end;

DBGrid1.Enabled:=False;
//Label12.Caption:=QVentasestado.AsString;


if label12.Caption='Entregado' then
  Button1.Visible:=False;

if label12.Caption='Anulada' then
begin
  Button1.Visible:=False;
  Button5.Visible:=False;
  VentaPedido.Visible:=False;
end;

if label12.Caption='Pendiente' then
  Button1.Visible:=True;


formatsettings.ShortDateFormat:='YYYY-MM-DD';

 VentaPedido.ColWidths[0]:=45;
 VentaPedido.ColWidths[1]:=195;
 VentaPedido.ColWidths[2]:=55;
 VentaPedido.ColWidths[3]:=60;
 VentaPedido.ColWidths[4]:=65;
{
id:=QVentasid.AsString;
txt_idmesa.Text:=QVentasncuenta.AsString;
txt_ndocto.Text:=QVentasndocto.AsString;
txt_tipodocto.Text:=QVentastdocto.AsString;
txt_cliente.Text:=QVentasncliente.AsString;

if QVentasFIngreso.AsString='-' then
  begin
   DateIngreso.Date:= Now();
   FIngreso.Text:=DateToStr(DateIngreso.Date);
  end
Else
  begin
   DateIngreso.Date:=StrToDate(QVentasFIngreso.AsString);
   FIngreso.Text:=QVentasFIngreso.AsString;
  end;

if QVentasFRetiro.AsString='-' then
  begin
    DateRetiro.Date:= Now();
    FRetiro.Text:=DateToStr(DateRetiro.Date);
  end
Else
  begin
   DateRetiro.Date:=StrToDate(QVentasFRetiro.AsString);
   FRetiro.Text:=QVentasFRetiro.AsString;
  end;

if QVentasFEntrega.AsString='-' then
   begin
    DateEntrega.Date:= Now();
    FEntrega.Text:=DateToStr(DateEntrega.Date);
   end
Else
begin
   DateEntrega.Date:=StrToDate(QVentasFEntrega.AsString);
   FEntrega.Text:=QVentasFEntrega.AsString;
end;
}
s:='select top 1 tp.nombre as tipo from tipo_pago tp,fpago_mesahist fph '
   +'where tp.id_tipopago=fph.id_tipopago and fph.id_mesa='+txt_idmesa.Text+' ';
ModuloBD.qSS_QDetalleMesa.Close;
ModuloBD.qSS_QDetalleMesa.SQL.Clear;
ModuloBD.qSS_QDetalleMesa.SQL.Add(s);
ModuloBD.qSS_QDetalleMesa.Open;

if ModuloBD.qSS_QDetalleMesa.RecordCount=0 then
 begin
   s:='select top 1 tp.nombre as tipo from tipo_pago tp,fpago_mesa fph '
   +'where tp.id_tipopago=fph.id_tipopago and fph.id_mesa='+txt_idmesa.Text+' ';
     ModuloBD.qSS_QDetalleMesa.Close;
     ModuloBD.qSS_QDetalleMesa.SQL.Clear;
     ModuloBD.qSS_QDetalleMesa.SQL.Add(s);
     ModuloBD.qSS_QDetalleMesa.Open;
 end;

if ModuloBD.qSS_QDetalleMesa.RecordCount=0 then
  txt_tipopago.Text:='Sin Pago'
 else
  txt_tipopago.Text:=ModuloBD.qSS_QDetalleMesa.FieldByName('tipo').AsString;

s:='Select id_producto,desc_prod as descripcion,cantidad,preciounit,(cantidad*preciounit) as Total '
+'from ventahist where id_mesa='+txt_idmesa.Text+' Order by desc_prod Asc';
ModuloBD.qSS_QDetalleMesa.Close;
ModuloBD.qSS_QDetalleMesa.SQL.Clear;
ModuloBD.qSS_QDetalleMesa.SQL.Add(s);
ModuloBD.qSS_QDetalleMesa.Open;

if ModuloBD.qSS_QDetalleMesa.RecordCount=0 then
begin
  s:='Select pe.id_producto,pro.descripcion as descripcion,pe.cantidad,pe.preciounit,(pe.cantidad*pe.preciounit) as Total'
  +' from pedido pe,producto pro where pe.id_mesa='+txt_idmesa.Text+' and pro.id_producto=pe.id_producto '
  +'Order by pro.descripcion Asc';
 ModuloBD.qSS_QDetalleMesa.Close;
 ModuloBD.qSS_QDetalleMesa.SQL.Clear;
 ModuloBD.qSS_QDetalleMesa.SQL.Add(s);
 ModuloBD.qSS_QDetalleMesa.Open;
end;

i:=0;
while not ModuloBD.qSS_QDetalleMesa.Eof do
begin
sg := TStringList.Create;
 with sg do
  begin
    Add(ModuloBD.qSS_QDetalleMesa.FieldByName('id_producto').AsString);
    Add(ModuloBD.qSS_QDetalleMesa.FieldByName('descripcion').AsString);
    Add(ModuloBD.qSS_QDetalleMesa.FieldByName('cantidad').AsString);
    Add(ModuloBD.qSS_QDetalleMesa.FieldByName('preciounit').AsString);
    Add(ModuloBD.qSS_QDetalleMesa.FieldByName('Total').AsString);
  end;
  VentaPedido.Rows[i]:=sg;
  VentaPedido.RowCount:=VentaPedido.RowCount+1;
  sg.free;
  i:=i+1;
  ModuloBD.qSS_QDetalleMesa.Next;
end;




PnlDetalle.BringToFront;
end;

procedure TFrmVentaFutura.FormActivate(Sender: TObject);
begin
  formatsettings.ShortDateFormat:='YYYY-MM-DD';
  Fdesde.Enabled:=False;
  FHasta.Enabled:=False;
  Chk_cuenta.Checked:=True;
end;

end.


