unit UFrmMBoletaCompra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Sndkey32, Menus,
  shared,
  ufrmutilitarios, decgral, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, IdHTTP, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMBoletaCompra = class(TForm)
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
    qSS_QOrdenid_boletacompra: TAutoIncField;
    qSS_QOrdennumero_boleta: TStringField;
    qSS_QOrdenid_proveedor: TIntegerField;
    qSS_QOrdenfecha_compra: TDateField;
    qSS_QOrdenTotal: TBCDField;
    qSS_QOrdenrut: TIntegerField;
    qSS_QOrdendv: TWideStringField;
    qSS_QOrdennombre: TWideStringField;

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
  FrmMBoletaCompra: TFrmMBoletaCompra;
  CostoPP: real;
  CierraVentana: Boolean;

implementation

uses UFrmNBoletaCompra, MAIN,
  UFrmRptStockNegativo, DmBD, uClaveEditarDocumento, UFormFacturaOC;

{$R *.DFM}

procedure TFrmMBoletaCompra.NuevoClick(Sender: TObject);
begin

   Application.CreateForm(TFrmNBoletaCompra, FrmNBoletaCompra);

   FrmNBoletaCompra.tipo := 'Nueva';

   FrmNBoletaCompra.showmodal;

   FrmNBoletaCompra.destroy;

   Application.CreateForm(TFrmNBoletaCompra, FrmNBoletaCompra);

   FrmNBoletaCompra.Visible := false;

   qSS_QOrden.Close;
   qSS_QOrden.open;

end;

procedure TFrmMBoletaCompra.FormActivate(Sender: TObject);
var

   s: String;

begin

   formatsettings.ShortDateFormat := VSDFRPT;
   formatsettings.ShortDateFormat := 'dd-mm-yyyy';

   s := 'Select b.id_boletacompra, b.numero_boleta, b.id_proveedor, b.fecha_compra, b.total+b.imp1+b.imp2 as Total, p.rut, p.dv, p.nombre '
       +'from boleta_compra b , proveedor p where b.id_proveedor=p.id_proveedor '
       +' order by p.nombre,b.numero_boleta';

   qSS_QOrden.Close;
   qSS_QOrden.SQL.Clear;
   qSS_QOrden.SQL.Add(s);

   qSS_QOrden.open;

   CierraVentana := false;

end;

procedure TFrmMBoletaCompra.EditarClick(Sender: TObject);
var
  s: String;
begin

  Application.CreateForm(TFrmNBoletaCompra, FrmNBoletaCompra);
  FrmNBoletaCompra.Caption := 'Boleta de Compra';
  FrmNBoletaCompra.tipo := 'Editar';

  FrmNBoletaCompra.showmodal;
  FrmNBoletaCompra.destroy;

end;

procedure TFrmMBoletaCompra.BorrarClick(Sender: TObject);
var

   id_factura, id_proveedor, id_articulo, id_bodega, id_articulo_eliminado, squery, id_operador, aux5, aux, aux6, s,
   bod_origen, bod_destino, id_orden, NumFact, nnfactura, Prov : string;

   cantidad, precio, cpp_anterior, precio_unit, cantidad_eliminada, CostoArtant, CostoArt, stock_ant, aux2, aux3, aux4,
   aux7, invxcompra, inv_x_compra, impuesto2, en_stock, Saldo_en_bodega, total_dma, CantActual, SaldoBodega : real;

   id_mov, bodega_origen, bodega_destino, id_centro_ingreso, movimiento, nfactura, id_movfactura, id_turno : integer;

   sqlOK: Boolean;

begin

   if not TienePrivilegio(Operador, 275) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   if (qSS_QOrden.RecordCount = 0) then begin

      Showmessage('¡No existen facturas para eliminar!');
      exit;

   end;

   id_factura := qSS_QOrdenid_boletacompra.AsString;

   PQueryADO(ModuloBD.qSS_Q2, 'SELECT numero_boleta,id_mov FROM boleta_compra WHERE id_boletacompra = ' + id_factura, 'o', 'Obtencion numero boleta de compra');

   nfactura := ModuloBD.qSS_Q2.fieldbyname('numero_boleta').asinteger;
   id_movfactura := ModuloBD.qSS_Q2.fieldbyname('id_mov').asinteger;

   VALOR_RESPUESTA := MessageDlg('VA A ELIMINAR UNA BOLETA DE COMPRA' + #13#13 + ' ¿ESTA SEGURO?', mtConfirmation, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

      Exit;

   end;

   s := 'SELECT numero_boleta,id_mov FROM boleta_compra WHERE id_boletacompra='+id_factura;

   if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', 'Obtencion numero boleta de compra'))
   then Exit;

   nfactura      := ModuloBD.qSS_Q2.fieldbyname('numero_boleta').asinteger;
   id_movfactura := ModuloBD.qSS_Q2.fieldbyname('id_mov').asinteger;

   s := 'select * from detmovart where id_mov = ' + IntToStr(id_movfactura);

   if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'o', ''))
   then Exit;

   if ModuloBD.qSS_Q1.Eof then begin

     Application.Title := 'Aviso';
     Showmessage('La boleta de compra no puede ser eliminada, esta pertenece a otro periodo..');
     exit;

   end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into movart (tipo,fecha,descripcion,id_comision,centralizado) values ('
          +'34,'
          +'''' + DateToStr(date) + ''','
          +'''Eliminación boleta de compra'','
          +''''+ID_COMISION_CENTRALIZADO+''','
          +'1)';

      if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
      then Exit;

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
      then Exit;

      id_mov := ModuloBD.qSS.fieldbyname('ultimo').asinteger;

      s := 'SELECT id_articulo, cantidad FROM detalle_boleta_compra WHERE id_boletacompra=' + id_factura;

      if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'Obtencion de detalles de boleta de compra'))
      then Exit;

      while not ModuloBD.qSS_Q1.Eof do begin

         id_articulo_eliminado := ModuloBD.qSS_Q1.fieldbyname('id_articulo').AsString;

         if VerificaNotaAjuste(ModuloBD.qSS_Q1.fieldbyname('id_articulo').asinteger, id_movfactura) then begin

            s := 'update DetMovArt set borigen=concat(''[E]-'',borigen) '
                +'where id_mov = ' + IntToStr(id_movfactura)
                +' and id_articulo = ' + id_articulo_eliminado;

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]'))
            then Exit;

         end
         else begin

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

            squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant, enstock,id_bodOrigen,'
                     +'id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,'
                     +'id_centroingreso,borigen,bdestino,id_comision,centralizado)'
                     +' values ('
                     + IntToStr(id_mov) + ','
                     + IntToStr(34) + ','
                     + IntToStr(nfactura) + ','
                     + id_articulo_eliminado + ','
                     + n2bd(precio_unit) + ','
                     + n2bd(cantidad_eliminada) + ','
                     + n2bd(en_stock) + ','
                     + IntToStr(bodega_origen) + ','
                     + IntToStr(bodega_destino) + ','
                     + IntToStr(movimiento) + ','
                     + FloatToStr(Saldo_en_bodega) + ','
                     + '0,'
                     + n2bd(cantidad_eliminada) + ','
                     + Format('%12.2f', [total_dma]) + ','
                     + Format('%12.2f', [cpp_anterior]) + ','
                     + Format('%12.2f', [CostoArt]) + ','
                     + Format('%12.2f', [stock_ant]) + ','
                     + id_bodega + ','
                     + IntToStr(id_centro_ingreso)
                     + ',''[R]-Elimina #B.Comp: ' + Factura.Text + ''','''
                     + bod_destino + ''','
                     + '''' + ID_COMISION_CENTRALIZADO + ''','
                     + '1)';

            if not(PQueryADO(ModuloBD.qSS_Q2, squery, 'e', ''))
            then Exit;

            // Actualizar la bodega de compra
            s := 'update articulo set precio=' + Format('%12.2f', [CostoArt]) +
              ', subida_cloud=0 where id_articulo=' + id_articulo_eliminado;

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Actualiza valor del articulo'))
            then Exit;

            s := 'update stock_bodega set cantidad=cantidad - ' +
              n2bd(cantidad_eliminada) + ', subida_cloud=0 ' + ' where id_articulo = '
              + id_articulo_eliminado + ' and id_bodega = ' + id_bodega;

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
            then Exit;

            // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
            s := 'update detmovart set cpp_recalculado = ' +
              Format('%12.2f', [CostoArt]) + ',' + ' stock_total_oculto = ' +
              Format('%12.2f', [en_stock]) + ' where id_mov = ' + IntToStr(id_mov) +
              ' and id_articulo = ' + id_articulo_eliminado;

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
            then Exit;

         end;

         ModuloBD.qSS_Q1.next;

      end;

      s := 'DELETE FROM boleta_compra WHERE id_boletacompra = ' + id_factura;

      if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Borrando boleta de compra'))
      then Exit;

      s := 'DELETE FROM detalle_boleta_compra  WHERE id_boletacompra = ' + id_factura;

      if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Borrando boleta de compra'))
      then Exit;

      s := 'select id_operador from operador where login = ''' + mainform.login + '''';

      if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', 'Operador que borro la boleta de compra'))
      then Exit;

      id_operador := ModuloBD.qSS_Q2.fieldbyname('id_operador').AsString;
      id_turno    := FnSelectTurno;

      if GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      s :=  'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, NUMERO_IP) '
          + 'values ('
          + id_operador + ','
          + '''' + mainform.login + ''','
          + IntToStr(34) + ','
          + IntToStr(nfactura) + ','
          + '''' + FechaBD(date) + ''','
          + '''' + 'Eliminó la boleta de compra N° ' + IntToStr(nfactura) + ' del proveedor ' + id_proveedor + ''','
          + '''' + TimeToStr(time) + ''','
          + IntToStr(id_turno) + ','
          + '''' + IP + ''')';

      if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', ''))
      then Exit;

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

procedure TFrmMBoletaCompra.FacturaExit(Sender: TObject);
var
  coma: string;
  i, code: integer;
begin

end;

procedure TFrmMBoletaCompra.BtnSalirClick(Sender: TObject);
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

procedure TFrmMBoletaCompra.RadioButton1Click(Sender: TObject);
var
  s, tipo: String;
begin
  qSS_QOrden.SQL.Clear;
  tipo := ' order by b.numero_boleta';

  s := 'Select b.id_boletacompra,b.numero_boleta,b.id_proveedor,' +
    ' b.fecha_compra,b.total+b.imp1+b.imp2 as Total,' + ' p.rut,p.dv,p.nombre '
    + ' from boleta_compra b , proveedor p where b.id_proveedor=p.id_proveedor '
    + tipo;
  qSS_QOrden.SQL.Add(s);
  qSS_QOrden.Close;
  qSS_QOrden.open;
  DBOrden.Refresh;
end;

procedure TFrmMBoletaCompra.RadioButton2Click(Sender: TObject);
var
  s, tipo: String;
begin

  qSS_QOrden.SQL.Clear;

  tipo := ' order by b.numero_boleta DESC';

  s := 'Select b.id_boletacompra,b.numero_boleta,b.id_proveedor,' +
    ' b.fecha_compra,b.total+b.imp1+b.imp2 as Total,' + ' p.rut,p.dv,p.nombre '
    + ' from boleta_compra b , proveedor p where b.id_proveedor=p.id_proveedor '
    + tipo;

  qSS_QOrden.SQL.Add(s);

  qSS_QOrden.Close;
  qSS_QOrden.open;
  DBOrden.Refresh;
end;

procedure TFrmMBoletaCompra.FacturaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBOrden.SetFocus;
end;

procedure TFrmMBoletaCompra.ffacturaClick(Sender: TObject);
begin
  Factura.Text := '';
  if ffactura.Checked = true then
    fproveedor.Checked := false;

end;

procedure TFrmMBoletaCompra.DBOrdenKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

  if (Key = VK_RETURN) then
    FrmMBoletaCompra.EditarClick(Sender);
end;

procedure TFrmMBoletaCompra.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMBoletaCompra.rb_fechaClick(Sender: TObject);
var
  s, tipo: string;
begin
  qSS_QOrden.SQL.Clear;
  tipo := ' order by fecha_compra';

  s := 'Select b.id_boletacompra,b.numero_boleta,b.id_proveedor,' +
    ' b.fecha_compra,b.total+b.imp1+b.imp2 as Total,' + ' p.rut,p.dv,p.nombre '
    + ' from boleta_compra b , proveedor p where b.id_proveedor=p.id_proveedor '
    + tipo;
  qSS_QOrden.SQL.Add(s);

  qSS_QOrden.Close;
  qSS_QOrden.open;
  DBOrden.Refresh;
end;

procedure TFrmMBoletaCompra.FacturaChange(Sender: TObject);
var
  s: string;

begin
  if Factura.Text = '' then
  begin
    s := 'Select b.id_boletacompra,b.numero_boleta,b.id_proveedor,' +
      ' b.fecha_compra,b.total+b.imp1+b.imp2 as Total,' +
      ' p.rut,p.dv,p.nombre ' +
      ' from boleta_compra b , proveedor p where b.id_proveedor=p.id_proveedor'
      + '  order by p.nombre,b.numero_boleta';

    qSS_QOrden.Close;
    qSS_QOrden.SQL.Text := s;
    qSS_QOrden.open;

    exit;

  end;

  if Factura.Text <> '' then
  begin
    if fproveedor.Checked = true then
    begin
      s := 'Select b.id_boletacompra,b.numero_boleta,b.id_proveedor,' +
        ' b.fecha_compra,b.total+b.imp1+b.imp2 as Total,' +
        ' p.rut,p.dv,p.nombre ' +
        ' from boleta_compra b , proveedor p where b.id_proveedor=p.id_proveedor'+
        ' and p.nombre like ' +quotedstr(Factura.Text+'%' )
        + '  order by p.nombre,b.numero_boleta';

      qSS_QOrden.Close;
      qSS_QOrden.SQL.Text := s;
      qSS_QOrden.open;

//      qSS_QOrden.Filtered := true;
  //    qSS_QOrden.Filter := 'nombre like ' + #39 + Factura.Text + '*' + #39;
    end;

    if ffactura.Checked = true then
    begin
      s := 'Select b.id_boletacompra,b.numero_boleta,b.id_proveedor,' +
        ' b.fecha_compra,b.total+b.imp1+b.imp2 as Total,' +
        ' p.rut,p.dv,p.nombre ' +
        ' from boleta_compra b , proveedor p where b.id_proveedor=p.id_proveedor'+
        ' and b.numero_boleta like ' +quotedstr(Factura.Text+'%' )
        + '  order by p.nombre,b.numero_boleta';

      qSS_QOrden.Close;
      qSS_QOrden.SQL.Text := s;
      qSS_QOrden.open;

 //     qSS_QOrden.Filtered := true;
//      qSS_QOrden.Filter := 'numero_boleta like ' + #39 + Factura.Text +
 //       '*' + #39;
    end;

  {  if qSS_QOrden.Eof then
    begin
      qSS_QOrden.Filtered := false;
      Factura.Text := '';
    end;  }
  end;
end;

procedure TFrmMBoletaCompra.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (CanClose) and not(CierraVentana) then
  begin
    Application.Title := 'METHODO S.A';
    Showmessage('Favor, cierre la ventana de Facturas de forma correcta.' +
      CHR(13) + '                          ¡¡Muchas Gracias!!');
    CanClose := false;
  end;
end;

procedure TFrmMBoletaCompra.fproveedorClick(Sender: TObject);
begin
  Factura.Text := '';
  if fproveedor.Checked = true then
    ffactura.Checked := false;

end;

end.
