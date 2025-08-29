unit UFrmFiltroFacturaD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls, DBCtrls, Calendar,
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
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    Panel5: TPanel;
    CheckBox5: TCheckBox;
    Label7: TLabel;
    ProgressBar1: TProgressBar;
    Ayuda: TButton;
    Panel2: TPanel;
    CheckBox2: TCheckBox;
    Panel1: TPanel;
    CheckBox1: TCheckBox;
    ComboBox1: TComboBox;
    Provee: TDBLookupComboBox;
    Dprovee: TDataSource;
    ComboBox2: TComboBox;
    rb_creacion: TRadioButton;
    rb_factura: TRadioButton;
    GroupBox2: TGroupBox;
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
    VcmtoDesde: TDateTimePicker;
    VcmtoHasta: TDateTimePicker;
    QProvee: TADOQuery;
    QClasificacion: TADOQuery;
    qrc_RepDetFac: TQRCompositeReport;
    Panel8: TPanel;
    chk_tipofactura: TCheckBox;
    rdb_factimp: TRadioButton;
    rdb_factexenta: TRadioButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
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
    procedure RBHistoricosClick(Sender: TObject);
    procedure AyudaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_clasificacionClick(Sender: TObject);
    procedure chkFechaVcmtoClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure VcmtoHastaExit(Sender: TObject);
    procedure qrc_RepDetFacAddReports(Sender: TObject);
    procedure chk_tipofacturaClick(Sender: TObject);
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
  check1,check2,check3,check5,check6,estado,tipopago,orden: string;
  s:string;
  FiltroFechaVcmto:string;
  FiltroTipoFactura:string;
begin
    FrmRptFacturaD.ADOTable1.open;
    check1:='';
    check2:='';
    check3:='';
    check5:='';
    check6:='';
    estado:='';
    tipopago:='';
    FiltroFechaVcmto:='';
    FrmRptFacturaD.Fecha.Caption:='';
    FrmRptFacturaD.cl_compra.caption:='';
    if (checkbox3.checked=true) then
     begin
       If rb_factura.checked then
         check3:=' and f.fecha>='''+fechaBD(desde.date)+''' and f.fecha<='''+fechaBD(hasta.date)+''' '
       else
         check3:=' and f.fecha_sistema>='''+fechaBD(desde.date)+''' and f.fecha_sistema<='''+fechaBD(hasta.date)+''' ';

       FrmRptFacturaD.fecha.caption:='Desde: '+FechaCh(desde.date)+' - Hasta: '+FechaCh(hasta.date);
     end;
    if (checkbox5.checked=true) then
      begin
        check5:=' and p.id_proveedor='+IntToStr(provee.KeyValue);

      end;

    if (checkbox1.checked=true) and (ComboBox1.Text<> '') then
      begin
          if ComboBox1.Text='Pagadas' then
              Check1:=' and f.Pagado=1'
          else
              Check1:=' and f.Pagado=0';
      end;

    if ((checkbox2.checked=true) and (ComboBox2.Text<> '')) and (ComboBox1.Text='Pagadas') then
      begin
        if ComboBox2.Text='Administrativo' then
          Check1:=' and f.TipoPago=''A'' '
        else
          Check1:=' and f.TipoPago=''C'' ';
      end;

    if chk_clasificacion.Checked then begin
       if cbx_clasificacion.Text = '' then
          check6:=''
       else begin
          check6:=' and f.id_clasificacioncompra = '+IntToStr(cbx_clasificacion.keyValue);
          FrmRptFacturaD.cl_compra.caption:='CLASIFICACION DE LA COMPRA: '+cbx_clasificacion.Text;
       end;
    end;

    FiltroTipoFactura:='';
    if chk_tipofactura.Checked then begin
      if rdb_factimp.Checked then
         FiltroTipoFactura:=' and f.EXENTA=0 '
      else
         FiltroTipoFactura:=' and f.EXENTA=1 '
    end;


    if chkFechaVcmto.Checked then
         FiltroFechaVcmto:=' and f.fecha_vencimiento >= '''+fechaBD(VcmtoDesde.DateTime)+''' and f.fecha_vencimiento <= '''+FechaBD(VcmtoHasta.DateTime)+''' ';

      //-----orden----

    orden:='';
    If rb_orden1.Checked then orden:=' ORDER BY nfactura'
    else if rb_orden2.Checked then orden:=' ORDER BY fecha,nfactura'
    else if rb_orden3.Checked then orden:=' ORDER BY fecha_sistema,nfactura'
    else if rb_orden4.Checked then orden:=' ORDER BY Proveedor,fecha,nfactura';

    //--------------
    FrmRptFacturaD.ADOQuery1.close;
    FrmRptFacturaD.ADOQuery1.SQL.Clear;

    If (motorBD=BDMYSQL) then
      FrmRptFacturaD.ADOQuery1.SQL.Add('SELECT '
       +' p.Nombre Proveedor,p.rut,p.dv,f.id_factura, '
       +' (f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2,f.recargo_monto, '
       +' (f.nfactura+0) as nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.fecha_vencimiento,f.tipopago, '
       +' df.id_articulo, a.nombre, df.cantidad, df.precio Unitario, (df.precio*df.cantidad) Neto, df.imp1, df.imp2, '
       +' (df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento, df.recargo_monto as Recargo, '
       +' c.ID_UNID_COMPRA, u.abrev, (df.fleteunit*df.cantidad) as total_flete_unitario, f.totalflete, '
       +' (((df.fleteunit*df.cantidad)*19)/100) as IVAFLETE '
       +' FROM factura f,detalle_factura df, articulo a, proveedor p, conversion_unid c, unidad u '
       +' Where f.id_factura=df.id_factura and f.id_proveedor=p.id_proveedor and df.id_articulo=a.id_articulo '
       +' and df.id_articulo=c.ID_ARTICULO and c.ID_UNID_COMPRA=u.ID_UNIDAD '
       + check1 + check2 + check3 + check5 + check6
       + FiltroFechaVcmto
       + FiltroTipoFactura
       +' UNION ALL '
       +' SELECT '
       +' p.Nombre Proveedor,p.rut,p.dv,f.id_factura, '
       +' (f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2,f.recargo_monto, '
       +' (f.nfactura+0) as nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.fecha_vencimiento,f.tipopago, '
       +' df.id_articulo, a.nombre, df.cantidad, df.precio Unitario, (df.precio*df.cantidad) Neto, df.imp1, df.imp2, '
       +' (df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento, df.recargo_monto as Recargo, '
       +' c.ID_UNID_COMPRA, u.abrev, (df.fleteunit*df.cantidad) as total_flete_unitario, f.totalflete, '
       +' (((df.fleteunit*df.cantidad)*19)/100) as IVAFLETE '
       +' FROM facturahist f,detalle_facturahist df, articulo a, proveedor p, conversion_unid c, unidad u '
       +' Where f.id_factura=df.id_factura and f.id_proveedor=p.id_proveedor and df.id_articulo=a.id_articulo '
       +' and df.id_articulo=c.ID_ARTICULO and c.ID_UNID_COMPRA=u.ID_UNIDAD '
       + check1 + check2 + check3 + check5 + check6
       + FiltroFechaVcmto
       + FiltroTipoFactura
       + orden);

    s:=FrmRptFacturaD.ADOQuery1.SQL.Text;

    FrmRptFacturaD.ADOQuery1.open;
    if (not FrmRptFacturaD.ADOQuery1.eof)then begin
       qrc_RepDetFac.Preview;
      //showreport(FrmRptFacturaD.quickrep1);
    end
    else
      showmessage ('No hay Datos Disponibles!!!');

    FrmRptFacturaD.ADOQuery1.close;
    FrmRptFacturaD.ADOTable1.close;
    Button1.Visible:=true;
    Button2.Visible:=true;
    ProgressBar1.Position:=0;
end;

procedure TFrmFiltroFacturaD.Button2Click(Sender: TObject);
begin
  FrmRptFacturaD.ADOTable1.Close;
  Close;
end;

procedure TFrmFiltroFacturaD.checkbox1Click(Sender: TObject);
begin
  if d=0 then
    checkbox4.checked:=false;
end;

procedure TFrmFiltroFacturaD.checkbox3Click(Sender: TObject);
begin
    if d=0 then
     begin
        if checkbox3.checked=true then
          begin
             desde.enabled:=true;
             hasta.enabled:=true;
          end
        else
          begin
             desde.enabled:=false;
             hasta.enabled:=false;
          end;
        checkbox4.checked:=false;
     end;
end;

procedure TFrmFiltroFacturaD.checkbox4Click(Sender: TObject);
begin
  if d=4 then
   begin
    desde.enabled:=false;
    hasta.enabled:=false;
    checkbox3.checked:=false;
    checkbox5.checked:=false;
   end;
end;

procedure TFrmFiltroFacturaD.CheckBox5Click(Sender: TObject);
begin
  if d=0 then
   begin
      if checkbox5.checked=true then
        provee.Enabled:=true
      else
        provee.Enabled:=false;
      checkbox4.checked:=false;
   end;
end;

function buscarfac(id: integer):integer;
begin
end;

procedure TFrmFiltroFacturaD.FormActivate(Sender: TObject);
begin
    d:=4;
    ProgressBar1.Position:=0;
    FrmRptFacturaD.ADOTable1.open;
    FormatSettings.ShortDateFormat:='DD/MM/YYYY';
end;

procedure TFrmFiltroFacturaD.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  d:=4;
end;

procedure TFrmFiltroFacturaD.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  d:=0;
end;

procedure TFrmFiltroFacturaD.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  d:=0;
end;

procedure TFrmFiltroFacturaD.CheckBox5MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  d:=0;
end;

procedure TFrmFiltroFacturaD.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  d:=0;
end;

procedure TFrmFiltroFacturaD.RBHistoricosClick(Sender: TObject);
begin

    FrmRptFacturaD.ADOQuery1.SQL.Clear;
    FrmRptFacturaD.ADOQuery1.SQL.Add(lowercase('Select * From FacturaHist F,  Proveedor P ,  Detalle_facturaHist D ,Articulo A '
                                 +' Where ( P.id_proveedor = F.id_proveedor )'
                                 +' and ( D.Id_Factura = F.Id_Factura )'
                                 +' and  ( A.Id_articulo = D.Id_articulo )'
                                 +'Order By p.id_proveedor,f.id_factura'));
    FrmRptFacturaD.ADOQuery1.open;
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
     if chk_clasificacion.Checked then
        cbx_clasificacion.Enabled:=true
     else
        cbx_clasificacion.Enabled:=false
end;

procedure TFrmFiltroFacturaD.chk_tipofacturaClick(Sender: TObject);
begin
  if chk_tipofactura.Checked then

end;

procedure TFrmFiltroFacturaD.chkFechaVcmtoClick(Sender: TObject);
begin
  if chkFechaVcmto.Checked then begin
      VcmtoDesde.Enabled:=True;
      VcmtoHasta.Enabled:=True;
  end
  else begin
      VcmtoDesde.Enabled:=False;
      VcmtoHasta.Enabled:=False;
  end;
end;

procedure TFrmFiltroFacturaD.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       ShowMessage('La segunda fecha debe ser mayor que la primera');
       Hasta.SetFocus;
   end;
end;

procedure TFrmFiltroFacturaD.qrc_RepDetFacAddReports(Sender: TObject);
begin
  qrc_RepDetFac.Reports.add(FrmRptFacturaD.quickrep1);
  qrc_RepDetFac.Reports.add(FrmRptFacturaD.HojaFactura);

end;

procedure TFrmFiltroFacturaD.VcmtoHastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(VcmtoDesde.DateTime);
   Fecha2:=DateToStr(VcmtoHasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       ShowMessage('La segunda fecha debe ser mayor que la primera');
       Hasta.SetFocus;
   end;
end;

end.
