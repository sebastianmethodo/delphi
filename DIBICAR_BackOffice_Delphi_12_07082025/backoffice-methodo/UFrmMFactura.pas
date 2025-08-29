unit UFrmMFactura;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Sndkey32, Menus,
  shared,
  ufrmutilitarios, decgral, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, IdHTTP, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMFactura = class(TForm)
    DBOrden: TDBGrid;
    DOrden: TDataSource;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    BtnSalir: TcxButton;
    Borrar: TcxButton;
    GroupBox1: TGroupBox;
    Factura: TEdit;
    Marca: TEdit;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    rb_fecha: TRadioButton;
    fproveedor: TRadioButton;
    ffactura: TRadioButton;
    qSS_QOrden: TADOQuery;
    tSSOper: TADOTable;
    qSS_QOrdendv: TWideStringField;
    qSS_QOrdenid_factura: TAutoIncField;
    qSS_QOrdennfactura: TWideStringField;
    qSS_QOrdenid_proveedor: TIntegerField;
    qSS_QOrdenfecha: TDateField;
    qSS_QOrdentotal: TFloatField;
    qSS_QOrdenobservacion: TWideStringField;
    qSS_QOrdenrut: TIntegerField;
    qSS_QOrdennombre: TWideStringField;
    qSS_QOrdenobservacionUsuario: TWideStringField;
    qSS_QOrdenid_facturacentralizador: TIntegerField;
    qSS_QOrdenestadocentralizador: TWideStringField;
    tSSOperID_TRANSACCION: TAutoIncField;
    tSSOperID_OPERADOR: TIntegerField;
    tSSOperLOGIN: TWideStringField;
    tSSOperID_TIPO_REGISTRO: TIntegerField;
    tSSOperN_REGISTRO: TIntegerField;
    tSSOperFECHA: TDateField;
    tSSOperOBSERVACION: TWideStringField;
    tSSOperHORA: TBytesField;
    tSSOperID_MESA: TIntegerField;
    tSSOperID_producto: TIntegerField;
    tSSOperTURNO: TIntegerField;
    tSSOperNUMERO_IP: TWideStringField;
    tSSOperSUBIDA_CLOUD: TIntegerField;
    tSSOperHORA_DIGITADO: TBytesField;
    tSSOperESTADO: TWideStringField;

    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);

    procedure FacturaExit(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FacturaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBOrdenKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure rb_fechaClick(Sender: TObject);
    procedure FacturaChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure fproveedorClick(Sender: TObject);
    procedure ffacturaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var

  FrmMFactura: TFrmMFactura;
  CostoPP: real;
  CierraVentana: Boolean;

implementation

uses UFrmNfactura, UFrmEdFactura, UFrmNFacturaSG, MAIN,
  UFrmRptStockNegativo, DmBD, uClaveEditarDocumento, UFormFacturaOC;

{$R *.DFM}

procedure TFrmMFactura.NuevoClick(Sender: TObject);
begin

   if Marca.Text = '1' then begin

      Application.CreateForm(TFrmNfactura, FrmNfactura);
      FrmNfactura.showmodal;
      FrmNfactura.destroy;

   end
   else
   if Marca.Text = '2' then begin

      Application.CreateForm(TFrmNFacturaSG, FrmNFacturaSG);
      FrmNFacturaSG.tipo := 'Nueva';
      FrmNFacturaSG.showmodal;
      FrmNFacturaSG.destroy;
      Application.CreateForm(TFrmNFacturaSG, FrmNFacturaSG);
      FrmNFacturaSG.Visible := false;

   end
   else begin

      Application.CreateForm(TFrmFacturaconOC, FrmFacturaconOC);
      FrmFacturaconOC.showmodal;
      FrmFacturaconOC.destroy;

   end;

   qSS_QOrden.Close;
   qSS_QOrden.open;

end;

procedure TFrmMFactura.FormActivate(Sender: TObject);
var
  s: String;
begin
  formatsettings.ShortDateFormat := VSDFRPT;
  formatsettings.ShortDateFormat := 'dd-mm-yyyy';

  if Marca.Text = '1' then
    s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
      + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
      + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion=''CON GUIA'' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

  if Marca.Text = '2' then
    s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
      + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
      + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion=''SIN GUIA'' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

  if Marca.Text = '3' then
    s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
      + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
      + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion=''CON OC'' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

  qSS_QOrden.Close;
  qSS_QOrden.SQL.Clear;
  qSS_QOrden.SQL.Add(s);
  qSS_QOrden.open;
  CierraVentana := false;

end;

procedure TFrmMFactura.EditarClick(Sender: TObject);
var
  s: String;
begin

   if not TienePrivilegio(Operador, 274) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   if qSS_QOrden.RecordCount = 0 then begin

      Showmessage('No existen facturas para editar');
      exit;

   end;

   s := 'select id_notacredito,id_factura from nota_credito where id_factura='+qSS_QOrdenid_factura.AsString;
   PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'buscando si existe NC para la factura');

   if not ModuloBD.qSS_Q1.Eof then begin

      Showmessage('Existe una NOTA de CREDITO/DEBITO, asociada a esta factura.'
                 +CHR(13)
                 +'Solo podra Imprimir esta factura.');

      if (qSS_QOrdenobservacion.AsString = 'SIN GUIA') or (qSS_QOrdenobservacion.AsString = 'CON OC') then begin

         Application.CreateForm(TFrmNFacturaSG, FrmNFacturaSG);

         if   qSS_QOrdenobservacion.AsString = 'CON OC'
         then FrmNFacturaSG.Caption := 'Facturas con OC';

         FrmNFacturaSG.tipo := 'Editar';

         FrmNFacturaSG.aceptar.enabled := false;
         FrmNFacturaSG.bElimina.enabled := false;
         FrmNFacturaSG.Imprimir.enabled := true;

         if qSS_QOrdenestadocentralizador.AsString = 'A' then begin

            Showmessage('No se pueden Editar Facturas recibidas desde el Centralizador');

            FrmNFacturaSG.aceptar.enabled := false;
            FrmNFacturaSG.Bt_Rechaza.enabled := false;
            FrmNFacturaSG.bElimina.enabled := false;

         end;

         FrmNFacturaSG.showmodal;
         FrmNFacturaSG.destroy;

      end
      else begin

         Application.CreateForm(TFrmEdFactura, FrmEdFactura);

         FrmEdFactura.showmodal;
         FrmEdFactura.destroy;

         qSS_QOrden.Close;
         qSS_QOrden.open;

      end;

      exit;

   end;

   pase := false;

   if   qSS_QOrdenid_factura.AsString <= ''
   then exit;

   if (qSS_QOrdenobservacion.AsString = 'SIN GUIA') or (qSS_QOrdenobservacion.AsString = 'CON OC') then begin

      if (PuedeEditarDocumento(mainform.login) = false) then begin

         PUEDE_EDITAR := false;

         Application.CreateForm(TfrmClaveEditarDocumento, frmClaveEditarDocumento);

         frmClaveEditarDocumento.showmodal;
         frmClaveEditarDocumento.destroy;

      end;

      if PUEDE_EDITAR = true then begin

         Application.CreateForm(TFrmNFacturaSG, FrmNFacturaSG);

         if   qSS_QOrdenobservacion.AsString = 'CON OC'
         then FrmNFacturaSG.Caption := 'Facturas con OC';

         FrmNFacturaSG.tipo := 'Editar';

         if not TienePrivilegio(Operador, EDICIONFACTURA) then begin

            FrmNFacturaSG.aceptar.enabled := false;
            FrmNFacturaSG.bElimina.enabled := false;

         end
         else begin

            FrmNFacturaSG.aceptar.enabled := true;
            FrmNFacturaSG.bElimina.enabled := true;

         end;

         if qSS_QOrdenestadocentralizador.AsString = 'A' then begin

            Showmessage('No se pueden Editar Facturas recibidas desde el Centralizador');

            FrmNFacturaSG.aceptar.enabled := false;
            FrmNFacturaSG.Bt_Rechaza.enabled := false;
            FrmNFacturaSG.bElimina.enabled := false;

         end;

         FrmNFacturaSG.showmodal;
         FrmNFacturaSG.destroy;

      end

   end
   else begin

      Application.CreateForm(TFrmEdFactura, FrmEdFactura);
      FrmEdFactura.showmodal;

      FrmEdFactura.destroy;

      qSS_QOrden.Close;
      qSS_QOrden.open;

   end;

end;

procedure TFrmMFactura.BorrarClick(Sender: TObject);
var

   id_factura, id_proveedor, id_articulo, id_bodega, id_articulo_eliminado, squery, id_orden, NumFact, nnfactura,
   Prov, id_operador, aux5, aux, aux6, s, bod_origen, bod_destino: string;

   cantidad, precio, cpp_anterior, precio_unit, cantidad_eliminada, CostoArtant, CostoArt, stock_ant, aux2, aux3,
   aux4, aux7, invxcompra, inv_x_compra, impuesto2, en_stock, Saldo_en_bodega, total_dma, CantActual,
   SaldoBodega : real;

   id_mov, bodega_origen, bodega_destino, id_centro_ingreso, movimiento, id_turno, nfactura, id_movfactura: integer;

begin

   if not TienePrivilegio(Operador, 275) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   if (qSS_QOrden.RecordCount = 0) then begin

      Showmessage('¡No existen facturas para eliminar!');
      exit;

   end;


   id_factura := qSS_QOrdenid_factura.AsString;

   // Validar que no tenga NOTAS DE CREDITO/DEBITO LA FACTURA
   s := 'select id_notacredito,id_factura from nota_credito where id_factura='+id_factura;

   if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'buscando si existe NC para la factura'))
   then Exit;

   if not ModuloBD.qSS_Q1.Eof then begin

      Showmessage('Existe una NOTA de CREDITO/DEBITO, asociada a esta factura.'
                 +CHR(13)
                 +'Favor ELIMINE primero la NOTA CREDITO/DEBITO.');
      exit;

   end;

   s := 'SELECT nfactura,id_mov FROM factura WHERE id_factura='+id_factura;

   if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', 'Obtencion numero factura'))
   then Exit;

   nfactura      := ModuloBD.qSS_Q2.fieldbyname('nfactura').asinteger;
   id_movfactura := ModuloBD.qSS_Q2.fieldbyname('id_mov').asinteger;

   VALOR_RESPUESTA := MessageDlg('VA A ELIMINAR UNA FACTURA' + #13#13 + ' ¿ESTA SEGURO?', mtConfirmation, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

      Exit;

   end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      if Marca.Text = '1' then begin // CON GUIA

         s := 'Update guia set id_factura=Null, estado2=1 where id_factura = '+id_factura;

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', ''))
         then Exit;

         s := 'select id_operador from operador where login = '''+mainform.login+'''';

         if   not(PQueryADO(ModuloBD.qSS_Q2,s , 'o', ''))
         then Exit;

         id_operador := ModuloBD.qSS_Q2.fieldbyname('id_operador').AsString;

         id_turno := FnSelectTurno;

         if   GetIP(Host, IP, Err)
         then IP := IP
         else IP := '';

         s := 'select f.nfactura, f.id_proveedor, p.nombre from factura f, proveedor p '
            + ' where f.id_proveedor = p.id_proveedor and f.id_factura = ' + id_factura;

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'Buscando NumFac, NomProv'))
         then Exit;

         NumFact := ModuloBD.qSS_Q1.fieldbyname('nfactura').AsString;
         Prov    := ModuloBD.qSS_Q1.fieldbyname('nombre').AsString;

         formatsettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'insert into operador_transaccion (id_operador,login,id_tipo_registro,N_registro,'
            + 'fecha,observacion,hora,turno,NUMERO_IP) values('
            + id_operador + ','
            + '''' + mainform.login + ''','
            + IntToStr(34) + ',' // Elimina Factura
            + NumFact + ','
            + '''' + DateToStr(date) + ''','
            + '''Eliminó la factura N° ' + NumFact + ' CON GUIA, ' + 'del proveedor '
            + Prov + ''','
            + '''' + TimeToStr(time) + ''','
            + IntToStr(id_turno) + ','
            + '''' + IP + ''')';

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Insertando Op.Transaccion'))
         then Exit;

      end
      else begin

         formatsettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'insert into movart (tipo,fecha,descripcion) values ('
             +'34,'
             +'''' + DateToStr(date) + ''','
             +'''Eliminación Factura'')';

         if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
         then Exit;

         s := 'SELECT SCOPE_IDENTITY() AS ultimo';

         if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
         then Exit;

         id_mov := ModuloBD.qSS.fieldbyname('ultimo').asinteger;

         s := 'SELECT nfactura, id_mov FROM factura WHERE id_factura=' + id_factura;

         if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', ''))
         then Exit;

         nfactura      := ModuloBD.qSS_Q2.fieldbyname('nfactura').asinteger;
         id_movfactura := ModuloBD.qSS_Q2.fieldbyname('id_mov').asinteger;

         s := 'select id_detmovart from detmovart where id_mov = ' + IntToStr(id_movfactura);

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'buscando ultimo cpp del articulo en detmovart'))
         then Exit;

         if ModuloBD.qSS_Q1.Eof then begin

            Application.Title := 'Aviso';
            Showmessage('La factura no puede ser eliminada, esta pertenece a otro periodo..');
            exit;

         end;

         s := 'SELECT id_articulo, cantidad FROM detalle_factura WHERE id_factura='+id_factura;

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'Obtencion de detalles de factura'))
         then Exit;

         while not ModuloBD.qSS_Q1.Eof do begin

            id_articulo_eliminado := ModuloBD.qSS_Q1.fieldbyname('id_articulo').AsString;

            s := 'select id_bodega from articulo where id_articulo='+id_articulo_eliminado;

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', ''))
            then Exit;

            id_bodega := ModuloBD.qSS_Q2.FieldByName('id_bodega').AsString;

            s := 'select top 1 preciounit, costounit, costounitant, enstock, saldo, stockant, '
                +'total, id_bodega, id_centroingreso, bdestino, id_bodorigen, borigen, id_boddestino '
                +'from detmovart where id_articulo='+id_articulo_eliminado
                +' and id_bodega='+id_bodega
                +' order by id_detmovart desc';

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', ''))
            then Exit;

            CantActual        := ModuloBD.qSS_Q2.fieldbyname('enstock').asfloat;
            SaldoBodega       := ModuloBD.qSS_Q2.fieldbyname('saldo').asfloat;
            precio_unit       := ModuloBD.qSS_Q2.fieldbyname('preciounit').asfloat;
            cpp_anterior      := ModuloBD.qSS_Q2.fieldbyname('costounitant').asfloat;
            CostoPP           := ModuloBD.qSS_Q2.fieldbyname('costounit').asfloat;
            bodega_origen     := ModuloBD.qSS_Q2.fieldbyname('id_bodorigen').asinteger;
            bodega_destino    := ModuloBD.qSS_Q2.fieldbyname('id_boddestino').asinteger;
            id_centro_ingreso := ModuloBD.qSS_Q2.fieldbyname('id_centroingreso').asinteger;
            bod_origen        := ModuloBD.qSS_Q2.fieldbyname('borigen').AsString;
            bod_destino       := ModuloBD.qSS_Q2.fieldbyname('bdestino').AsString;
            id_bodega         := ModuloBD.qSS_Q2.fieldbyname('id_bodega').AsString;

            // buscamos la linea a eliminar en DetMovArt
            s := 'select Cant from detmovart where id_articulo='+id_articulo_eliminado+' and id_mov='+IntToStr(id_movfactura);

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', 'buscando ultimo cpp del articulo en detmovart'))
            then Exit;

            cantidad_eliminada := ModuloBD.qSS_Q2.fieldbyname('cant').asfloat;
            en_stock           := CantActual - cantidad_eliminada;
            movimiento         := -1;
            Saldo_en_bodega    := SaldoBodega - cantidad_eliminada;
            total_dma          := cantidad_eliminada * CostoPP;

            CostoArt    := CostoPP;
            CostoArtant := CostoArt;
            stock_ant   := Saldo_en_bodega;

            // insercion en la demovart
            squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen,'
                     +'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega, id_centroingreso,'
                     +'borigen, bdestino) '
                     +' values ('
                     + IntToStr(id_mov) + ','
                     + IntToStr(34) + ','// Eliminacion de Factura
                     + IntToStr(nfactura) + ','
                     + id_articulo_eliminado + ','
                     + n2bd(precio_unit) + ','
                     + n2bd(cantidad_eliminada) + ','
                     + n2bd(en_stock) + ',' // enstock
                     + IntToStr(bodega_origen) + ','
                     + IntToStr(bodega_destino) + ','
                     + IntToStr(movimiento) + ','
                     + FloatToStr(Saldo_en_bodega) + ','
                     + '0,'
                     + n2bd(cantidad_eliminada) + ','
                     + Format('%12.2f', [total_dma]) + ',' // total
                     + Format('%12.2f', [cpp_anterior]) + ','
                     + Format('%12.2f', [CostoArt]) + ','
                     + Format('%12.2f', [stock_ant]) + ',' // StockAnt
                     + id_bodega + ','
                     + IntToStr(id_centro_ingreso) + ','
                     + '''[R]-Elimina #Fact: ' + Factura.Text + ''','
                     + ''''+bod_destino + ''')';

            if   not(PQueryADO(ModuloBD.qSS_Q2, squery, 'e', ''))
            then Exit;

            s := 'update articulo set precio=' + Format('%12.2f', [CostoArt]) + ', subida_cloud=0 where id_articulo=' + id_articulo_eliminado;

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Actualiza valor del articulo'))
            then Exit;

            s := 'update stock_bodega set cantidad=cantidad - ' + n2bd(cantidad_eliminada) + ', subida_cloud=0 '
                +' where id_articulo = ' + id_articulo_eliminado + ' and id_bodega = ' + id_bodega;

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Actualizando los saldos en bodega compra'))
            then Exit;

            ModuloBD.qSS_Q1.next;

         end;

      end;

      if Marca.Text = '3' then begin

         s := 'select id_orden,nfactura from factura where id_factura = ' + id_factura;

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'Buscando ID_ORDEN en Factura'))
         then Exit;

         id_orden := ModuloBD.qSS_Q1.fieldbyname('id_orden').AsString;
         nnfactura := ModuloBD.qSS_Q1.fieldbyname('nfactura').AsString;

         s := 'update orden set factura=NULL where id_orden=' + id_orden;

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Actualizando ORDEN DE COMPRA de Factura'))
         then Exit;

         s := 'update detalle_orden set nfactura=NULL, estado=0,id_proveedor=0 where nfactura=' + nnfactura
            + ' and id_orden=' + id_orden;

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Actualizando ORDEN DE COMPRA de Factura'))
         then Exit;

      end;


      s := 'DELETE FROM factura WHERE id_factura='+id_factura;

      if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Borrando factura sin guía'))
      then Exit;

      s := 'DELETE FROM detalle_factura WHERE id_factura='+id_factura;

      if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Borrando factura sin guía'))
      then Exit;

      if Marca.Text <> '1' then begin

         s := 'select id_operador from operador where login = '''+mainform.login+'''';

         if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', ''))
         then Exit;

         id_operador := ModuloBD.qSS_Q2.fieldbyname('id_operador').AsString;
         id_turno    := FnSelectTurno;

         if   GetIP(Host, IP, Err)
         then IP := IP
         else IP := '';

         s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, NUMERO_IP) '
             +' values('
             +id_operador + ','
             +'''' + mainform.login + ''','
             +IntToStr(34) + ','
             +IntToStr(nfactura) + ','
             +'''' + FechaBD(date) + ''','
             +''' Eliminó la factura N° ' + IntToStr(nfactura) + ' sin guía asociada'
             +' del proveedor ' + id_proveedor + ''','
             +'''' + TimeToStr(time) + ''','
             +IntToStr(id_turno) + ','
             +'''' + IP + ''')';

         if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Borrando factura sin guía'))
         then Exit;

      end;

     ModuloBD.bd_sqlserver.CommitTrans;

      qSS_QOrden.Active := false;
      qSS_QOrden.Active := true;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ModuloBD.bd_sqlserver.RollbackTrans;

         showmessage('Error al grabar registro!');

      end;

   end;

end;

procedure TFrmMFactura.FacturaExit(Sender: TObject);
var
  coma: string;
  i, code: integer;
begin

end;

procedure TFrmMFactura.BtnSalirClick(Sender: TObject);
var
  s: string;
begin
  s := habilita_campos;
  PQueryADO(ModuloBD.qSS_QCierraFn, s, 'e', '');
  qSS_QOrden.Close;
  ModuloBD.qSS_QBorr.Close;
  ModuloBD.qSS_QLlena.Close;
  ModuloBD.qSS_Qlee.Close;
  CierraVentana := true;
  Close;
end;

procedure TFrmMFactura.RadioButton1Click(Sender: TObject);
var
  s, tipo: String;
begin
  qSS_QOrden.SQL.Clear;
  IF Marca.Text = '1' then
    tipo := 'and f.Observacion=''CON GUIA'' and f.exenta=0 order by p.nombre';

  IF Marca.Text = '2' then
    tipo := 'and f.Observacion=''SIN GUIA'' and f.exenta=0 order by p.nombre';

  IF Marca.Text = '3' then
    tipo := 'and f.Observacion=''CON OC'' and f.exenta=0 order by p.nombre';

  s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
    + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
    + 'from factura f , proveedor p ' +
    'where f.id_proveedor=p.id_proveedor ' + tipo;
  qSS_QOrden.SQL.Add(s);
  qSS_QOrden.Close;
  qSS_QOrden.open;
  DBOrden.Refresh;
end;

procedure TFrmMFactura.RadioButton2Click(Sender: TObject);
var
  s, tipo: String;
begin

  qSS_QOrden.SQL.Clear;
  IF Marca.Text = '1' then
    tipo := 'and f.Observacion=''CON GUIA'' and f.exenta=0 order by f.nfactura DESC';

  IF Marca.Text = '2' then
    tipo := 'and f.Observacion=''SIN GUIA'' and f.exenta=0 order by f.nfactura DESC';

  IF Marca.Text = '3' then
    tipo := 'and f.Observacion=''CON OC'' and f.exenta=0 order by f.nfactura DESC';

  s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
    + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
    + 'from factura f , proveedor p ' +
    'where f.id_proveedor=p.id_proveedor ' + tipo;
  qSS_QOrden.SQL.Add(s);

  qSS_QOrden.Close;
  qSS_QOrden.open;
  DBOrden.Refresh;
end;

procedure TFrmMFactura.FacturaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBOrden.SetFocus;
end;

procedure TFrmMFactura.ffacturaClick(Sender: TObject);
begin
  Factura.Text := '';
  if ffactura.Checked = true then
    fproveedor.Checked := false;

end;

procedure TFrmMFactura.DBOrdenKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

  if (Key = VK_RETURN) then
    FrmMFactura.EditarClick(Sender);
end;

procedure TFrmMFactura.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMFactura.rb_fechaClick(Sender: TObject);
var
  s, tipo: string;
begin
  qSS_QOrden.SQL.Clear;
  IF Marca.Text = '1' then
    tipo := 'and f.Observacion=''CON GUIA'' and f.exenta=0 order by f.fecha';

  IF Marca.Text = '2' then
    tipo := 'and f.Observacion=''SIN GUIA'' and f.exenta=0 order by f.fecha';

  IF Marca.Text = '3' then
    tipo := 'and f.Observacion=''CON OC'' and f.exenta=0 order by f.fecha';

  s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
    + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
    + 'from factura f , proveedor p ' +
    'where f.id_proveedor=p.id_proveedor ' + tipo;
  qSS_QOrden.SQL.Add(s);

  qSS_QOrden.Close;
  qSS_QOrden.open;
  DBOrden.Refresh;
end;

procedure TFrmMFactura.FacturaChange(Sender: TObject);
var
  s: string;
begin

    if Factura.Text = '' then
    begin
      if Marca.Text = '1' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='
          + quotedstr('CON GUIA') + ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      if Marca.Text = '2' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='+quotedstr('SIN GUIA')+
           ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      if Marca.Text = '3' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='+quotedstr('CON OC')+
          ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      qSS_QOrden.Close;
      qSS_QOrden.SQL.Text := s;
      qSS_QOrden.open;
      EXIT;
  end;



  if Factura.Text <> '' then
  begin
    if fproveedor.Checked = true then
    begin
      if Marca.Text = '1' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='
          + quotedstr('CON GUIA') + ' and p.nombre like ' +QUOTEDSTR(TRIM(Factura.Text)+'%')
           + ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      if Marca.Text = '2' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='+quotedstr('SIN GUIA')+' and p.nombre like ' + QUOTEDSTR(TRIM(Factura.Text)+'%')
           + ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      if Marca.Text = '3' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='+quotedstr('CON OC')+' and p.nombre like ' + QUOTEDSTR(TRIM(Factura.Text)+'%')
          + ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      qSS_QOrden.Close;
      qSS_QOrden.SQL.Text := s;
      qSS_QOrden.open;


      // qSS_QOrden.Filtered := true;
      // qSS_QOrden.Filter := 'nombre like ' + #39 + Factura.Text + '*' + #39;
    end;

    if ffactura.Checked = true then
    begin
      if Marca.Text = '1' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='
          + quotedstr('CON GUIA') + ' and f.NFactura like ' +QUOTEDSTR(TRIM(Factura.Text)+'%')
           + ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      if Marca.Text = '2' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='+quotedstr('SIN GUIA')+' and f.NFactura like ' + QUOTEDSTR(TRIM(Factura.Text)+'%')
           + ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      if Marca.Text = '3' then
      begin
        s := 'select p.dv,f.id_factura,f.nfactura,f.id_proveedor,f.fecha,ROUND((f.total+f.totalflete+f.IMP1+f.IMP2),0) as total,'
          + 'f.observacion,p.rut,p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='+quotedstr('CON OC')+' and f.NFactura like ' + QUOTEDSTR(TRIM(Factura.Text)+'%')
          + ' and f.exenta=0 order by f.nfactura,p.nombre, f.fecha desc';

      end;
      qSS_QOrden.Close;
      qSS_QOrden.SQL.Text := s;
      qSS_QOrden.open;

      // qSS_QOrden.Filtered := true;
      // qSS_QOrden.Filter := 'NFactura like ' + #39 + Factura.Text + '*' + #39;
    end;

    { if qSS_QOrden.Eof then
      begin
      qSS_QOrden.Filtered := false;
      Factura.Text := '';
      end; }
  end;
end;

procedure TFrmMFactura.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (CanClose) and not(CierraVentana) then
  begin
    Application.Title := 'METHODO S.A';
    Showmessage('Favor, cierre la ventana de Facturas de forma correcta.' +
      CHR(13) + '                          ¡¡Muchas Gracias!!');
    CanClose := false;
  end;
end;

procedure TFrmMFactura.fproveedorClick(Sender: TObject);
begin
  Factura.Text := '';
  if fproveedor.Checked = true then
    ffactura.Checked := false;

end;

end.
