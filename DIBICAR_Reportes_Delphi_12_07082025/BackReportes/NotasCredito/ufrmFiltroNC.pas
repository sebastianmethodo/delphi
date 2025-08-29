unit ufrmFiltroNC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Db, DBCtrls, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroNotaCredito = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    cbx_Desde: TDateTimePicker;
    cbx_Hasta: TDateTimePicker;
    chk_Fecha: TCheckBox;
    btn_Aceptar: TButton;
    btn_Salir: TButton;
    aaa: TGroupBox;
    chk_Proveedor: TCheckBox;
    cbx_proveedor: TDBLookupComboBox;
    DataSource1: TDataSource;
    GroupBox2: TGroupBox;
    chk_articulo: TCheckBox;
    cbx_Articulo: TDBLookupComboBox;
    DataSource2: TDataSource;
    qSS_Proveedor: TADOQuery;
    qSS_Articulo: TADOQuery;
    procedure btn_SalirClick(Sender: TObject);
    procedure btn_AceptarClick(Sender: TObject);
    procedure chk_ProveedorClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chk_FechaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroNotaCredito: TFrmFiltroNotaCredito;

implementation

uses ufrmRptNc,shared, DmBD,UFrmFirma;


{$R *.DFM}

procedure TFrmFiltroNotaCredito.btn_SalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmFiltroNotaCredito.btn_AceptarClick(Sender: TObject);
var
   s, FiltroFecha, FiltroProveedor : string;
begin
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   FrmRptNotaCredito.Filtro1.Caption:='';
   FrmRptNotaCredito.Filtro2.Caption:='';

   FiltroFecha := '';
   FiltroProveedor := '';

   If   chk_fecha.Checked
   then begin

      FiltroFecha:=' AND n.nc_fecha between '''+DateToStr(cbx_desde.date)+''' AND '''+DateToStr(cbx_hasta.date)+'''';

      FormatSettings.ShortDateFormat:='dd-mm-yyyy';
      FrmRptNotaCredito.Filtro1.Caption:='Fecha desde el '+DateToStr(cbx_desde.DateTime)+'  hasta el '+DateToStr(cbx_hasta.DateTime);

   end;

   If   chk_proveedor.Checked
   then begin

      FrmRptNotaCredito.Filtro2.Caption:='Proveedor: '+cbx_proveedor.Text;
      FiltroProveedor:=' AND n.id_proveedor = '+ IntToStr(cbx_proveedor.KeyValue);

   end;

   {
     se agrega el numero de folio a la query, q corresponde al campo FOLIO_NOTA_CREDITO
     24/05/2022

     se agrega el tipo_registro 95
     04/07/2022
   }
   s := 'select n.id_notacredito, n.id_proveedor, p.nombre as NombreProv, n.nc_ndocto, n.nc_fecha, d.id_articulo, '
       +'d.dnc_preciounit, (d.dnc_cantidad * cu.invxcompra) as cantidad, a.nombre, u.abrev, n.FOLIO_NOTA_CREDITO, '
       +'a.IMPUESTO1, a.IMPUESTO2 '
       +'from nota_credito n, detalle_nc d, articulo a, proveedor p, conversion_unid cu, unidad u, factura f '
       +'where n.id_notacredito=d.id_notacredito and '
       +'a.id_articulo=d.id_articulo and d.id_articulo=cu.id_articulo and '
       +'cu.id_unid_inventario=u.id_unidad and '
       +'n.id_proveedor=p.id_proveedor '
       +'and n.ID_FACTURA=f.ID_FACTURA and f.EXENTA <> 1 and (n.nc_clase=5 or n.nc_clase=6 or nc_clase=95) '
       +FiltroFecha
       +FiltroProveedor
       +' UNION ALL '
       +'select n.id_notacredito, n.id_proveedor, p.nombre as NombreProv, n.nc_ndocto, n.nc_fecha, '
       +'d.id_articulo,d.dnc_preciounit, (d.dnc_cantidad * cu.invxcompra) as cantidad, a.nombre, u.abrev, n.FOLIO_NOTA_CREDITO, '
       +'a.IMPUESTO1, a.IMPUESTO2 '
       +'from nota_credito_hist n, detalle_nc_hist d, articulo a, proveedor p, conversion_unid cu, unidad u, facturahist f '
       +'where n.id_notacredito=d.id_notacredito and '
       +'a.id_articulo=d.id_articulo and d.id_articulo=cu.id_articulo and '
       +'cu.id_unid_inventario=u.id_unidad and '
       +'n.id_proveedor=p.id_proveedor '
       +'and n.ID_FACTURA=f.ID_FACTURA and f.EXENTA <> 1 and (n.nc_clase=5 or n.nc_clase=6 or nc_clase=95) '
       +FiltroFecha
       +FiltroProveedor
       +' UNION ALL '
       +'select n.id_notacredito, n.id_proveedor, p.nombre as NombreProv, n.nc_ndocto, n.nc_fecha, d.id_articulo,'
       +'d.dnc_preciounit, (d.dnc_cantidad * cu.invxcompra) as cantidad, a.nombre, u.abrev, n.FOLIO_NOTA_CREDITO,'
       +'0 as IMPUESTO1, 0 as IMPUESTO2 '
       +'from nota_credito n, detalle_nc d, articulo a, proveedor p, conversion_unid cu, unidad u, factura f '
       +'where n.id_notacredito=d.id_notacredito and a.id_articulo=d.id_articulo and d.id_articulo=cu.id_articulo '
       +'and cu.id_unid_inventario=u.id_unidad and n.ID_FACTURA=f.ID_FACTURA and f.EXENTA = 1 '
       +'and n.id_proveedor=p.id_proveedor and (n.nc_clase=5 or n.nc_clase=6 or nc_clase=95) '
       +FiltroFecha
       +FiltroProveedor
       +' UNION ALL '
       +'select n.id_notacredito, n.id_proveedor, p.nombre as NombreProv, n.nc_ndocto, n.nc_fecha, d.id_articulo,'
       +'d.dnc_preciounit, (d.dnc_cantidad * cu.invxcompra) as cantidad, a.nombre, u.abrev, n.FOLIO_NOTA_CREDITO,'
       +'0 as IMPUESTO1, 0 as IMPUESTO2 '
       +'from nota_credito_hist n, detalle_nc_hist d, articulo a, proveedor p, conversion_unid cu, unidad u, facturahist f '
       +'where n.id_notacredito=d.id_notacredito and a.id_articulo=d.id_articulo and d.id_articulo=cu.id_articulo '
       +'and cu.id_unid_inventario=u.id_unidad and n.ID_FACTURA=f.ID_FACTURA and f.EXENTA = 1 '
       +'and n.id_proveedor=p.id_proveedor and (n.nc_clase=5 or n.nc_clase=6 or nc_clase=95) '
       +FiltroFecha
       +FiltroProveedor;

   FrmRptNotaCredito.ADOQuery1.SQL.clear;
   FrmRptNotaCredito.ADOQuery1.SQL.add(s);
   FrmRptNotaCredito.ADOQuery1.open;

   if   FrmRptNotaCredito.ADOQuery1.Eof
   then ShowMessage('No existen datos disponibles')
   else FrmRptNotaCredito.RPT1.Preview;

end;

procedure TFrmFiltroNotaCredito.chk_ProveedorClick(Sender: TObject);
begin
  If chk_Proveedor.Checked then begin
    cbx_proveedor.Enabled:=true;
  end else
    cbx_proveedor.Enabled:=false;
end;

procedure TFrmFiltroNotaCredito.FormShow(Sender: TObject);
begin
  cbx_proveedor.Enabled:=false;
  cbx_desde.Enabled:=false;
  cbx_hasta.Enabled:=false;

end;

procedure TFrmFiltroNotaCredito.chk_FechaClick(Sender: TObject);
begin
  If chk_fecha.Checked then begin
    cbx_desde.Enabled:=true;
    cbx_hasta.Enabled:=true;
  end else begin
    cbx_desde.Enabled:=false;
    cbx_hasta.Enabled:=false;
  end;
end;

procedure TFrmFiltroNotaCredito.FormCreate(Sender: TObject);
begin
  cbx_desde.DateTime:=date;
  cbx_hasta.datetime:=date;
end;

end.
