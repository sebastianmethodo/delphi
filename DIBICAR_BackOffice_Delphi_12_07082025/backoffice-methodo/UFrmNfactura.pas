unit UFrmNfactura;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, Grids, DBGrids, ExtCtrls, ComCtrls, shared, math,
  DBCtrls, Buttons, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmNfactura = class(TForm)
    DBOrden: TDBGrid;
    DOrden: TDataSource;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Factura: TEdit;
    Marca: TEdit;
    BCancelar: TcxButton;
    Etotal: TEdit;
    NuevaFactura: TcxButton;
    STInformacion: TStatusBar;
    Label3: TLabel;
    Button1: TcxButton;
    Label4: TLabel;
    lbl_Total: TLabel;
    DSProv: TDataSource;
    rb_nguia: TRadioButton;
    rb_prov: TRadioButton;
    rb_fecha: TRadioButton;
    rb_orden: TRadioButton;
    DataSource1: TDataSource;
    Label1: TLabel;
    cbx_Prov: TDBLookupComboBox;
    Label5: TLabel;
    Label6: TLabel;
    Fecha_Factura: TDateTimePicker;
    Fecha_Vcmto: TDateTimePicker;
    chk_Prov: TCheckBox;
    Label21: TLabel;
    cbx_clasificacion: TDBLookupComboBox;
    Buscar: TLabel;
    EBus: TEdit;
    GroupBox2: TGroupBox;
    qSS_QOrden: TADOQuery;
    qSS_Qsel: TADOQuery;
    qSS_Modguia: TADOQuery;
    qSS_Calcula: TADOQuery;
    qSS_NFactura: TADOQuery;
    qSS_Q_Clasificacion: TADOQuery;
    qSS_QProveedor: TADOQuery;
    qSS_QOrdenid_guia: TAutoIncField;
    qSS_QOrdennguia: TWideStringField;
    qSS_QOrdennombre: TWideStringField;
    qSS_QOrdenrut: TIntegerField;
    qSS_QOrdenfecha: TDateField;
    qSS_QOrdensuma: TFloatField;
    qSS_QOrdenid_proveedor: TAutoIncField;
    qSS_Qiva: TADOQuery;
    procedure FormActivate(Sender: TObject);
    procedure BCancelarClick(Sender: TObject);

    procedure EBusExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FacturaExit(Sender: TObject);
    procedure NuevaFacturaClick(Sender: TObject);
    procedure DBOrdenCellClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure chk_ProvClick(Sender: TObject);
    procedure cbx_ProvCloseUp(Sender: TObject);
    procedure rb_nguiaClick(Sender: TObject);
    procedure rb_provClick(Sender: TObject);
    procedure rb_fechaClick(Sender: TObject);
    procedure rb_ordenClick(Sender: TObject);
    procedure cbx_ProvKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EBusChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure ActualizarGrilla();
  public
    { Public declarations }
    function LogFactura(squery, detalle: string): Boolean;

  end;

var
  FrmNfactura: TFrmNfactura;

implementation

uses UFrmMFactura, main, UFrmRptFactGuia, DmBD, UFrmAyuda;

{$R *.DFM}

procedure TFrmNfactura.FormActivate(Sender: TObject);
begin
  Marca.Text := '1';
  Factura.Enabled := true;
  ActualizarGrilla();
  Etotal.Text := '0';

end;

procedure TFrmNfactura.BCancelarClick(Sender: TObject);
var
  s, coma: string;
begin

   s := 'select g.id_guia,g.nguia,p.nombre,p.rut,g.fecha,o.id_orden,ROUND(sum(dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto) +'
      + 'sum((dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto)  * (a.impuesto1 / 100)) + '
      + 'sum((dg.precio2 * dg.cantidad2 - dg.desc_monto) * (a.impuesto2 / 100)),0) as suma, o.norden,o.estado, p.id_proveedor '
      + 'from detalle_guia dg, guia g, articulo a, proveedor p, orden o '
      + 'where (g.id_factura = -1 or  g.id_factura is null) and dg.id_articulo = a.id_articulo '
      + 'and g.id_orden=o.id_orden and g.estado <> ''R'' and g.id_proveedor = p.id_proveedor '
      + 'and g.id_guia = dg.id_guia '
      + 'group by g.id_guia,g.nguia,p.nombre,p.rut,g.fecha,o.id_orden, o.norden,o.estado,p.id_proveedor '
      + 'order by g.nguia';

   modalresult := 1;

   qSS_QOrden.sql.Clear;
   qSS_QOrden.sql.Add(s);
   qSS_QOrden.open;

   frmMFactura.qSS_QOrden.close;
   frmMFactura.qSS_QOrden.open;

   Factura.Clear;

   qSS_QOrden.close;
   qSS_Qsel.close;
   qSS_NFactura.close;
   qSS_Calcula.close;
   qSS_Modguia.close;

end;

procedure TFrmNfactura.EBusExit(Sender: TObject);
var
  coma: string;
  i, Code: Integer;
begin

   if trim(EBus.Text) = '' then begin

      EBus.Text := '';
      qSS_QOrden.Filter := '';
      Exit;

   end;

   coma := char(39);
   Val(EBus.Text, i, Code);

   if Code = 0 then begin

      if (i < 0) and (EBus.Text <> '') then begin

         ShowMessage('Ingrese Números Mayores que Cero');

         EBus.Text := '';
         qSS_QOrden.Filter := '';

         Exit;

      end
      else
      if (i >= 0) and (EBus.Text <> '') then begin

         qSS_QOrden.Filter := 'NGuia =' + coma + EBus.Text + coma;

         if qSS_QOrden.RecordCount <= 0 then begin

            ShowMessage('No existe esa Guía');

            EBus.Text := '';
            qSS_QOrden.Filter := '';
            Exit;

         end;

      end;

   end
   else
   if (Code <> 0) and (EBus.Text <> '') then begin

      ShowMessage('Ingrese Sólo Números');
      EBus.Clear;
      EBus.SetFocus;

   end;

end;

function TFrmNfactura.LogFactura(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogFACTURACONGUIA.txt';
  AssignFile(ArchLog, NombreLog);
{$I-}
  append(ArchLog);
{$I+}
  if IOResult <> 0 then
    Rewrite(ArchLog);

  Writeln(ArchLog, DateToStr(Date) + ' - ' + TimeToStr(time));
  Writeln(ArchLog, detalle);

  Writeln(ArchLog, squery);

  Writeln(ArchLog,
    '--------------------------------------------------------------------------------------');
  CloseFile(ArchLog);

end;

procedure TFrmNfactura.Button1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmAyuda, FrmAyuda);
   FrmAyuda.ShowModal;
   FrmAyuda.Destroy;

end;

procedure TFrmNfactura.FacturaExit(Sender: TObject);
var
  i, Code: Integer;
begin

   Val(Factura.Text, i, Code);

   if Code <> 0 then begin

      ShowMessage('Ingrese sólo Números');
      Factura.Text := '';
      Factura.SetFocus;

   end;

end;

procedure TFrmNfactura.NuevaFacturaClick(Sender: TObject);
var

   squery, coma, idprov, nombreprov, id_operador, s, descuento_monto, recargo_monto, id_clasificacion,
   Id_FacturaTxt, iva, dfechavenc : string;

   i, j, id_factura, idf1, idf2, Code, id_turno, Max : integer;

   total, imp1, imp2, aux_cant, aux_prec, aux_imp1, aux_imp2, SubTotal, imp1x, imp2x, descuento, recargo, fleteu,
   fletet, valor_iva : real;

   sqlOK, Distinto: Boolean;

   IdProveedor: array [0 .. 100] of string;

   lafecha: tdatetime;

   Bookmark: TBookmark;

begin

   if DBOrden.SelectedRows.Count < 1 then begin

      ShowMessage('DEBE SELECCIONAR GUIAS PARA ASOCIAR A LA FACTURA');
      Exit;

   end;

   for i := 0 to DBOrden.SelectedRows.Count - 1 do begin

      qSS_QOrden.GotoBookmark(DBOrden.SelectedRows.Items[i]);
      IdProveedor[i] := DBOrden.Fields[5].AsString;

   end;

   Max := i;
   Distinto := False;

   for i := 0 to Max do

   For j := i + 1 to Max do

   if   (IdProveedor[i] <> IdProveedor[j]) and (IdProveedor[j] <> '')
   then Distinto := true;

   if Distinto then begin

      ShowMessage('Imposible asociar la factura, ya que existen distintos Proveedores');
      Exit;

   end;

   if cbx_clasificacion.Text = '' then begin

      ShowMessage('Debe seleccionar la Clasificación de la Compra');
      cbx_clasificacion.SetFocus;
      Exit;

   end;

   if   cbx_clasificacion.Text <> ''
   then id_clasificacion := IntToStr(cbx_clasificacion.keyValue)
   else id_clasificacion := '0';

   coma := char(39);
   STInformacion.SimpleText := '';
   i := 0;

   while i < 1 do begin

      Factura.Text := InputBox('Factura', 'Ingrese Número de Factura :', '');
      Val(Factura.Text, i, Code);

      if Factura.Text <> '' then begin

         if   i < 1
         then ShowMessage('Ingrese Números Mayores que Cero');

      end
      else begin

         i := 1;
         Exit;

      end;

   end;

   if   Factura.Text = ''
   then Exit;

   qSS_Qsel.sql.Clear;
   qSS_Qsel.sql.Add('Select * from factura  where nfactura = ''' + Factura.Text + ''' and id_proveedor = ' + qSS_QOrdenid_proveedor.AsString);
   qSS_Qsel.open;

   if qSS_Qsel.RecordCount > 0 then begin

      ShowMessage('Numero de factura no valido');
      Exit;

   end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into factura (Nfactura,id_proveedor,fecha,fecha_guia,fecha_sistema,'
          +'fecha_vencimiento,id_clasificacioncompra,reduce_imp,observacion,exenta) values('
          +quotedstr(Factura.Text)+','
          +qSS_QOrdenid_proveedor.AsString+','
          +quotedstr(DateToStr(Fecha_Factura.Date))+','
          +quotedstr(DateToStr(qSS_QOrdenfecha.AsDateTime))+','
          +quotedstr(DateToStr(Date))+','
          +quotedstr(DateToStr(Fecha_Vcmto.Date))+','
          +id_clasificacion+','
          +'0'+ ',''CON GUIA'',0)';

      if not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'ingreso factura'))
      then Exit;

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_FACTURA'))
      then Exit;

      Id_FacturaTxt := ModuloBD.qSS.FieldByName('ultimo').AsString;

      Marca.Text := '2';
      Factura.Enabled := False;
      total := 0;
      imp1  := 0;
      imp2  := 0;

      for i := 0 to DBOrden.SelectedRows.Count - 1 do begin

         qSS_QOrden.GotoBookmark(DBOrden.SelectedRows.Items[i]);

         ModuloBD.qSS_Q1.sql.Clear;
         ModuloBD.qSS_Q1.sql.Add('SELECT g.id_articulo,g.cantidad2,g.precio2,g.desc_monto,g.recargo_monto,g.fleteunit, '
                               + 'a.impuesto1,a.impuesto2 FROM detalle_guia g, articulo a '
                               + 'WHERE id_guia=' + qSS_QOrdenid_guia.AsString + ' and a.id_articulo=g.id_articulo');
         ModuloBD.qSS_Q1.open;

         imp1 := 0;
         imp2 := 0;
         total := 0;
         SubTotal := 0;
         imp1x := 0;
         imp2x := 0;

         While not ModuloBD.qSS_Q1.Eof do begin

            aux_cant := ModuloBD.qSS_Q1.FieldByName('cantidad2').asfloat;
            aux_prec := ModuloBD.qSS_Q1.FieldByName('precio2').asfloat;
            aux_imp1 := ModuloBD.qSS_Q1.FieldByName('impuesto1').asfloat;
            aux_imp2 := ModuloBD.qSS_Q1.FieldByName('impuesto2').asfloat;
            fleteu   := ModuloBD.qSS_Q1.FieldByName('fleteunit').asfloat;

            descuento_monto := ModuloBD.qSS_Q1.FieldByName('desc_monto').AsString;
            recargo_monto   := ModuloBD.qSS_Q1.FieldByName('recargo_monto').AsString;


            SubTotal := (aux_cant * aux_prec) - StrToFloat(descuento_monto) + StrToFloat(recargo_monto) + (fleteu * aux_cant);
            imp1x    := SubTotal * (ModuloBD.qSS_Q1.FieldByName('impuesto1').asfloat / 100);
            imp2x    := ((aux_cant * aux_prec) - StrToFloat(descuento_monto)) * (ModuloBD.qSS_Q1.FieldByName('impuesto2').asfloat / 100);
            total    := total + SubTotal + imp1x + imp2x;
            fletet   := fletet + (ModuloBD.qSS_Q1.FieldByName('fleteunit').asfloat * aux_cant);
            imp1     := imp1 + imp1x;
            imp2     := imp2 + imp2x;

            s := 'INSERT INTO detalle_factura (id_factura,id_articulo,cantidad,precio,imp1,imp2,desc_monto,fleteunit,recargo_monto) VALUES ('
               + Id_FacturaTxt + ','
               + ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString + ','
               + FloatToStr(aux_cant) + ','
               + FloatToStr(aux_prec) + ','
               + FloatToStr(imp1x) + ','
               + FloatToStr(imp2x) + ','
               + descuento_monto + ','
               + FloatToStr(fleteu) + ','
               + recargo_monto + ')';

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'detalle factura'))
            then Exit;

            ModuloBD.qSS_Q1.Next;

         end;

         qSS_Qsel.sql.Clear;
         qSS_Qsel.sql.Add('Update guia set id_factura =' + Id_FacturaTxt + ',subida_cloud=0' + ', estado2=3, estado=''A'' '
                        + ' where id_guia = ' + qSS_QOrdenid_guia.AsString);
         qSS_Qsel.ExecSQL;

         Etotal.Text := FloatToStr(total);

         STInformacion.SimpleText := 'Completada la asociación';

         idprov     := qSS_QOrdenid_proveedor.AsString;
         nombreprov := qSS_QOrdennombre.AsString;

      end;

      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add('select id_operador from operador where login = ''' + mainform.login + '''');
      ModuloBD.qSS_Qlee1.open;

      id_operador := ModuloBD.qSS_Qlee1.FieldByName('id_operador').AsString;

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      id_turno := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, NUMERO_IP) '
         + ' values ('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + IntToStr(1) + ','
         + Factura.Text + ','
         + '''' + DateToStr(Date) + ''','
         + '''' + 'Ingreso la Factura N° ' + Factura.Text + ' del proveedor ' + nombreprov + ''','
         + '''' + TimeToStr(time) + ''','
         + IntToStr(id_turno) + ','
         + '''' + IP + ''')';

      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add(s);
      ModuloBD.qSS_Qlee1.ExecSQL;

      s := 'SELECT sum(cantidad*precio) as lasuma from detalle_factura where id_factura = ' + Id_FacturaTxt;

      if not(PQueryADO(ModuloBD.qSS1, s, 'o', ''))
      then Exit;

      total := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'SELECT sum(imp1) as lasuma from detalle_factura where id_factura = ' + Id_FacturaTxt;

      if   not(PQueryADO(ModuloBD.qSS1, s, 'o', ''))
      then Exit;

      imp1 := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'SELECT sum(imp2) as lasuma from detalle_factura where id_factura = ' + Id_FacturaTxt;

      if   not(PQueryADO(ModuloBD.qSS1, s, 'o', ''))
      then Exit;

      imp2 := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'SELECT sum(desc_monto) as lasuma from detalle_factura where id_factura = ' + Id_FacturaTxt;

      if   not(PQueryADO(ModuloBD.qSS1, s, 'o', 'asociando guia a factura'))
      then Exit;

      descuento := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'SELECT sum(recargo_monto) as lasuma from detalle_factura where id_factura = ' + Id_FacturaTxt;

      if   not(PQueryADO(ModuloBD.qSS1, s, 'o', 'asociando guia a factura'))
      then Exit;

      recargo := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'update factura set total = ' + FloatToStr(total - descuento + recargo) + ','
         + 'SUBIDA_CLOUD = 0,'
         + 'imp1 = ' + FloatToStr(imp1) + ','
         + 'imp2 = ' + FloatToStr(imp2) + ','
         + 'desc_monto = ' + FloatToStr(descuento) + ','
         + 'recargo_monto = ' + FloatToStr(recargo) + ','
         + 'totalflete = ' + FloatToStr(fletet) + ','
         + 'id_proveedor = ' + idprov + ' Where id_factura = ' + Id_FacturaTxt;

      if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', ''))
      then Exit;

      // BY HSB FOLIO_INVENTARIO
      insertofolioinventario := False;

      repeat

         ModuloBD.qSS_Query1.close;

         s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
            + Id_FacturaTxt + ','
            + IntToStr(0) + ','
            + '90,'
            + quotedstr('Factura con Guia') + ','
            + quotedstr(DateToStr(Fecha_Factura.Date))
            + ')';

         ModuloBD.qSS_Query1.sql.Text := s;

         ModuloBD.qSS_Query1.ExecSQL;

         ModuloBD.qryexecute.close;
         ModuloBD.qryexecute.sql.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO =' + Id_FacturaTxt;
         ModuloBD.qryexecute.open;

         if   ModuloBD.qryexecute.RecordCount > 0
         then insertofolioinventario := true;

      until insertofolioinventario;

      // BY HSB impresion

      formatsettings.ShortDateFormat := 'dd-mm-yyyy';

      s := 'select ( iva/100) as iva from conf_sistema';
      qSS_Qiva.close;
      qSS_Qiva.sql.Clear;
      qSS_Qiva.sql.Add(s);
      qSS_Qiva.open;

      if   qSS_Qiva.FieldByName('iva').AsString = ''
      then valor_iva := 0.19
      else valor_iva := qSS_Qiva.FieldByName('iva').asfloat;

      s := 'select p.nombre as prov,p.rut,p.dv,f.nfactura,g.nguia,g.fecha,g.fletetotal,sum(dg.CANTIDAD2*dg.precio2) as total,'
         + 'sum((dg.CANTIDAD2*(dg.precio2+dg.fleteunit)+dg.recargo_monto)-dg.desc_monto)*' + FloatToStr(valor_iva) + ' as iva,'
         + 'sum(((dg.CANTIDAD2*dg.precio2)-dg.desc_monto)*(art.impuesto2/100)) as ila,'
         + 'Sum(dg.desc_monto) as descuento, sum(dg.recargo_monto) as recargo,dg.fecha_vencimiento '
         + 'from factura f, guia g, proveedor p, detalle_guia dg,articulo art '
         + 'where f.id_factura=' + Id_FacturaTxt + ' and f.id_factura=g.id_factura '
         + 'and g.id_proveedor=f.id_proveedor and dg.ID_GUIA=g.ID_GUIA '
         + 'and p.id_proveedor=f.id_proveedor and art.id_articulo=dg.id_articulo '
         + 'group by p.nombre,dg.fecha_vencimiento, p.rut,p.dv,f.nfactura,g.nguia,g.fecha,g.fletetotal order by g.nguia ';

      Application.CreateForm(TFrmRptFactGuia, FrmRptFactGuia);

      FrmRptFactGuia.qSS_Query1.close;
      FrmRptFactGuia.qSS_Query1.sql.Clear;
      FrmRptFactGuia.qSS_Query1.sql.Add(s);
      FrmRptFactGuia.qSS_Query1.open;
      FrmRptFactGuia.tSStable1.open;

      FrmRptFactGuia.qrlabelidcd.Caption := Id_FacturaTxt;
      FrmRptFactGuia.fecha.Caption       := fechaCH(Fecha_Factura.Date);

      dfechavenc := FormatDateTime('dd-mm-yyyy', Fecha_Factura.Date);

      FrmRptFactGuia.QRLabel24.Caption := 'Fecha Vencimiento: ' + dfechavenc;

      FrmRptFactGuia.qr.preview;
      FrmRptFactGuia.free;

      ShowMessage('La guía fue asociada correctamente.');

      qSS_QOrden.close;
      qSS_QOrden.open;
      EBus.Text := '';

      ModuloBD.bd_sqlserver.CommitTrans;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;

end;

procedure TFrmNfactura.DBOrdenCellClick(Column: TColumn);
var
  i: Integer;
  sum: real;
  nombre, ult_nombre: String;
  vuelta: Boolean;
begin

   nombre := trim(cbx_Prov.Text);

   if DBOrden.SelectedRows.Count > 0 then

   with DBOrden.DataSource.DataSet do

   for i := 0 to DBOrden.SelectedRows.Count - 1 do begin

      GotoBookmark(DBOrden.SelectedRows.Items[i]);

      ult_nombre := Fields[2].AsString;

      sum := sum + 1;

      if nombre <> ult_nombre then begin

        ShowMessage('Debe seleccionar guias del mismo proveedor');
        Exit;

      end;

   end;

   lbl_Total.Caption := Format('%12.0f', [sum]);

end;

procedure TFrmNfactura.FormCreate(Sender: TObject);
var
  s: string;
begin

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=248';

   ModuloBD.qSS_Query1.close;
   ModuloBD.qSS_Query1.sql.Clear;
   ModuloBD.qSS_Query1.sql.Add(s);
   ModuloBD.qSS_Query1.open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

      s := 'select diafiscal from conf_sistema ';

      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      Fecha_Factura.Date := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime;
      Fecha_Vcmto.Date   := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime;

   end
   else begin

      Fecha_Factura.Date := Date;
      Fecha_Vcmto.Date := Date;

   end;

end;

procedure TFrmNfactura.FormShow(Sender: TObject);
var
  s: string;
begin

   if not qSS_QProveedor.Active then begin

      qSS_QProveedor.close;
      qSS_QProveedor.open;

   end;

   if not qSS_Q_Clasificacion.Active then begin

      qSS_Q_Clasificacion.close;
      qSS_Q_Clasificacion.open;

   end;

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=248';

   ModuloBD.qSS_Query1.close;
   ModuloBD.qSS_Query1.sql.Clear;
   ModuloBD.qSS_Query1.sql.Add(s);
   ModuloBD.qSS_Query1.open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

      s := 'select diafiscal from conf_sistema ';

      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      Fecha_Factura.Date := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime;
      Fecha_Vcmto.Date   := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime

   end
   else begin

      Fecha_Factura.Date := Date;
      Fecha_Vcmto.Date := Date;

   end;

end;

procedure TFrmNfactura.chk_ProvClick(Sender: TObject);
begin

   if   chk_Prov.Checked
   then ActualizarGrilla()
   else begin

      cbx_Prov.keyValue := -1;

      ActualizarGrilla();

   end;

end;

procedure TFrmNfactura.ActualizarGrilla();
var
  filtro, orden, s: string;
begin

   filtro := '';

   if trim(cbx_Prov.Text) <> '' then

   if   chk_Prov.Checked
   then filtro := filtro + ' and g.id_proveedor=' + IntToStr(cbx_Prov.keyValue);

   orden := '';

   if   rb_prov.Checked
   then orden := orden + ' order by p.nombre,g.fecha desc,g.nguia desc';

   if   rb_nguia.Checked
   then orden := orden + ' order by g.nguia desc';

   if   rb_fecha.Checked
   then orden := orden + ' order by g.fecha desc,p.nombre';

   if   rb_orden.Checked
   then orden := orden + ' order by g.nguia desc';

   s := 'select g.id_guia, g.nguia,p.nombre,p.rut,g.fecha, ROUND(sum(dg.precio2 * dg.cantidad2 - dg.desc_monto '
      + '+ dg.recargo_monto) + sum((dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto)  * (a.impuesto1 / 100)) '
      + '+ sum((dg.precio2 * dg.cantidad2 - dg.desc_monto) * (a.impuesto2 / 100)),0) as suma, '
      + 'p.id_proveedor from detalle_guia dg, guia g, articulo a, proveedor p '
      + 'where (g.id_factura = -1 or  g.id_factura is null) '
      + 'and dg.id_articulo = a.id_articulo ' + 'and g.estado <> ''R'' '
      + 'and g.id_proveedor = p.id_proveedor ' + 'and g.id_guia = dg.id_guia '
      + filtro + ' group by g.id_guia, g.nguia,p.nombre,p.rut,g.fecha, p.id_proveedor '
      + orden;

   qSS_QOrden.close;
   qSS_QOrden.sql.Clear;
   qSS_QOrden.sql.Add(s);
   qSS_QOrden.open;

   qSS_QOrdensuma.DisplayFormat := '###,##0.00';

   DBOrden.UpdateControlState;

end;

procedure TFrmNfactura.cbx_ProvCloseUp(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.rb_nguiaClick(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.rb_provClick(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.rb_fechaClick(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.rb_ordenClick(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.cbx_ProvKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.EBusChange(Sender: TObject);
var
   s : string;
begin

   s := 'select g.id_guia, g.nguia,p.nombre, p.rut,g.fecha, ROUND(sum(dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto) + '
      + 'sum((dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto)  * (a.impuesto1 / 100)) + sum((dg.precio2 * dg.cantidad2 - '
      + 'dg.desc_monto) * (a.impuesto2 / 100)),0) as suma, p.id_proveedor '
      + 'from detalle_guia dg, guia g, articulo a, proveedor p '
      + 'where (g.id_factura = -1 or  g.id_factura is null) and g.nguia Like ' + quotedstr(EBus.Text + '%')
      + ' and dg.id_articulo = a.id_articulo and g.estado <> ' + quotedstr('R')
      + ' and g.id_proveedor = p.id_proveedor and g.id_guia = dg.id_guia  '
      + 'group by g.id_guia, g.nguia,p.nombre,p.rut,g.fecha, p.id_proveedor '
      + 'order by g.nguia desc';

   qSS_QOrden.close;
   qSS_QOrden.sql.Text := s;
   qSS_QOrden.open;

   if   qSS_QOrden.Eof
   then EBus.Text := '';

end;

end.

