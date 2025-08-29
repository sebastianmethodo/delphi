unit frmMGuiasSinOrden;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, ExtCtrls, Buttons, Db, DBGrids, Sndkey32,
  Menus, shared, ufrmutilitarios, decgral, AdvObj, BaseGrid, AdvGrid,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TfrmMGuiaSinOrden = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    RadioGroup1: TRadioGroup;
    rb_numero: TRadioButton;
    rb_prov: TRadioButton;
    rb_fecha: TRadioButton;
    rb_estado: TRadioButton;
    Panel1: TPanel;
    Nuevo: TcxButton;
    Editar: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    SG1: TStringGrid;
    GroupBox1: TGroupBox;
    buscador: TEdit;
    Bguia: TRadioButton;
    Bnombre: TRadioButton;
    procedure FormShow(Sender: TObject);
    procedure BorraCeldas;
    procedure rb_numeroClick(Sender: TObject);
    procedure rb_provClick(Sender: TObject);
    procedure rb_fechaClick(Sender: TObject);
    procedure rb_estadoClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure buscadorChange(Sender: TObject);
    procedure BguiaClick(Sender: TObject);
    procedure BnombreClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMGuiaSinOrden: TfrmMGuiaSinOrden;
  CostoPP: real;
  CierraVentana: Boolean;

implementation

uses UFormMGuia, UfrmNuevaGuia, dmbd, uguias, Main, uClaveEditarDocumento;

{$R *.DFM}

procedure TfrmMGuiaSinOrden.BguiaClick(Sender: TObject);
begin
  if Bguia.Checked = true then
  begin
    buscador.Text := '';
    Bnombre.Checked := False;
  end;

end;

procedure TfrmMGuiaSinOrden.BnombreClick(Sender: TObject);
begin

  if Bnombre.Checked = true then
  begin
    buscador.Text := '';
    Bguia.Checked := False;
  end;

end;

procedure TfrmMGuiaSinOrden.BorraCeldas;
var
  i: integer;
begin
  For i := 0 to SG1.rowcount - 1 do
    SG1.Rows[i].clear;

  SG1.rowcount := 0;
end;

procedure TfrmMGuiaSinOrden.FormShow(Sender: TObject);
var
  orden, s: string;
  estado: string;
begin
  BorraCeldas;

  orden := '';
  SG1.ColWidths[0] := 200;

  If rb_numero.Checked then
    orden := ' ORDER BY nguia desc'
  else if rb_prov.Checked then
    orden := ' ORDER BY nombre'
  else if rb_fecha.Checked then
    orden := ' ORDER BY g.fecha desc'
    // orden:=' ORDER BY fecha desc'
  else if rb_estado.Checked then
    orden := ' ORDER BY estado2';

  with ModuloBD.qSS do
  begin
    sql.clear;
    if not rb_fecha.Checked then
    begin
      sql.Add(' SELECT g.ID_GUIA, (g.NGUIA ) as NGUIA, g.ID_ORDEN, ' +
        ' g.FECHA, g.ESTADO2, p.nombre,p.rut,p.dv ' +
        ' FROM guia g LEFT JOIN proveedor p ON (g.id_proveedor=p.id_proveedor)'
        + ' WHERE g.id_orden is null or g.id_orden=''0''' + orden +
        ', g.fecha desc');

    end
    else
    begin
      sql.Add(' SELECT g.ID_GUIA, (g.NGUIA ) as NGUIA, g.ID_ORDEN, ' +
        ' g.FECHA, g.ESTADO2, p.nombre,p.rut,p.dv ' +
        ' FROM guia g LEFT JOIN proveedor p ON (g.id_proveedor=p.id_proveedor)'
        + ' WHERE g.id_orden is null or g.id_orden=''0''' + orden);

    end;
    s := sql.Text;
    open;

    while not eof do
    begin
      If (trim(SG1.cells[0, 0]) = '') and
        ((fieldbyname('estado2').asinteger = 0) or
        (fieldbyname('estado2').asinteger = 1) or
        (fieldbyname('estado2').asinteger = 5)) then
      begin

        SG1.cells[0, 0] := fieldbyname('nguia').asstring;
        SG1.cells[1, 0] := fieldbyname('nombre').asstring;
        SG1.cells[2, 0] := fieldbyname('rut').asstring + '-' +
          fieldbyname('DV').asstring;
        SG1.cells[3, 0] := fieldbyname('fecha').asstring;

        If fieldbyname('estado2').asinteger = 0 then
          SG1.cells[4, 0] := 'RECEPCION'
        else if fieldbyname('estado2').asinteger = 1 then
          SG1.cells[4, 0] := 'ACEPTADA'
        else if fieldbyname('estado2').asinteger = 2 then
          SG1.cells[4, 0] := 'ENVIADA'
        else if fieldbyname('estado2').asinteger = 3 then
          SG1.cells[4, 0] := 'FACTURADA'
        else if fieldbyname('estado2').asinteger = 4 then
          SG1.cells[4, 0] := 'FACTURADA/ENVIADA'
        else if fieldbyname('estado2').asinteger = 5 then
          SG1.cells[4, 0] := 'RECIBIDA DESDE EASYCLOUD';

        SG1.cells[5, 0] := fieldbyname('id_guia').asstring;
      end
      else if (fieldbyname('estado2').asinteger = 0) or
        (fieldbyname('estado2').asinteger = 1) or
        (fieldbyname('estado2').asinteger = 5) then
      begin

        SG1.rowcount := SG1.rowcount + 1;
        SG1.cells[0, SG1.rowcount - 1] := fieldbyname('nguia').asstring;
        SG1.cells[1, SG1.rowcount - 1] := fieldbyname('nombre').asstring;
        SG1.cells[2, SG1.rowcount - 1] := fieldbyname('rut').asstring + '-' +
          fieldbyname('DV').asstring;
        SG1.cells[3, SG1.rowcount - 1] := fieldbyname('fecha').asstring;
        estado := IntToStr(fieldbyname('estado2').asinteger);

        If fieldbyname('estado2').asinteger = 0 then
          SG1.cells[4, SG1.rowcount - 1] := 'RECEPCION'
        else if fieldbyname('estado2').asinteger = 1 then
          SG1.cells[4, SG1.rowcount - 1] := 'ACEPTADA'
        else if fieldbyname('estado2').asinteger = 2 then
          SG1.cells[4, SG1.rowcount - 1] := 'ENVIADA'
        else if fieldbyname('estado2').asinteger = 3 then
          SG1.cells[4, SG1.rowcount - 1] := 'FACTURADA'
        else if fieldbyname('estado2').asinteger = 4 then
          SG1.cells[4, SG1.rowcount - 1] := 'FACTURADA/ENVIADA'
        else if fieldbyname('estado2').asinteger = 5 then
          SG1.cells[4, SG1.rowcount - 1] := 'RECIBIDA DESDE EASYCLOUD';

        SG1.cells[5, SG1.rowcount - 1] := fieldbyname('id_guia').asstring;
      end;

      next;
    end;

  end;
end;

procedure TfrmMGuiaSinOrden.rb_numeroClick(Sender: TObject);
begin
  FormShow(Sender);
end;

procedure TfrmMGuiaSinOrden.rb_provClick(Sender: TObject);
begin
  FormShow(Sender);
end;

procedure TfrmMGuiaSinOrden.rb_fechaClick(Sender: TObject);
begin
  FormShow(Sender);
end;

procedure TfrmMGuiaSinOrden.rb_estadoClick(Sender: TObject);
begin
  FormShow(Sender);
end;

procedure TfrmMGuiaSinOrden.NuevoClick(Sender: TObject);
begin

   Application.CreateForm(TFrmNuevaGuia, FrmNuevaGuia);

   FrmNuevaGuia.txt_guia_recepcionada.visible := False;
   FrmNuevaGuia.lbl_guia_recepcionada.visible := False;

   FrmNuevaGuia.txt_id_guia_original.Text := '';
   FrmNuevaGuia.txt_id_guia_recepcionada.Text := '';

   FrmNuevaGuia.ShowModal;
   FrmNuevaGuia.destroy;

end;

procedure TfrmMGuiaSinOrden.BtnSalirClick(Sender: TObject);
var
  s: string;
begin

  s := habilita_campos;
  PQueryADO(ModuloBD.Qss_QCierraFn, s, 'e', '');
  CierraVentana := true;

  close;

end;

procedure TfrmMGuiaSinOrden.buscadorChange(Sender: TObject);
var
  orden, estado, filtroguia, s, prueba: String;
begin
  BorraCeldas;

  if Bnombre.Checked = true then
  begin
    filtroguia := ' and p.nombre like ''%' + buscador.Text + '%'' ';
  end;

  if Bguia.Checked = true then
  begin
    filtroguia := ' and NGUIA like ''%' + buscador.Text + '%'' ';
  end;

  If rb_numero.Checked then
    orden := ' ORDER BY nguia desc'
  else if rb_prov.Checked then
    orden := ' ORDER BY nombre'
  else if rb_fecha.Checked then
    orden := ' ORDER BY fecha desc'
  else if rb_estado.Checked then
    orden := ' ORDER BY estado2';

  with ModuloBD.qSS do
  begin
    sql.clear;
    sql.Add(' SELECT g.ID_GUIA, (g.NGUIA + 0) as NGUIA, g.ID_ORDEN, ' +
      ' g.FECHA, g.ESTADO2, p.nombre,p.rut,p.dv ' +
      ' FROM guia g LEFT JOIN proveedor p ON (g.id_proveedor=p.id_proveedor)' +
      ' WHERE g.id_orden is null ' + filtroguia + 'or g.id_orden=''0'' ' + orden
      + ', g.fecha desc');

    s := sql.Text;
    open;

    while not eof do
    begin
      If (trim(SG1.cells[0, 0]) = '') and
        ((fieldbyname('estado2').asinteger = 0) or
        (fieldbyname('estado2').asinteger = 1) or
        (fieldbyname('estado2').asinteger = 5)) then
      begin

        SG1.cells[0, 0] := fieldbyname('nguia').asstring;
        SG1.cells[1, 0] := fieldbyname('nombre').asstring;
        SG1.cells[2, 0] := fieldbyname('rut').asstring + '-' +
          fieldbyname('DV').asstring;
        SG1.cells[3, 0] := fieldbyname('fecha').asstring;

        If fieldbyname('estado2').asinteger = 0 then
          SG1.cells[4, 0] := 'RECEPCION'
        else if fieldbyname('estado2').asinteger = 1 then
          SG1.cells[4, 0] := 'ACEPTADA'
        else if fieldbyname('estado2').asinteger = 2 then
          SG1.cells[4, 0] := 'ENVIADA'
        else if fieldbyname('estado2').asinteger = 3 then
          SG1.cells[4, 0] := 'FACTURADA'
        else if fieldbyname('estado2').asinteger = 4 then
          SG1.cells[4, 0] := 'FACTURADA/ENVIADA'
        else if fieldbyname('estado2').asinteger = 5 then
          SG1.cells[4, 0] := 'RECIBIDA DESDE EASYCLOUD';

        SG1.cells[5, 0] := fieldbyname('id_guia').asstring;
      end
      else if (fieldbyname('estado2').asinteger = 0) or
        (fieldbyname('estado2').asinteger = 1) or
        (fieldbyname('estado2').asinteger = 5) then
      begin

        SG1.rowcount := SG1.rowcount + 1;
        SG1.cells[0, SG1.rowcount - 1] := fieldbyname('nguia').asstring;
        SG1.cells[1, SG1.rowcount - 1] := fieldbyname('nombre').asstring;
        SG1.cells[2, SG1.rowcount - 1] := fieldbyname('rut').asstring + '-' +
          fieldbyname('DV').asstring;
        SG1.cells[3, SG1.rowcount - 1] := fieldbyname('fecha').asstring;
        estado := IntToStr(fieldbyname('estado2').asinteger);

        If fieldbyname('estado2').asinteger = 0 then
          SG1.cells[4, SG1.rowcount - 1] := 'RECEPCION'
        else if fieldbyname('estado2').asinteger = 1 then
          SG1.cells[4, SG1.rowcount - 1] := 'ACEPTADA'
        else if fieldbyname('estado2').asinteger = 2 then
          SG1.cells[4, SG1.rowcount - 1] := 'ENVIADA'
        else if fieldbyname('estado2').asinteger = 3 then
          SG1.cells[4, SG1.rowcount - 1] := 'FACTURADA'
        else if fieldbyname('estado2').asinteger = 4 then
          SG1.cells[4, SG1.rowcount - 1] := 'FACTURADA/ENVIADA'
        else if fieldbyname('estado2').asinteger = 5 then
          SG1.cells[4, SG1.rowcount - 1] := 'RECIBIDA DESDE EASYCLOUD';

        SG1.cells[5, SG1.rowcount - 1] := fieldbyname('id_guia').asstring;
      end;

      next;
    end;

  end;

end;

procedure TfrmMGuiaSinOrden.EditarClick(Sender: TObject);
begin

   if not TienePrivilegio(Operador, 274) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   if trim(SG1.cells[0, SG1.Row]) = '' then begin

      Showmessage('No hay guia para editar');
      exit;

   end;

   if (PuedeEditarDocumento(mainform.login) = False) then begin

      PUEDE_EDITAR := False;

      Application.CreateForm(TfrmClaveEditarDocumento, frmClaveEditarDocumento);
      frmClaveEditarDocumento.ShowModal;
      frmClaveEditarDocumento.destroy;

   end;

   if PUEDE_EDITAR = true then begin

      if (SG1.cells[4, SG1.Row] = 'RECIBIDA DESDE EASYCLOUD') then begin

         Application.CreateForm(TFrmNuevaGuia, FrmNuevaGuia);

         FrmNuevaGuia.txt_nguia.Text                := trim(SG1.cells[0, SG1.Row]);
         FrmNuevaGuia.txt_guia_recepcionada.Text    := trim(SG1.cells[0, SG1.Row]);
         FrmNuevaGuia.txt_guia_recepcionada.visible := true;
         FrmNuevaGuia.lbl_guia_recepcionada.visible := true;
         FrmNuevaGuia.btn_Agrega.Enabled            := true;
         FrmNuevaGuia.btn_Elimina.Enabled           := true;
         FrmNuevaGuia.btn_Graba.Enabled             := true;

         FrmNuevaGuia.txt_id_guia_recepcionada.Text := SG1.cells[5, SG1.Row];

         PQueryADO(ModuloBD.qSS_Q1, 'SELECT id_guiacentralizador from guia WHERE id_guia = ' + FrmNuevaGuia.txt_id_guia_recepcionada.Text, 'o', '');

         if   not(ModuloBD.qSS_Q1.eof)
         then FrmNuevaGuia.txt_id_guia_original.Text := trim(ModuloBD.qSS_Q1.fieldbyname('id_guiacentralizador').asstring)
         else FrmNuevaGuia.txt_id_guia_original.Text := '';

         FrmNuevaGuia.ShowModal;

         FrmNuevaGuia.destroy;

      end
      else begin

         Application.CreateForm(TfrmGuias, frmGuias);

         frmGuias.sTipo               := 'EDICION';
         frmGuias.txt_Guia.Text       := trim(SG1.cells[5, SG1.Row]);
         frmGuias.txt_NumeroGuia.Text := trim(SG1.cells[0, SG1.Row]);
         frmGuias.btn_Agrega.Enabled  := true;
         frmGuias.btn_Elimina.Enabled := true;
         frmGuias.btn_Grabar.Enabled  := true;

         frmGuias.ShowModal;

         frmGuias.destroy;

      end;

   end;

end;


procedure TfrmMGuiaSinOrden.BorrarClick(Sender: TObject);
var

   id_guia, id_proveedor, id_articulo_eliminado, nguia, id_mov_eliminado, squery, id_operador, aux5, aux, aux6,
   s, id_bodega, bod_origen, bod_destino : string;

   cantidad, precio, aux2, aux3, aux4, aux7, invxcompra, cantidad_eliminada, inv_x_compra, impuesto2, precio_unit,
   cpp_anterior, en_stock, Saldo_en_bodega, total_dma, CostoArtant, CostoArt, stock_ant, CantActual, SaldoBodega : real;

   Id_Mov, bodega_origen, bodega_destino, id_centro_ingreso, movimiento, id_turno, id_mov_guia : integer;

   sqlOK : Boolean;

begin

   if not TienePrivilegio(Operador, 275) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   if (SG1.rowcount = 1) and (SG1.cells[0, 0] = '') then begin

      Showmessage('¡No existen guías para eliminar!');
      exit;

   end;

   VALOR_RESPUESTA := MessageDlg('VA A ELIMINAR UNA GUIA' + #13#13 + ' ¿ESTA SEGURO?', mtConfirmation, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

      Exit;

   end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      id_guia := trim(SG1.cells[5, SG1.Row]);

      PQueryADO(ModuloBD.qSS_Q1, 'SELECT id_mov,nguia FROM guia WHERE id_guia='+id_guia, 'o', 'Borrando guia sin orden');

      id_mov_eliminado := ModuloBD.qSS_Q1.fieldbyname('id_mov').asstring;
      id_mov_guia      := ModuloBD.qSS_Q1.fieldbyname('id_mov').asinteger;
      nguia            := ModuloBD.qSS_Q1.fieldbyname('nguia').asstring;

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into movart (tipo,fecha,descripcion,id_comision,centralizado) values ('
          +'39,'
          +'''' + DateToStr(date) + ''','
          +'''Eliminación Guia'','
          +''''+ID_COMISION_CENTRALIZADO+''','
          +'1)';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

      Id_Mov := ModuloBD.qSS.fieldbyname('ultimo').asinteger;

      PQueryADO(ModuloBD.qSS_Q2, 'SELECT id_articulo, cantidad2 FROM detalle_guia WHERE id_guia='+id_guia, 'o', 'Borrando guia sin orden');

      while not ModuloBD.qSS_Q2.eof do begin

         id_articulo_eliminado := ModuloBD.qSS_Q2.fieldbyname('id_articulo').asstring;

         s := 'select id_bodega from articulo where id_articulo='+id_articulo_eliminado;
         PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

         id_bodega := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsString;

         s := 'select top 1 preciounit, costounit, costounitant, enstock, saldo, stockant, total, id_bodega, id_centroingreso, bdestino, id_bodorigen, borigen, id_boddestino '
             +'from detmovart where id_articulo='+id_articulo_eliminado
             +' and id_bodega = ' + id_bodega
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


         // buscamos la linea a eliminar en DetMovArt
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

         squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen, '
                  +'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega, id_centroingreso, borigen, bdestino) values ('
                  +IntToStr(Id_Mov) + ', '
                  +IntToStr(39) + ', '
                  +nguia + ', '
                  +id_articulo_eliminado + ', '
                  +n2bd(precio_unit) + ', '
                  +n2bd(cantidad_eliminada) + ', '
                  +n2bd(en_stock) + ', '
                  +IntToStr(bodega_origen) + ', '
                  +IntToStr(bodega_destino) + ', '
                  +IntToStr(movimiento) + ', '
                  +FloatToStr(Saldo_en_bodega) + ', '
                  +'0, '
                  +n2bd(cantidad_eliminada) + ', '
                  +Format('%12.2f', [total_dma]) + ', '
                  +Format('%12.2f', [cpp_anterior]) + ', '
                  +Format('%12.2f', [CostoArt]) + ', '
                  +Format('%12.2f', [stock_ant]) + ','
                  +id_bodega + ', '
                  +IntToStr(id_centro_ingreso) + ', '
                  +'''[R]-Elimina #Guia: ' + nguia + ''', '
                  +'''' + bod_destino + ''''
                  +')';
         PQueryADO(ModuloBD.qSS_Q1, squery, 'e', '');

         s := 'update articulo set precio = ' + Format('%12.2f', [CostoArt]) + ', subida_cloud = 0 ' + 'where id_articulo = ' + id_articulo_eliminado;

         PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Actualiza valor del articulo');

         s := 'update stock_bodega set subida_cloud = 0, cantidad = cantidad - ' + n2bd(cantidad_eliminada)
            + ' where id_articulo = ' + id_articulo_eliminado
            + ' and id_bodega = ' + id_bodega;

         PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Actualizando los saldos en bodega compra');

         s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [CostoArt]) + ',' + ' subida_cloud = 0, stock_total_oculto = ' + Format('%12.2f', [en_stock]) + ' where id_mov = ' + IntToStr(Id_Mov) + ' and id_articulo = ' + id_articulo_eliminado;

         PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Actualizando campos ocultos de la detmovart');

         ModuloBD.qSS_Q2.Next;

      end;

      PQueryADO(ModuloBD.qSS_Q1, 'DELETE FROM guia WHERE id_guia='+id_guia, 'e', '');

      PQueryADO(ModuloBD.qSS_Q1, 'DELETE FROM detalle_guia WHERE id_guia='+id_guia, 'e', '');

      PQueryADO(ModuloBD.qSS_Q1, 'select id_operador from operador where login = ''' + mainform.login + '''', 'o', 'Borrando guia sin orden');
      id_operador := ModuloBD.qSS_Q1.fieldbyname('id_operador').asstring;
      id_turno := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into operador_transaccion(id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, NUMERO_IP) values('
          +id_operador + ', '
          +'''' + MainForm.login + ''', '
          +IntToStr(6) + ','
          +nguia + ','
          +'''' + DateToStr(Date) + ''','
          +'''Eliminó la guia guia N° ' + nguia + ' sin Orden asociada'
          +' del proveedor ' + id_proveedor + ''','
          +'''' + TimeToStr(Time) + ''','
          +IntToStr(id_turno) + ','
          +'''' + IP + ''')';

      PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

      ModuloBD.bd_sqlserver.CommitTrans;

      FormShow(Sender);

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ModuloBD.bd_sqlserver.RollbackTrans;

         showmessage('Error al grabar registro!');

      end;

   end;

end;


procedure TfrmMGuiaSinOrden.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (CanClose) and not(CierraVentana) then
  begin
    Application.Title := 'METHODO S.A';
    Showmessage('Favor, cierre la ventana de Guías de forma correcta.' + chr(13)
      + '                          ¡¡Muchas Gracias!!');
    CanClose := False;
  end;
end;

procedure TfrmMGuiaSinOrden.FormCreate(Sender: TObject);
begin
  SG1.ColWidths[0] := 68;
  SG1.ColWidths[1] := 220;
  SG1.ColWidths[2] := 81;
  SG1.ColWidths[3] := 96;
  SG1.ColWidths[4] := 90;
  SG1.ColWidths[5] := -1;
end;

procedure TfrmMGuiaSinOrden.FormActivate(Sender: TObject);
begin
  CierraVentana := False;
end;

end.
