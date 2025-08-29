unit UFrmFiltroFacturaD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,shared,decgral, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroFacturaD = class(TForm)
    Button1: TButton;
    Panel3: TPanel;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Panel4: TPanel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    chk_general: TCheckBox;
    Panel5: TPanel;
    chk_proveedor: TCheckBox;
    Label7: TLabel;
    ProgressBar1: TProgressBar;
    Ayuda: TButton;
    Provee: TDBLookupComboBox;
    Dprovee: TDataSource;
    rb_creacion: TRadioButton;
    rb_factura: TRadioButton;
    grp_orden: TGroupBox;
    rb_orden1: TRadioButton;
    rb_orden2: TRadioButton;
    rb_orden3: TRadioButton;
    rb_orden4: TRadioButton;
    Panel6: TPanel;
    chk_clasificacion: TCheckBox;
    DS_clasificacion: TDataSource;
    cbx_clasificacion: TDBLookupComboBox;
    Panel7: TPanel;
    chkFechaVcmto: TCheckBox;
    Label3: TLabel;
    Label4: TLabel;
    QProvee: TADOQuery;
    QClasificacion: TADOQuery;
    Panel8: TPanel;
    chk_tipofactura: TCheckBox;
    rdb_factimp: TRadioButton;
    rdb_factexenta: TRadioButton;
    VcmtoDesde: TDateTimePicker;
    VcmtoHasta: TDateTimePicker;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure AyudaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_clasificacionClick(Sender: TObject);
    procedure chkFechaVcmtoClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure VcmtoHastaExit(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroFacturaD: TFrmFiltroFacturaD;
  d:integer;

implementation

uses UFrmRptFacturaD,UFrmAyuda,UFrmFirma, DmBD, FuncionesGenericasMethodo;


{$R *.DFM}

procedure TFrmFiltroFacturaD.Button1Click(Sender: TObject);
var

   check1, check2, FiltroFecha, FiltroProveedor, FiltroClasificacionCompra, estado, tipopago, orden, s, FiltroFechaVcmto, FiltroTipoFactura : string;

begin

   FrmRptFacturaD.ADOTable1.open;

   FiltroFecha               := '';
   FiltroProveedor           := '';
   FiltroClasificacionCompra := '';
   FiltroFechaVcmto          := '';

   FrmRptFacturaD.Fecha.Caption     := '';
   FrmRptFacturaD.cl_compra.caption := '';

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   if (chk_fecha.checked) then begin

      if   rb_factura.checked
      then FiltroFecha := ' and f.fecha>='''+DateToStr(desde.date)+''' and f.fecha<='''+DateToStr(hasta.date)+''' '
      else FiltroFecha := ' and f.fecha_sistema>='''+DateToStr(desde.date)+''' and f.fecha_sistema<='''+DateToStr(hasta.date)+''' ';

      FrmRptFacturaD.fecha.caption := 'Desde: '+FechaCh(desde.date)+' - Hasta: '+FechaCh(hasta.date);

   end;

   if   chk_proveedor.Checked
   then FiltroProveedor := ' and p.id_proveedor='+IntToStr(provee.KeyValue);

   if chk_clasificacion.Checked then begin

      if   cbx_clasificacion.Text = ''
      then FiltroClasificacionCompra := ''
      else begin

         FiltroClasificacionCompra := ' and f.id_clasificacioncompra = '+IntToStr(cbx_clasificacion.keyValue);

         FrmRptFacturaD.cl_compra.caption := 'CLASIFICACION DE LA COMPRA: '+cbx_clasificacion.Text;

      end;

   end;

   FiltroTipoFactura := '';

   if chk_tipofactura.Checked then begin

     if   rdb_factimp.Checked
     then FiltroTipoFactura := ' and f.EXENTA=0 '
     else FiltroTipoFactura := ' and f.EXENTA=1 '

   end;

   if chkFechaVcmto.Checked then begin

     FormatSettings.DateSeparator   := '-';
     FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

     FiltroFechaVcmto := ' and f.fecha_vencimiento >= '''+DateToStr(VcmtoDesde.DateTime)+''' and f.fecha_vencimiento <= '''+DateToStr(VcmtoHasta.DateTime)+''' ';

   end;

   orden := '';

   if   rb_orden1.Checked
   then orden := ' ORDER BY nfactura'
   else
   if   rb_orden2.Checked then orden := ' ORDER BY fecha,nfactura'
   else
   if   rb_orden3.Checked then orden := ' ORDER BY fecha_sistema,nfactura'
   else
   if   rb_orden4.Checked then orden := ' ORDER BY Proveedor,fecha,nfactura';

   FrmRptFacturaD.ADOQuery1.close;
   FrmRptFacturaD.ADOQuery1.SQL.Clear;
   

   s := 'SELECT p.Nombre Proveedor, p.rut, p.dv, f.id_factura, (f.total) as total_neto, (f.imp1) as Imp_1, (f.imp2) as Imp_2, f.recargo_monto, '
      + 'f.nfactura, f.id_mov, f.fecha, f.fecha_sistema, f.pagado, f.fecha_vencimiento, f.tipopago, df.id_articulo, a.nombre, '
      + 'df.cantidad, df.precio Unitario, (df.precio*df.cantidad) Neto, df.imp1, df.imp2, (df.precio*df.cantidad) + df.imp1 + df.imp2 Total, '
      + 'df.desc_monto as Descuento, df.recargo_monto as Recargo, c.ID_UNID_COMPRA, u.abrev, (df.fleteunit*df.cantidad) as total_flete_unitario, '
      + 'f.totalflete, (((df.fleteunit*df.cantidad)*19)/100) as IVAFLETE '
      + 'FROM factura f,detalle_factura df, articulo a, proveedor p, conversion_unid c, unidad u '
      + 'Where f.id_factura = df.id_factura and f.id_proveedor = p.id_proveedor and df.id_articulo = a.id_articulo '
      + 'and df.id_articulo = c.ID_ARTICULO and c.ID_UNID_COMPRA = u.ID_UNIDAD '
      + FiltroFecha
      + FiltroProveedor
      + FiltroClasificacionCompra
      + FiltroFechaVcmto
      + FiltroTipoFactura
      + ' UNION ALL '
      + 'SELECT p.Nombre Proveedor, p.rut, p.dv, f.id_factura, (f.total) as total_neto, (f.imp1) as Imp_1, (f.imp2) as Imp_2, f.recargo_monto, '
      + 'f.nfactura, f.id_mov, f.fecha, f.fecha_sistema, f.pagado, f.fecha_vencimiento, f.tipopago, df.id_articulo, a.nombre, '
      + 'df.cantidad, df.precio Unitario, (df.precio*df.cantidad) Neto, df.imp1, df.imp2, (df.precio*df.cantidad) + df.imp1 + df.imp2 Total, '
      + 'df.desc_monto as Descuento, df.recargo_monto as Recargo, c.ID_UNID_COMPRA, u.abrev, (df.fleteunit*df.cantidad) as total_flete_unitario, '
      + 'f.totalflete, (((df.fleteunit*df.cantidad)*19)/100) as IVAFLETE '
      + 'FROM facturahist f,detalle_facturahist df, articulo a, proveedor p, conversion_unid c, unidad u '
      + 'Where f.id_factura = df.id_factura and f.id_proveedor = p.id_proveedor and df.id_articulo = a.id_articulo '
      + 'and df.id_articulo = c.ID_ARTICULO and c.ID_UNID_COMPRA = u.ID_UNIDAD '
      + FiltroFecha
      + FiltroProveedor
      + FiltroClasificacionCompra
      + FiltroFechaVcmto
      + FiltroTipoFactura
      + orden;

   FrmRptFacturaD.ADOQuery1.SQL.Add(s);
   FrmRptFacturaD.ADOQuery1.open;

   if   not(FrmRptFacturaD.ADOQuery1.eof)
   then FrmRptFacturaD.QuickRep1.Preview
   else showmessage ('No hay Datos Disponibles!!!');

   FrmRptFacturaD.ADOQuery1.close;

   FrmRptFacturaD.ADOTable1.close;

   Button1.Visible := true;

   Button2.Visible := true;

   ProgressBar1.Position := 0;

end;

procedure TFrmFiltroFacturaD.Button2Click(Sender: TObject);
begin

  FrmRptFacturaD.ADOTable1.Close;
  Close;

end;

function buscarfac(id: integer):integer;
begin
end;

procedure TFrmFiltroFacturaD.FormActivate(Sender: TObject);
begin
    ProgressBar1.Position:=0;
    FrmRptFacturaD.ADOTable1.open;
    FormatSettings.ShortDateFormat:='DD/MM/YYYY';
end;

procedure TFrmFiltroFacturaD.AyudaClick(Sender: TObject);
begin

   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;

end;

procedure TFrmFiltroFacturaD.FormCreate(Sender: TObject);
begin

    desde.date:=date;
    hasta.date:=date;
    VcmtoDesde.DateTime:=Date;
    VcmtoHasta.DateTime:=Date;

end;

procedure TFrmFiltroFacturaD.chk_clasificacionClick(Sender: TObject);
begin

   if   chk_clasificacion.Checked
   then cbx_clasificacion.Enabled := true
   else cbx_clasificacion.Enabled := false

end;

procedure TFrmFiltroFacturaD.chk_proveedorClick(Sender: TObject);
begin

   if   chk_proveedor.Checked
   then Provee.Enabled := true
   else Provee.Enabled := false



end;

procedure TFrmFiltroFacturaD.chkFechaVcmtoClick(Sender: TObject);
begin

   if chkFechaVcmto.Checked then begin

      VcmtoDesde.Enabled := True;

      VcmtoHasta.Enabled := True;

   end
   else begin

      VcmtoDesde.Enabled := False;

      VcmtoHasta.Enabled := False;

   end;

end;

procedure TFrmFiltroFacturaD.hastaExit(Sender: TObject);
var

   fecha1,fecha2:string;
   dia1,dia2:TDateTime;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   Fecha1 := DateToStr(desde.DateTime);

   Fecha2 := DateToStr(hasta.DateTime);

   dia1 := EncodeDate(strtoint(copy(Fecha1,1,4)),
                      strtoint(copy(Fecha1,6,2)),
                      strtoint(copy(Fecha1,9,2)));

   dia2 := EncodeDate(strtoint(copy(Fecha2,1,4)),
                      strtoint(copy(Fecha2,6,2)),
                      strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin

      ShowMessage('La segunda fecha debe ser mayor que la primera');

      Hasta.SetFocus;

   end;

end;

procedure TFrmFiltroFacturaD.VcmtoHastaExit(Sender: TObject);
var

   fecha1,fecha2:string;
   dia1,dia2:TDateTime;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   Fecha1 := DateToStr(VcmtoDesde.DateTime);

   Fecha2 := DateToStr(VcmtoHasta.DateTime);

   dia1 := EncodeDate(strtoint(copy(Fecha1,1,4)),
                      strtoint(copy(Fecha1,6,2)),
                      strtoint(copy(Fecha1,9,2)));

   dia2 := EncodeDate(strtoint(copy(Fecha2,1,4)),
                      strtoint(copy(Fecha2,6,2)),
                      strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin

      ShowMessage('La segunda fecha debe ser mayor que la primera');

      Hasta.SetFocus;

   end;

end;

end.
