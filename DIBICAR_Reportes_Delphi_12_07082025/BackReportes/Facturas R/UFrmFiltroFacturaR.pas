unit UFrmFiltroFacturaR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls, decgral, shared, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroFacturaR = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel5: TPanel;
    chk_proveedor: TCheckBox;
    Label7: TLabel;
    ProgressBar1: TProgressBar;
    Panel1: TPanel;
    Panel2: TPanel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    Dprov: TDataSource;
    Provee: TDBLookupComboBox;
    rb_factura: TRadioButton;
    rb_creacion: TRadioButton;
    Panel4: TPanel;
    chk_general: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Ayuda: TButton;
    Panel6: TPanel;
    chk_clasificacion: TCheckBox;
    Cbx_Clasificacion: TDBLookupComboBox;
    DS_clasificacion: TDataSource;
    Panel7: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    chkFechaVcmto: TCheckBox;
    Qprov: TADOQuery;
    QClasificacion: TADOQuery;
    Panel8: TPanel;
    chk_tipofactura: TCheckBox;
    rdb_factimp: TRadioButton;
    rdb_factexenta: TRadioButton;
    VcmtoDesde: TDateTimePicker;
    VcmtoHasta: TDateTimePicker;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure AyudaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_clasificacionClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure VcmtoHastaExit(Sender: TObject);
    procedure chkFechaVcmtoClick(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_generalClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroFacturaR: TFrmFiltroFacturaR;
  d: Integer;

implementation

uses UFrmRptFacturaR, UFrmAyuda, DmBD, UFrmFirma, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmFiltroFacturaR.Button1Click(Sender: TObject);
var

   check1, check2, FiltroFecha, FiltroProveedor, estado, tipopago, FiltroClasificacionCompra, s,
   FiltroFechaVcmto, FiltroTipoFactura : string;

begin

   FrmRptFacturaR.ADOTable1.open;

   FiltroFecha                      := '';
   FiltroProveedor                  := '';
   FiltroClasificacionCompra        := '';
   FrmRptFacturaR.Fecha.Caption     := '';
   FrmRptFacturaR.cl_compra.Caption := '';

   FiltroFechaVcmto := '';

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   if (chk_fecha.checked = true) then begin

      if   rb_factura.checked
      then FiltroFecha := ' and f.fecha>=''' + DateToStr(Desde.date) + ''' and f.fecha<=''' + DateToStr(hasta.date) + ''' '
      else FiltroFecha := ' and f.fecha_sistema>=''' + DateToStr(Desde.date) + ''' and f.fecha_sistema<=''' + DateToStr(hasta.date) + ''' ';

      FrmRptFacturaR.Fecha.Caption := 'Desde: ' + FechaCh(Desde.date) + ' - Hasta: ' + FechaCh(hasta.date);

   end;

   if   (chk_proveedor.checked) and (Provee.Text <> '')
   then FiltroProveedor := ' and p.id_proveedor=' + IntToStr(Provee.KeyValue);

   if chk_clasificacion.checked then begin

      if   Cbx_Clasificacion.Text = ''
      then FiltroClasificacionCompra := ''
      else begin

         FiltroClasificacionCompra := ' and f.id_clasificacioncompra=' + IntToStr(Cbx_Clasificacion.KeyValue);

         FrmRptFacturaR.cl_compra.Caption := 'CLASIFICACION DE LA COMPRA: ' + Cbx_Clasificacion.Text;

      end;

   end;

   if chkFechaVcmto.checked then begin

      FormatSettings.DateSeparator   := '-';
      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      FiltroFechaVcmto := ' and f.fecha_vencimiento >= ''' + DateToStr(VcmtoDesde.DateTime) + ''' and f.fecha_vencimiento <= ''' + DateToStr(VcmtoHasta.DateTime) + ''' ';

   end;


   FiltroTipoFactura := '';

   if chk_tipofactura.Checked then begin

      if   rdb_factimp.Checked
      then FiltroTipoFactura:=' and f.EXENTA=0 '
      else FiltroTipoFactura:=' and f.EXENTA=1 '

   end;

   if chk_general.Checked then begin

      FiltroFecha := '';

      FrmRptFacturaR.Fecha.Caption := 'TODOS';

   end;

   FrmRptFacturaR.ADOQuery1.close;

   FrmRptFacturaR.ADOQuery1.sql.clear;

   s := 'select p.id_proveedor, p.nombre, f.id_factura, f.nfactura, f.fecha, f.fecha_vencimiento, p.rut, p.dv, f.total, '
      + 'f.imp1, f.imp2, f.pagado, f.tipopago, f.totalflete '
      + 'from factura f, proveedor p where p.id_proveedor = f.id_proveedor '
      + FiltroFecha
      + FiltroProveedor
      + FiltroClasificacionCompra
      + FiltroTipoFactura
      + ' UNION ALL '
      + 'select p.id_proveedor, p.nombre, f.id_factura, f.nfactura, f.fecha, f.fecha_vencimiento, p.rut, p.dv, f.total, '
      + 'f.imp1, f.imp2, f.pagado, f.tipopago, f.totalflete '
      + 'from facturahist f, proveedor p where p.id_proveedor = f.id_proveedor '
      + FiltroFecha
      + FiltroProveedor
      + FiltroClasificacionCompra
      + FiltroFechaVcmto
      + FiltroTipoFactura
      + ' order by id_factura';

   FrmRptFacturaR.ADOQuery1.sql.Add(s);

   FrmRptFacturaR.ADOQuery1.open;

   if   not(FrmRptFacturaR.ADOQuery1.eof)
   then FrmRptFacturaR.QuickRep1.Preview
   else showmessage('No hay Datos Disponibles!!!');

   FrmRptFacturaR.ADOQuery1.close;

   FrmRptFacturaR.ADOTable1.close;

   Button1.Visible := true;

   Button2.Visible := true;

   ProgressBar1.Position := 0;

end;

procedure TFrmFiltroFacturaR.Button2Click(Sender: TObject);
begin

  if IsForm('TFrmRptFacturaR') then begin

     FreeAndNil(FrmRptFacturaR.QuickRep1);
     FreeAndNil(FrmRptFacturaR.HojaFactura);
     FreeAndNil(FrmRptFacturaR);

  end;

  close;

end;

procedure TFrmFiltroFacturaR.AyudaClick(Sender: TObject);
begin

   try

      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;

   finally

      FrmAyuda.Free;

   end;

end;

procedure TFrmFiltroFacturaR.FormClose(Sender: TObject; var Action: TCloseAction);
begin

   if IsForm('TFrmRptFacturaR') then begin

      FreeAndNil(FrmRptFacturaR.QuickRep1);
      FreeAndNil(FrmRptFacturaR.HojaFactura);
      FreeAndNil(FrmRptFacturaR);

   end;

end;

procedure TFrmFiltroFacturaR.FormCreate(Sender: TObject);
begin

   Desde.date := date;
   hasta.date := date;

   VcmtoDesde.DateTime := date;
   VcmtoHasta.DateTime := date;

end;

procedure TFrmFiltroFacturaR.chk_clasificacionClick(Sender: TObject);
begin

   if   chk_clasificacion.checked
   then Cbx_Clasificacion.Enabled := true
   else Cbx_Clasificacion.Enabled := false

end;

procedure TFrmFiltroFacturaR.chk_generalClick(Sender: TObject);
begin

   if   chk_general.Checked
   then chk_fecha.Checked := False
   else chk_fecha.Checked := True;

end;

procedure TFrmFiltroFacturaR.chk_proveedorClick(Sender: TObject);
begin

   if   chk_proveedor.Checked
   then Provee.Enabled := True
   else Provee.Enabled := False;

end;

procedure TFrmFiltroFacturaR.hastaExit(Sender: TObject);
var

  fecha1, fecha2: string;
  dia1, dia2: TDateTime;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   fecha1 := DateToStr(Desde.DateTime);

   fecha2 := DateToStr(hasta.DateTime);

   dia1   := EncodeDate(strtoint(copy(fecha1, 1, 4)),
                        strtoint(copy(fecha1, 6, 2)),
                        strtoint(copy(fecha1, 9, 2)));

   dia2   := EncodeDate(strtoint(copy(fecha2, 1, 4)),
                        strtoint(copy(fecha2, 6, 2)),
                        strtoint(copy(fecha2, 9, 2)));

   if dia2 < dia1 then begin

      showmessage('La segunda fecha debe ser mayor que la primera');

      hasta.SetFocus;

   end;

end;

procedure TFrmFiltroFacturaR.VcmtoHastaExit(Sender: TObject);
var

   fecha1, fecha2: string;
   dia1, dia2: TDateTime;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   fecha1 := DateToStr(VcmtoDesde.DateTime);

   fecha2 := DateToStr(VcmtoHasta.DateTime);

   dia1   := EncodeDate(strtoint(copy(fecha1, 1, 4)),
                        strtoint(copy(fecha1, 6, 2)),
                        strtoint(copy(fecha1, 9, 2)));

   dia2   := EncodeDate(strtoint(copy(fecha2, 1, 4)),
                        strtoint(copy(fecha2, 6, 2)),
                        strtoint(copy(fecha2, 9, 2)));

   if dia2 < dia1 then begin

      showmessage('La segunda fecha debe ser mayor que la primera');

      hasta.SetFocus;

   end;

end;

procedure TFrmFiltroFacturaR.chkFechaVcmtoClick(Sender: TObject);
begin

   if chkFechaVcmto.checked then begin

      VcmtoDesde.Enabled := true;
      VcmtoHasta.Enabled := true;

   end
   else begin

      VcmtoDesde.Enabled := false;
      VcmtoHasta.Enabled := false;

   end;

end;

end.
