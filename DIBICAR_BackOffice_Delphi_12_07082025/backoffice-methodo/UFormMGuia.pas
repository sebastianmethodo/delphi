unit UFormMGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Menus, Sndkey32,
  shared, ufrmutilitarios, uGuias, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFormMGuia = class(TForm)
    DBOrden: TDBGrid;
    GroupBox1: TGroupBox;
    DOrden: TDataSource;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    BtnSalir: TcxButton;
    Editar1: TMenuItem;
    Imprimir1: TMenuItem;
    Salir1: TMenuItem;
    Guia: TEdit;
    Borrar: TcxButton;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    N1: TMenuItem;
    Ayuda1: TMenuItem;
    Borrar1: TMenuItem;
    qSS_QLlena: TADOQuery;
    qSS_QOrden: TADOQuery;
    qSS_QOrdenid_guia: TAutoIncField;
    qSS_QOrdennguia: TWideStringField;
    qSS_QOrdenid_mov: TIntegerField;
    qSS_QOrdenid_orden: TIntegerField;
    qSS_QOrdenfecha: TDateField;
    qSS_QOrdenestado: TStringField;
    qSS_QOrdenid_factura: TIntegerField;
    qSS_QOrdenestado2: TIntegerField;
    qSS_QOrdenrut: TIntegerField;
    qSS_QOrdennombre: TWideStringField;
    qSS_QOrdenid_proveedor: TAutoIncField;
    qSS_QOrdendv: TWideStringField;
    qSS_QOrdenid_guiacentralizador: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure GuiaExit(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure GuiaChange(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure GuiaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBOrdenKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var

  FormMGuia: TFormMGuia;
  CierraVentana: Boolean;

implementation

uses UFormEOrd, UFormNuevaGuia, UFormEdGuia, MAIN, DmBD, UfrmNuevaGuia, DecGral;

{$R *.DFM}

procedure TFormMGuia.NuevoClick(Sender: TObject);
begin

   Application.CreateForm(TFormNuevaGuia, FormNuevaGuia);
   FormNuevaGuia.ShowModal;
   FormNuevaGuia.Destroy;

end;

procedure TFormMGuia.FormActivate(Sender: TObject);
begin
  CierraVentana := False;

  qSS_QOrden.close;
  qSS_QOrden.open;
end;

procedure TFormMGuia.EditarClick(Sender: TObject);
begin
  if not TienePrivilegio(Operador, 274) then
  begin
    Showmessage('No tiene privilegios para realizar esta operacion.!');
    exit;
  end;

  If (DBOrden.fields[0].AsString = '') then
  begin
    Showmessage('No hay guia para editar');
    exit;
  end;

  Application.CreateForm(TfrmGuias, frmGuias);
  frmGuias.sTipo := 'EDICION';
  frmGuias.txt_Guia.text := trim(qSS_QOrdenid_guia.AsString);
  frmGuias.txt_NumeroGuia.text := trim(qSS_QOrdennguia.AsString);
  frmGuias.eid_mov.text := qSS_QOrdenid_mov.AsString;

  If (DBOrden.fields[6].AsString = '0') or (DBOrden.fields[6].AsString = '1')
  then
  begin
    frmGuias.Caption := 'Guia de Despacho (Con Orden de Compra)';
    frmGuias.btn_Agrega.Enabled := true;
    frmGuias.btn_Elimina.Enabled := true;
    frmGuias.btn_Grabar.Enabled := true;
    frmGuias.ShowModal;
    frmGuias.Destroy;
  end
  else if (DBOrden.fields[6].AsString = '5') then
  begin
    frmGuias.Destroy;

    Application.CreateForm(TFrmNuevaGuia, FrmNuevaGuia);
    FrmNuevaGuia.txt_nguia.text := trim(DBOrden.fields[0].AsString);
    FrmNuevaGuia.txt_guia_recepcionada.text := trim(DBOrden.fields[0].AsString);
    FrmNuevaGuia.txt_guia_recepcionada.visible := true;
    FrmNuevaGuia.lbl_guia_recepcionada.visible := true;
    FrmNuevaGuia.btn_Agrega.Enabled := true;
    FrmNuevaGuia.btn_Elimina.Enabled := true;
    FrmNuevaGuia.btn_Graba.Enabled := true;

    FrmNuevaGuia.txt_id_guia_recepcionada.text := DBOrden.fields[5].AsString;

    PQueryADO(ModuloBD.qSS_Q1,
      'SELECT id_guiacentralizador from guia WHERE id_guia=''' +
      FrmNuevaGuia.txt_id_guia_recepcionada.text + '''', 'o',
      'selec guia original');
    If not ModuloBD.qSS_Q1.eof then
    begin
      FrmNuevaGuia.txt_id_guia_original.text :=
        trim(ModuloBD.qSS_Q1.fieldbyname('id_guiacentralizador').AsString);
    end
    else
      FrmNuevaGuia.txt_id_guia_original.text := '';

    FrmNuevaGuia.ShowModal;
    FrmNuevaGuia.Destroy;
  end
  else
  begin
    frmGuias.btn_Agrega.Enabled := False;
    frmGuias.btn_Elimina.Enabled := False;
    frmGuias.btn_Grabar.Enabled := False;

    frmGuias.ShowModal;
    frmGuias.Destroy;
  end;
end;

procedure TFormMGuia.BorrarClick(Sender: TObject);
var

   coma, id_guia, id_proveedor, id_articulo_eliminado, nguia, id_mov_eliminado, squery, id_orden, id_operador, aux5,
   aux, aux6, s, id_bodega, bod_origen, bod_destino: string;

   cantidad, precio, aux2, aux3, aux4, aux7, invxcompra, cantidad_eliminada, inv_x_compra, impuesto2, precio_unit,
   cpp_anterior, en_stock, Saldo_en_bodega, total_dma, CostoArtant, CostoArt, stock_ant, CantActual,
   SaldoBodega : real;

   Id_Mov, i, bodega_origen, bodega_destino, id_centro_ingreso, movimiento, id_turno, id_mov_guia : integer;

begin

   if not TienePrivilegio(Operador, 275) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   if qSS_QOrden.RecordCount = 0 then begin

      Showmessage('No hay guias para borrar');
      exit;

   end;

   id_guia  := qSS_QOrdenid_guia.AsString;
   id_orden := qSS_QOrdenid_orden.AsString;

   VALOR_RESPUESTA := MessageDlg('¿Eliminar Guia ' + qSS_QOrdennguia.AsString + ' ?', mtConfirmation, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

      Exit;

   end;

   if qSS_QOrdenid_factura.AsInteger > 0 then begin

       s := 'Select nfactura from factura where id_factura='+qSS_QOrdenid_factura.AsString;
       PQueryADO(ModuloBD.qSS, s, 'o', 'Busco NFactura');

       if not ModuloBD.qSS.eof then begin

          Showmessage('Primero debe borrar factura asociada Nº '+ModuloBD.qSS.fieldbyname('nfactura').AsString);

          exit;

       end;

   end;

   PQueryADO(ModuloBD.qSS_Q1, 'SELECT id_mov, nguia FROM guia WHERE id_guia='+id_guia, 'o', 'Borrando guia sin orden');

   id_mov_eliminado := ModuloBD.qSS_Q1.fieldbyname('id_mov').AsString;
   nguia            := ModuloBD.qSS_Q1.fieldbyname('nguia').AsString;
   id_mov_guia      := ModuloBD.qSS_Q1.FieldByName('id_mov').AsInteger;

   if id_mov_eliminado = '' then begin

       Showmessage(' No fue posible realizar la operacion. ' + chr(13) + ' Favor, Comuniquese con soporre');

       PQueryADO(ModuloBD.qSS_Q1, 'DELETE FROM guia WHERE id_guia='+id_guia, 'e', 'Borrando guia sin orden');

       PQueryADO(ModuloBD.qSS_Q1, 'DELETE FROM detalle_guia WHERE id_guia='+id_guia, 'e', 'Borrando guia sin orden');

       s := 'update orden set estado=''N'', guia=NULL where id_orden = ' + id_orden;
       PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Desasociando la guia de la OC');

       exit;

   end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into movart (tipo, fecha, descripcion, id_comision, centralizado) values ('
         + '39,'
         + '''' + DateToStr(date) + ''','
         + '''Eliminación Guia'','
         + ''''+ID_COMISION_CENTRALIZADO+''','
         + '1)';

      PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

      Id_Mov := ModuloBD.qSS.fieldbyname('ultimo').AsInteger;

      PQueryADO(ModuloBD.qSS_Q2, 'SELECT id_articulo, cantidad2 FROM detalle_guia WHERE id_guia='+id_guia, 'o', '');

      while not ModuloBD.qSS_Q2.eof do begin

         id_articulo_eliminado := ModuloBD.qSS_Q2.fieldbyname('id_articulo').AsString;

         s := 'select id_bodega from articulo where id_articulo='+id_articulo_eliminado;
         PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

         id_bodega := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsString;

         s := 'select top 1 preciounit, costounit, costounitant, enstock, saldo, stockant, total, id_bodega, id_centroingreso, bdestino, id_bodorigen, borigen, id_boddestino '
             +'from detmovart where id_articulo='+id_articulo_eliminado+' and id_bodega='+id_bodega
             +' order by id_detmovart desc';
         PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

         CantActual        := ModuloBD.qSS_Q1.FieldByName('enstock').AsFloat;
         SaldoBodega       := ModuloBD.qSS_Q1.FieldByName('saldo').AsFloat;
         precio_unit       := ModuloBD.qSS_Q1.FieldByName('preciounit').AsFloat;
         CostoPP           := ModuloBD.qSS_Q1.FieldByName('costounit').AsFloat;
         bodega_origen     := ModuloBD.qSS_Q1.FieldByName('id_bodorigen').AsInteger;
         bodega_destino    := ModuloBD.qSS_Q1.FieldByName('id_boddestino').AsInteger;
         id_centro_ingreso := ModuloBD.qSS_Q1.FieldByName('id_centroingreso').AsInteger;
         bod_origen        := ModuloBD.qSS_Q1.FieldByName('borigen').AsString;
         bod_destino       := ModuloBD.qSS_Q1.FieldByName('bdestino').AsString;
         id_bodega         := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsString;

         s := 'select Cant from detmovart where id_articulo='+id_articulo_eliminado+' and id_mov='+IntToStr(id_mov_guia);
         PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

         cantidad_eliminada := ModuloBD.qSS_Q1.FieldByName('cant').AsFloat;
         en_stock           := CantActual - cantidad_eliminada;
         movimiento         := -1;
         Saldo_en_bodega    := SaldoBodega - cantidad_eliminada;
         total_dma          := cantidad_eliminada * CostoPP;

         CostoArt    := CostoPP;
         CostoArtant := CostoArt;
         stock_ant   := Saldo_en_bodega;

         squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega, id_centroingreso, borigen, bdestino) values ('
                 + IntToStr(Id_Mov) + ', '
                 + IntToStr(39) + ', '
                 + nguia + ', '
                 + id_articulo_eliminado + ', '
                 + n2bd(precio_unit) + ', '
                 + n2bd(cantidad_eliminada) + ', '
                 + n2bd(en_stock) + ', '
                 + IntToStr(bodega_origen) + ', '
                 + IntToStr(bodega_destino) + ', '
                 + IntToStr(movimiento) + ', '
                 + FloatToStr(Saldo_en_bodega) + ', '
                 + '0, '
                 + n2bd(cantidad_eliminada) + ', '
                 + Format('%12.2f', [total_dma]) + ', '
                 + Format('%12.2f', [cpp_anterior]) + ', '
                 + Format('%12.2f', [CostoArt]) + ', '
                 + Format('%12.2f', [stock_ant]) + ','
                 + id_bodega + ', '
                 + IntToStr(id_centro_ingreso) + ', '
                 + '''[R]-Elimina #Guia: ' + nguia + ''', '
                 + '''' + bod_destino + ''''
                 + ')';
         PQueryADO(ModuloBD.qSS_Q1, squery, 'e', '');

         s := 'update articulo set precio = ' + Format('%12.2f', [CostoArt]) + ', subida_cloud = 0 '
            + 'where id_articulo = ' + id_articulo_eliminado;
         PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Actualiza valor del articulo');

         s := 'update stock_bodega set subida_cloud = 0, cantidad = cantidad - ' + n2bd(cantidad_eliminada)
            + ' where id_articulo = ' + id_articulo_eliminado
            + ' and id_bodega = ' + id_bodega;
         PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Actualizando los saldos en bodega compra');

         s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [CostoArt]) + ',' + ' subida_cloud = 0, stock_total_oculto = ' + Format('%12.2f', [en_stock])
            + ' where id_mov = ' + IntToStr(Id_Mov) + ' and id_articulo = ' + id_articulo_eliminado;
         PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Actualizando campos ocultos de la detmovart');


         ModuloBD.qSS_Q2.next;

      end;

      PQueryADO(ModuloBD.qSS_Q1, 'DELETE FROM guia WHERE id_guia='+id_guia, 'e', 'Borrando guia sin orden');

      PQueryADO(ModuloBD.qSS_Q1, 'DELETE FROM detalle_guia WHERE id_guia='+id_guia, 'e', 'Borrando guia sin orden');

      // DESASOCIAR LA GUIA DE LA ORDEN DE COMPRA
      s := 'update orden set estado=''N'', guia=NULL where id_orden='+id_orden;
      PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Desasociando la guia de la OC');

      // transaccion
      PQueryADO(ModuloBD.qSS_Q1, 'select id_operador from operador where login='''+mainform.login+'''', 'o', '');

      id_operador := ModuloBD.qSS_Q1.fieldbyname('id_operador').AsString;
      id_turno    := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      s := 'insert into operador_transaccion(id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, NUMERO_IP) values('
         + id_operador + ', '
         + '''' + MainForm.login + ''', '
         + IntToStr(6) + ','
         + nguia + ','
         + '''' + FechaBD(Date) + ''','
         + '''Eliminó la guia guia N° ' + nguia + ' con Orden asociada N°  '+ id_orden
         + ' del proveedor ' + id_proveedor + ''','
         + '''' + TimeToStr(Time) + ''','
         + IntToStr(id_turno) + ','
         + '''' + IP + ''')';

      PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

      ModuloBD.bd_sqlserver.CommitTrans;

      qSS_QOrden.close;
      qSS_QOrden.open;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ModuloBD.bd_sqlserver.RollbackTrans;

         showmessage('Error al grabar registro!');

      end;

   end;

end;

procedure TFormMGuia.GuiaExit(Sender: TObject);
var
  coma: string;
  i, code: integer;
begin
  val(Guia.text, i, code);
  coma := char(39);
  if code <> 0 then
  begin
    Guia.Clear;
    exit;
  end;

  if qSS_QOrden.RecordCount <= 0 then
  begin
    Guia.Clear;
  end;

end;

procedure TFormMGuia.BtnSalirClick(Sender: TObject);
var
  s: string;
begin
  // s:='update sesiones_abiertas set campo7="0"';
  s := habilita_campos;
  PQueryADO(ModuloBD.qSS_QCierraFn, s, 'e', '');

  { s:='update conecciones set subestado2=0 where upper(nombre_pc) = "'+UpperCase(PC_NAME)+'"';
    PQuery(ModuloBD.QCierraFn,s,'e',''); }

  CierraVentana := true;
  qSS_QOrden.close;
  ModuloBD.qSS_QBorr.close;
  ModuloBD.qSS_QLlena.close;
  modalresult := 1;

end;

procedure TFormMGuia.GuiaChange(Sender: TObject);
begin
  if Guia.text = '' then
  begin
    qSS_QOrden.close;
    qSS_QOrden.sql.text :=
      'select g.id_guia,g.nguia,g.id_mov,g.id_orden,g.fecha,' +
      'CASE g.estado2 ' + 'WHEN 0 THEN ' + quotedstr('RECEPCION') +
      'WHEN 1 THEN ' + quotedstr('ACEPTADA') + 'WHEN 2 THEN ' +
      quotedstr('ENVIADA') + 'WHEN 3 THEN ' + quotedstr('FACTURADA') +
      'WHEN 4 THEN ' + quotedstr('FACTURADA/ENVIADA') + 'WHEN 5 THEN ' +
      quotedstr('RECIBIDA DESDE EASYCLOUD') + 'END  as estado  , ' +
      'g.id_factura,g.estado2, ' +
      'p.rut,p.nombre,p.id_proveedor,p.dv, g.id_guiacentralizador ' +
      'from orden o,guia g,proveedor p ' + ' where g.id_orden=o.id_orden ' +
      'and o.id_proveedor=p.id_proveedor and g.estado2 in(0,1,5)' +
      ' order by p.nombre,g.nguia';
    qSS_QOrden.open;

    exit;

  end;
  qSS_QOrden.close;

  if RadioButton1.Checked then
  begin
    qSS_QOrden.sql.text :=
      'select g.id_guia,g.nguia,g.id_mov,g.id_orden,g.fecha,' +
      'CASE g.estado2 ' + 'WHEN 0 THEN ' + quotedstr('RECEPCION') +
      'WHEN 1 THEN ' + quotedstr('ACEPTADA') + 'WHEN 2 THEN ' +
      quotedstr('ENVIADA') + 'WHEN 3 THEN ' + quotedstr('FACTURADA') +
      'WHEN 4 THEN ' + quotedstr('FACTURADA/ENVIADA') + 'WHEN 5 THEN ' +
      quotedstr('RECIBIDA DESDE EASYCLOUD') + 'END  as estado  , ' +
      'g.id_factura,g.estado2, ' +
      'p.rut,p.nombre,p.id_proveedor,p.dv, g.id_guiacentralizador ' +
      'from orden o,guia g,proveedor p ' + ' where g.id_orden=o.id_orden ' +
      'and o.id_proveedor=p.id_proveedor and g.estado2 in(0,1,5)' +
      ' and p.nombre like ' + quotedstr(Guia.text + '%') +
      ' order by p.nombre,g.nguia';

  end;

  if RadioButton2.Checked then
  begin
    qSS_QOrden.sql.text :=
      'select g.id_guia,g.nguia,g.id_mov,g.id_orden,g.fecha,' +
      'CASE g.estado2 ' + 'WHEN 0 THEN ' + quotedstr('RECEPCION') +
      'WHEN 1 THEN ' + quotedstr('ACEPTADA') + 'WHEN 2 THEN ' +
      quotedstr('ENVIADA') + 'WHEN 3 THEN ' + quotedstr('FACTURADA') +
      'WHEN 4 THEN ' + quotedstr('FACTURADA/ENVIADA') + 'WHEN 5 THEN ' +
      quotedstr('RECIBIDA DESDE EASYCLOUD') + 'END  as estado  , ' +
      'g.id_factura,g.estado2, ' +
      'p.rut,p.nombre,p.id_proveedor,p.dv, g.id_guiacentralizador ' +
      'from orden o,guia g,proveedor p ' + ' where g.id_orden=o.id_orden ' +
      'and o.id_proveedor=p.id_proveedor and g.estado2 in(0,1,5)' +
      ' and g.NGuia like' + quotedstr(Guia.text + '%') +
      ' order by p.nombre,g.nguia';

  end;
  qSS_QOrden.open;

end;

procedure TFormMGuia.RadioButton1Click(Sender: TObject);
begin
    qSS_QOrden.close;
    qSS_QOrden.sql.text :=
      'select g.id_guia,g.nguia,g.id_mov,g.id_orden,g.fecha,' +
      'CASE g.estado2 ' + 'WHEN 0 THEN ' + quotedstr('RECEPCION') +
      'WHEN 1 THEN ' + quotedstr('ACEPTADA') + 'WHEN 2 THEN ' +
      quotedstr('ENVIADA') + 'WHEN 3 THEN ' + quotedstr('FACTURADA') +
      'WHEN 4 THEN ' + quotedstr('FACTURADA/ENVIADA') + 'WHEN 5 THEN ' +
      quotedstr('RECIBIDA DESDE EASYCLOUD') + 'END  as estado  , ' +
      'g.id_factura,g.estado2, ' +
      'p.rut,p.nombre,p.id_proveedor,p.dv, g.id_guiacentralizador ' +
      'from orden o,guia g,proveedor p ' + ' where g.id_orden=o.id_orden ' +
      'and o.id_proveedor=p.id_proveedor and g.estado2 in(0,1,5)' +
      ' order by p.nombre,g.nguia';
    qSS_QOrden.open;
end;

procedure TFormMGuia.RadioButton2Click(Sender: TObject);
begin
    qSS_QOrden.close;
    qSS_QOrden.sql.text :=
      'select g.id_guia,g.nguia,g.id_mov,g.id_orden,g.fecha,' +
      'CASE g.estado2 ' + 'WHEN 0 THEN ' + quotedstr('RECEPCION') +
      'WHEN 1 THEN ' + quotedstr('ACEPTADA') + 'WHEN 2 THEN ' +
      quotedstr('ENVIADA') + 'WHEN 3 THEN ' + quotedstr('FACTURADA') +
      'WHEN 4 THEN ' + quotedstr('FACTURADA/ENVIADA') + 'WHEN 5 THEN ' +
      quotedstr('RECIBIDA DESDE EASYCLOUD') + 'END  as estado  , ' +
      'g.id_factura,g.estado2, ' +
      'p.rut,p.nombre,p.id_proveedor,p.dv, g.id_guiacentralizador ' +
      'from orden o,guia g,proveedor p ' + ' where g.id_orden=o.id_orden ' +
      'and o.id_proveedor=p.id_proveedor and g.estado2 in(0,1,5)' +
      ' order by g.nguia,p.nombre';
    qSS_QOrden.open;
end;

procedure TFormMGuia.GuiaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBOrden.SetFocus;
end;

procedure TFormMGuia.DBOrdenKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
  begin
    if qSS_QOrdennguia.AsString < '' then
    begin
      Showmessage('No hay guia para editar');
      exit;
    end;
    FormEdGuia.ShowModal;
  end;
end;

procedure TFormMGuia.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFormMGuia.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (CanClose) and not(CierraVentana) then
  begin
    Application.Title := 'METHODO S.A';
    Showmessage('Favor, cierre la ventana de Guías de forma correcta.' + chr(13)
      + '                          ¡¡Muchas Gracias!!');
    CanClose := False;
  end;
end;

end.
