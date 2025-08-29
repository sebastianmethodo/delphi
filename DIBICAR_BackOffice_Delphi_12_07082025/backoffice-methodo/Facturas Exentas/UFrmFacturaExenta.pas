unit UFrmFacturaExenta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TUFrmFacturasExenta = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    BtnSalir: TcxButton;
    Borrar: TcxButton;
    GroupBox1: TGroupBox;
    Factura: TEdit;
    rdb_proveedor: TRadioButton;
    rdb_factura: TRadioButton;
    DBOrden: TDBGrid;
    RadioGroup1: TRadioGroup;
    rdb_orden_nombre: TRadioButton;
    rdb_orden_nfactura: TRadioButton;
    rdb_orden_fecha: TRadioButton;
    qss_FactExe: TADOQuery;
    DS_FactExe: TDataSource;
    qss_FactExeid_factura: TAutoIncField;
    qss_FactExenfactura: TWideStringField;
    qss_FactExeid_proveedor: TIntegerField;
    qss_FactExefecha: TDateField;
    qss_FactExeTotal: TFloatField;
    qss_FactExeobservacion: TWideStringField;
    qss_FactExerut: TIntegerField;
    qss_FactExedv: TWideStringField;
    qss_FactExenombre: TWideStringField;
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure FacturaChange(Sender: TObject);
    procedure rdb_orden_nombreClick(Sender: TObject);
    procedure rdb_orden_nfacturaClick(Sender: TObject);
    procedure rdb_orden_fechaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmFacturasExenta: TUFrmFacturasExenta;

implementation

uses UFrmDetFacturaExenta, DmBD, DecGral, Main, shared, uClaveEditarDocumento;

{$R *.dfm}



procedure TUFrmFacturasExenta.BorrarClick(Sender: TObject);
var
  s, id_factura, id_operador, id_articulo_eliminado, bod_origen, bod_destino, id_bodega, proveedor : string;

  nfactura, id_movfactura, id_mov, bodega_origen, bodega_destino, id_centro_ingreso, movimiento, id_turno : integer;

  cantidad, precio, cpp_anterior, precio_unit, cantidad_eliminada, CostoArtant, CostoArt, stock_ant, Saldo_en_bodega,
  total_dma : real;
begin

   if not TienePrivilegio(Operador, 275) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   if (qss_FactExe.RecordCount = 0) then begin

      Showmessage('¡No existen facturas para eliminar!');
      exit;

   end;

   id_factura := qss_FactExeid_factura.AsString;
   proveedor  := qss_FactExeNombre.AsString;

   s := 'select id_notacredito,id_factura from nota_credito where id_factura='+id_factura;

   PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'buscando si existe NC para la factura');

   if not ModuloBD.qSS_Q1.Eof then begin

      Showmessage('Existe una NOTA de CREDITO/DEBITO, asociada a esta factura.' +
      CHR(13) + 'Favor ELIMINE primero la NOTA CREDITO/DEBITO.');
      Exit;

   end;

   s := 'SELECT nfactura,id_mov FROM factura WHERE id_factura='+id_factura;

   PQueryADO(ModuloBD.qSS_Q2, s, 'o', '');

   nfactura      := ModuloBD.qSS_Q2.fieldbyname('nfactura').asinteger;
   id_movfactura := ModuloBD.qSS_Q2.fieldbyname('id_mov').asinteger;

   VALOR_RESPUESTA := MessageDlg('VA A ELIMINAR UNA FACTURA' + #13#13 + ' ¿ESTA SEGURO?', mtConfirmation, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

      Exit;

   end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into movart (tipo,fecha,descripcion,id_comision,centralizado) values ('
         + '99,'
         + '''' + DateToStr(date) + ''','
         + '''Eliminación Factura'','
         + '''' + ID_COMISION_CENTRALIZADO + ''','
         + '1)';

      PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';

      PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

      id_mov := ModuloBD.qSS.fieldbyname('ultimo').asinteger;

      s := 'SELECT nfactura,id_mov FROM factura WHERE id_factura=' + id_factura;

      PQueryADO(ModuloBD.qSS_Q2, s, 'o','');

      nfactura      := ModuloBD.qSS_Q2.fieldbyname('nfactura').asinteger;
      id_movfactura := ModuloBD.qSS_Q2.fieldbyname('id_mov').asinteger;

      s := 'select * from detmovart where id_mov = ' + IntToStr(id_movfactura);

      PQueryADO(ModuloBD.qSS_Q1, s, 'o','buscando ultimo cpp del articulo en detmovart');

      if ModuloBD.qSS_Q1.Eof then begin

         Application.Title := 'Aviso';
         Showmessage('La factura no puede ser eliminada, esta pertenece a otro periodo..');
         exit;

      end;

      s := 'SELECT id_articulo, cantidad FROM detalle_factura WHERE id_factura='+id_factura;

      PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

      while not ModuloBD.qSS_Q1.Eof do begin

         id_articulo_eliminado := ModuloBD.qSS_Q1.fieldbyname('id_articulo').AsString;

         if VerificaNotaAjuste(ModuloBD.qSS_Q1.fieldbyname('id_articulo').asinteger, id_movfactura) then begin

            s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
               + ' where id_mov='+IntToStr(id_movfactura)+' and id_articulo='+id_articulo_eliminado;

            PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

         end
         else begin

            s := 'select preciounit, costounitant, cant, id_bodorigen, id_boddestino, id_centroingreso, borigen, bdestino,'
               + 'id_bodega, costounit, cant, enstock, saldo, stockant from detmovart where id_articulo = ' + id_articulo_eliminado
               + ' and id_mov = '+IntToStr(id_movfactura);

            PQueryADO(ModuloBD.qSS_Q2, s, 'o', '');

            precio_unit        := ModuloBD.qSS_Q2.fieldbyname('preciounit').asfloat;
            cpp_anterior       := ModuloBD.qSS_Q2.fieldbyname('costounitant').asfloat;
            cantidad_eliminada := ModuloBD.qSS_Q2.fieldbyname('cant').asfloat;
            bodega_origen      := ModuloBD.qSS_Q2.fieldbyname('id_bodorigen').asinteger;
            bodega_destino     := ModuloBD.qSS_Q2.fieldbyname('id_boddestino').asinteger;
            id_centro_ingreso  := ModuloBD.qSS_Q2.fieldbyname('id_centroingreso').asinteger;
            bod_origen         := ModuloBD.qSS_Q2.fieldbyname('borigen').AsString;
            bod_destino        := ModuloBD.qSS_Q2.fieldbyname('bdestino').AsString;
            id_bodega          := ModuloBD.qSS_Q2.fieldbyname('id_bodega').AsString;

            CostoPP  := ModuloBD.qSS_Q2.FieldByName('costounit').AsFloat;
            CostoArt := ModuloBD.qSS_Q2.FieldByName('costounit').AsFloat;
            En_stock := StockOculto(StrToInt(id_articulo_eliminado));

            if   En_Stock = 0
            then En_stock := ModuloBD.qSS_Q2.FieldByName('enstock').AsFloat - ModuloBD.qSS_Q2.FieldByName('Cant').AsFloat;

            movimiento      := -1;
            Saldo_en_bodega := FnSaldoArtBod(StrToInt(id_articulo_eliminado),StrToInt(id_bodega)) - cantidad_eliminada;
            total_dma       := cantidad_eliminada * CostoPP;
            CostoArt        := CostoPP;
            CostoArtant     := CostoArt;
            stock_ant       := Saldo_en_bodega;

            s := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen,'
               + 'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega, id_centroingreso,'
               + 'borigen, bdestino, id_comision, centralizado) values ('
               + IntToStr(id_mov) + ','
               + IntToStr(99) + ','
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
               + IntToStr(id_centro_ingreso) +','
               +'''[R]-Elimina #Fact: ' + Factura.Text + ''','''
               + bod_destino + ''','
               + '''' + ID_COMISION_CENTRALIZADO + ''','
               + '1)';

            PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

            s := 'update articulo set precio=' + Format('%12.2f', [CostoArt]) +', subida_cloud=0 where id_articulo=' + id_articulo_eliminado;

            PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

            s := 'update stock_bodega set cantidad=cantidad - ' + n2bd(cantidad_eliminada) + ', subida_cloud=0 '
               + ' where id_articulo = ' + id_articulo_eliminado + ' and id_bodega = '+ id_bodega;

            PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

            s := 'update detmovart set cpp_recalculado='+Format('%12.2f', [CostoArt])
               + ',stock_total_oculto='+Format('%12.2f', [en_stock])
               + ' where id_mov='+IntToStr(id_mov)+' and id_articulo='+id_articulo_eliminado;

            PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

         end;

         ModuloBD.qSS_Q1.next;

      end;

      s := 'DELETE FROM factura WHERE id_factura='+id_factura;

      PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

      s := 'DELETE FROM detalle_factura WHERE id_factura='+id_factura;

      PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

      s := 'select id_operador from operador where login = ''' + mainform.login + '''';

      PQueryADO(ModuloBD.qSS_Q2, s, 'o', '');

      id_operador := ModuloBD.qSS_Q2.fieldbyname('id_operador').AsString;
      id_turno    := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora,'
         + 'turno, NUMERO_IP) values ( '
         + id_operador + ','
         + '''' + mainform.login + ''','
         + IntToStr(99) + ','
         + IntToStr(nfactura) + ','
         + '''' + DateToStr(date) + ''','
         + '''Eliminó la factura N° ' + IntToStr(nfactura) + ' sin guía asociada'
         + ' del proveedor ' + proveedor + ''','
         + '''' + TimeToStr(time) + ''','
         + IntToStr(id_turno) + ','
         + '''' + IP + ''')';

      PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

      ModuloBD.bd_sqlserver.CommitTrans;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ModuloBD.bd_sqlserver.RollbackTrans;
         showmessage('Error al grabar registro!');

      end;

   end;

   qss_FactExe.Close;
   qss_FactExe.Open

end;

procedure TUFrmFacturasExenta.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TUFrmFacturasExenta.EditarClick(Sender: TObject);
var
   s:string;
begin

   if not TienePrivilegio(Operador, 274) then begin

         Showmessage('No tiene privilegios para realizar esta operacion.!');
         Exit;

   end;

   if qss_FactExe.RecordCount = 0 then begin

        Showmessage('No existen facturas para editar');
        Exit;

   end;

   s := 'select id_notacredito,id_factura from nota_credito where id_factura='+qss_FactExeid_factura.AsString;
   PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'buscando si existe NC para la factura');

   if not ModuloBD.qSS_Q1.Eof then begin

      Showmessage('Existe una NOTA de CREDITO, asociada a esta factura.'
                  + CHR(13) + 'Solo podra Imprimir la factura.');

      if qss_FactExeobservacion.AsString = 'SIN GUIA' then begin

         Application.CreateForm(TFrmDetFacturaExenta, FrmDetFacturaExenta);

         FrmDetFacturaExenta.tipo := 'Editar';
         FrmDetFacturaExenta.Txt_id_facturaImprimir.Text:=qss_FactExeid_factura.AsString;

         FrmDetFacturaExenta.aceptar.enabled := false;
         FrmDetFacturaExenta.bElimina.enabled := false;
         FrmDetFacturaExenta.Imprimir.enabled := true;

         FrmDetFacturaExenta.showmodal;
         FrmDetFacturaExenta.destroy;

      end;

      Exit;

   end;

   if   qss_FactExeid_factura.AsString <= ''
   then Exit;

   if qss_FactExeobservacion.AsString = 'SIN GUIA' then begin

      if (PuedeEditarDocumento(mainform.login) = false) then begin

         PUEDE_EDITAR := false;
         Application.CreateForm(TfrmClaveEditarDocumento, frmClaveEditarDocumento);
         frmClaveEditarDocumento.showmodal;
         frmClaveEditarDocumento.destroy;

      end;

      if PUEDE_EDITAR = true then begin

         Application.CreateForm(TFrmDetFacturaExenta, FrmDetFacturaExenta);

         FrmDetFacturaExenta.tipo := 'Editar';
         FrmDetFacturaExenta.Txt_id_facturaImprimir.Text:=qss_FactExeid_factura.AsString;

         if not TienePrivilegio(Operador, EDICIONFACTURA) then begin

            FrmDetFacturaExenta.aceptar.enabled := false;
            FrmDetFacturaExenta.bElimina.enabled := false;

         end
         else begin

            FrmDetFacturaExenta.aceptar.enabled := true;
            FrmDetFacturaExenta.bElimina.enabled := true;

         end;

         FrmDetFacturaExenta.showmodal;
         FrmDetFacturaExenta.destroy;

      end;

   end;

end;

procedure TUFrmFacturasExenta.FacturaChange(Sender: TObject);
var
   s, Busqueda : string;
begin

   if   rdb_proveedor.Checked
   then Busqueda := ' and p.NOMBRE like ''%'+Factura.Text+'%'' '
   else Busqueda := ' and f.nfactura like ''%'+Factura.Text+'%'' ';

   s := 'Select f.id_factura,f.nfactura,f.id_proveedor, f.fecha,f.total-f.desc_monto+f.recargo_monto as Total, '
       +'f.observacion, p.rut, p.dv,p.nombre '
       +'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.exenta=1 '
       +Busqueda
       +' order by p.nombre, f.nfactura';

   qss_FactExE.Close;
   qss_FactExE.SQL.CLEAR;
   qss_FactExE.SQL.Add(s);
   qss_FactExe.Open;

end;

procedure TUFrmFacturasExenta.NuevoClick(Sender: TObject);
begin
    Application.CreateForm(TFrmDetFacturaExenta, FrmDetFacturaExenta);
    FrmDetFacturaExenta.tipo := 'Nueva';
    FrmDetFacturaExenta.showmodal;
    FrmDetFacturaExenta.destroy;
end;

procedure TUFrmFacturasExenta.rdb_orden_fechaClick(Sender: TObject);
var
   s, busqueda : string;
begin

   if rdb_orden_fecha.Checked then begin

      busqueda := '';

      if   rdb_proveedor.Checked
      then Busqueda := ' and p.NOMBRE like ''%'+Factura.Text+'%'' '
      else
      if   rdb_factura.Checked
      then Busqueda := ' and f.nfactura like ''%'+Factura.Text+'%'' ';

      s := 'Select f.id_factura,f.nfactura,f.id_proveedor, f.fecha,f.total-f.desc_monto+f.recargo_monto as Total, '
          +'f.observacion, p.rut, p.dv,p.nombre '
          +'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.exenta=1 '
          +Busqueda
          +' order by f.fecha, p.nombre, f.nfactura';

      qss_FactExE.Close;

      qss_FactExE.SQL.CLEAR;

      qss_FactExE.SQL.Add(s);

      qss_FactExe.Open;

   end;

end;

procedure TUFrmFacturasExenta.rdb_orden_nfacturaClick(Sender: TObject);
var
   s, busqueda : string;
begin

   if rdb_orden_nfactura.Checked then begin

      busqueda := '';

      if rdb_proveedor.Checked then
         Busqueda := ' and p.NOMBRE like ''%'+Factura.Text+'%'' '
      else
         if rdb_factura.Checked then
            Busqueda := ' and f.nfactura like ''%'+Factura.Text+'%'' ';

      s := 'Select f.id_factura,f.nfactura,f.id_proveedor, f.fecha,f.total-f.desc_monto+f.recargo_monto as Total, '
          +'f.observacion, p.rut, p.dv,p.nombre '
          +'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.exenta=1 '
          +Busqueda
          +' order by f.nfactura, p.nombre, f.fecha';

      qss_FactExE.Close;

      qss_FactExE.SQL.CLEAR;

      qss_FactExE.SQL.Add(s);

      qss_FactExe.Open;

   end;

end;

procedure TUFrmFacturasExenta.rdb_orden_nombreClick(Sender: TObject);
var
   s, busqueda : string;
begin

   if rdb_orden_nombre.Checked then begin

      busqueda := '';

      if rdb_proveedor.Checked then
         Busqueda := ' and p.NOMBRE like ''%'+Factura.Text+'%'' '
      else
         if rdb_factura.Checked then
            Busqueda := ' and f.nfactura like ''%'+Factura.Text+'%'' ';

      s := 'Select f.id_factura,f.nfactura,f.id_proveedor, f.fecha,f.total-f.desc_monto+f.recargo_monto as Total, '
          +'f.observacion, p.rut, p.dv,p.nombre '
          +'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.exenta=1 '
          +Busqueda
          +' order by p.nombre, f.nfactura, f.fecha';

      qss_FactExE.Close;

      qss_FactExE.SQL.CLEAR;

      qss_FactExE.SQL.Add(s);

      qss_FactExe.Open;

   end;

end;

end.
