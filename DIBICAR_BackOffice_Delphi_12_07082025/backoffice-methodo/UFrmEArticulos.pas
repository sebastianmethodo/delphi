
unit UFrmEArticulos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmIngArt, StdCtrls, Buttons, Grids, Db, Shared, decgral, DBCtrls,
  ufrmUtilitarios,
  jpeg, ExtCtrls, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmEArticulos = class(TFrmArticulos)
    Label6: TLabel;
    LblId_Articulo: TLabel;
    sActual: TEdit;
    Label7: TLabel;
    Button1: TcxButton;
    Button3: TcxButton;
    Button4: TcxButton;
    Label8: TLabel;
    bt_vercodbarra: TcxButton;
    dias_seco: TEdit;
    Softland: TGroupBox;
    Label12: TLabel;
    transformacion: TCheckBox;
    XUtilizable: TLabel;
    Label15: TLabel;
    qSS_Inventario: TADOQuery;
    procedure AceptarClick(Sender: TObject);
    procedure VolverClick(Sender: TObject);
    procedure sinicialChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sinicialExit(Sender: TObject);
    procedure sMaxExit(Sender: TObject);
    procedure sminExit(Sender: TObject);
    procedure ERecetaXInvExit(Sender: TObject);
    procedure EInvXCompraExit(Sender: TObject);
    procedure EInvXCompraKeyPress(Sender: TObject; var Key: Char);
    procedure ERecetaXInvKeyPress(Sender: TObject; var Key: Char);
    procedure ENombreExit(Sender: TObject);
    procedure CbUCompraExit(Sender: TObject);
    procedure CbUCompraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CbUInventarioExit(Sender: TObject);
    procedure CbURecetaExit(Sender: TObject);
    procedure chkArticuloElaboradoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure EdescripcionExit(Sender: TObject);
    procedure bt_vercodbarraClick(Sender: TObject);
    procedure dias_congKeyPress(Sender: TObject; var Key: Char);
    procedure dias_descongKeyPress(Sender: TObject; var Key: Char);
    procedure dias_refriKeyPress(Sender: TObject; var Key: Char);
    // procedure dias_congeKeyPress(Sender: TObject; var Key: Char);
    procedure dias_secoKeyPress(Sender: TObject; var Key: Char);
    procedure Cod_softlandKeyPress(Sender: TObject; var Key: Char);
    procedure cbx_compraExit(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure EInvXCompraUtiKeyPress(Sender: TObject; var Key: Char);
    procedure DVencKeyPress(Sender: TObject; var Key: Char);
    procedure EInvXCompraUtiExit(Sender: TObject);
    procedure PrecioKeyPress(Sender: TObject; var Key: Char);
    procedure sCriticoKeyPress(Sender: TObject; var Key: Char);
    procedure sMaxKeyPress(Sender: TObject; var Key: Char);
    procedure sminKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure sCriticoExit(Sender: TObject);
    function notienestockencero(idart: string): boolean;
    procedure rbotrosClick(Sender: TObject);
    // Function TraeCostoActual(var id_articulo:string):real;

  private
    { Private declarations }

  public
    { Public declarations }
  end;

var

  FrmEArticulos: TFrmEArticulos;
  UnidCompra, UnidReceta, id_bodegaAnt: string;
  NomArtold: string; // VAR PARA DETERMINAR CAMBIO DE NOMBRE DE ARTICULO
  EditaImp2, EditaPrecio: real;

implementation

uses DmBD, UFrmMArticulos, UFrmRptUnidad, UFrmRptUnidadFactura,
  UFrmRptUnidadSubreceta, UFrmMUnidades, uActualizaCostoStock, Main, UFrmAyuda,
  FrmAlertaInvPausado;

{$R *.DFM}

procedure LlenarCombo(Combo: TComboBox; table, campo: string);
begin
  with ModuloBd.qSS do
  begin
    sql.clear;
    sql.add('select * from ' + table);
    open;
    while not eof do
    begin
      Combo.items.add(Fieldbyname(campo).Asstring);
      Next;
    end;
    close
  end;
end;

Function TraeCostoActual(var id_articulo: string): real;
var
  squery: string;
  resultado: real;
begin
  squery := 'select max(id_mov) as maximo from detmovart where id_articulo=''' +
    id_articulo + '''';
  PQueryADO(ModuloBd.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
  If trim(ModuloBd.qSS3.Fieldbyname('maximo').Asstring) <> '' then
  begin
    squery := 'select CostoUnit from detmovart where id_mov=''' +
      trim(ModuloBd.qSS3.Fieldbyname('maximo').Asstring) +
      ''' and id_articulo = ''' + id_articulo + '''';
    PQueryADO(ModuloBd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if (ModuloBd.qSS3.Fieldbyname('CostoUnit').asFloat <> 0) then
    begin
      resultado := ModuloBd.qSS3.Fieldbyname('CostoUnit').asFloat;
      showmessage(FloatToStr(resultado));
      TraeCostoActual := resultado;
    end
    else
      TraeCostoActual := 0;
  end
  else
  begin
    TraeCostoActual := 0;
  end;
  //
end;

procedure TFrmEArticulos.AceptarClick(Sender: TObject);
var

   id_grupo, id_bodega, uinv, ucompra, ureceta, ArtActivo, id_articulo, i, code,
   secuencia, reduce_i, id_unidad_tmp, id_mov, id_turno, transforma, bdestino : integer;

   mensage, mensage2, w, squery, unid_abrev, cadena, s, Abrev_unidad, unidad_abrev,
   id_operador, Id_Bodega_Compra, id_bodega_Tmp, Nombre_Bodega, en_stock,
   Punitcompra, Saldo_Art, Costo_Art, Costo_ArtAnt, STock_ArtAnt, Cant_a_Transferir,
   Saldo_en_bodegas, Host, IP, Err, idart, ss, s1, s2 : string;

   r, total_bodega, art_Precio, Total_saldo, costo_articulo : real;

   QUITAR_RECETA: boolean;

begin

   if StrToFloat(sCritico.Text) <= StrToFloat(smin.Text) then begin

     showmessage('Stock Reposición debe ser mayor al Stock Mínimo');
     sCritico.SetFocus;
     Exit;

   end;

   if StrToFloat(sCritico.Text) >= StrToFloat(sMax.Text) then begin

     showmessage('Stock Reposición debe ser Menor al Stock Máximo');
     sCritico.SetFocus;
     Exit;

   end;

   QUITAR_RECETA := False;

   if not(cbActivo.Checked) then begin

     Application.Title := 'Aviso';
     if MessageDlg('AL DESACTIVAR EL ARTICULO ' + ENombre.Text + '' + #13 +
       'ESTE SE DESACTIVARÁ ' + 'DE LAS RECETAS DONDE EXISTA' + #13 + #13 +
       ' ¿DESEA QUITARLO DE LA RECETA?', mtCustom, [mbYes, mbNo], 0) = mrYes then
     begin
       QUITAR_RECETA := True;
     end;

   end;

   if USA_PAUSA_INVENTARIO then begin

     s := 'select cierre_iniciado from conf_sistema';
     ModuloBd.qsS_Qtransformacion.close;
     ModuloBd.qsS_Qtransformacion.sql.clear;
     ModuloBd.qsS_Qtransformacion.sql.add(s);
     ModuloBd.qsS_Qtransformacion.open;

     if ModuloBd.qsS_Qtransformacion.Fieldbyname('cierre_iniciado').AsInteger = 1
     then
     begin
       Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
       UFrmAlertaInvPausado.ShowModal;
       UFrmAlertaInvPausado.Destroy;
       Exit;
     end;

   end;

   ss := 'select id_bodega, merma from Bodega where merma<>1 ';
   ModuloBd.qsS_QBode.close;
   ModuloBd.qsS_QBode.sql.clear;
   ModuloBd.qsS_QBode.sql.add(ss);
   ModuloBd.qsS_QBode.open;

   while not ModuloBd.qsS_QBode.eof do begin

     s1 := 'delete from cingreso_bodega where id_articulo=' +
       LblId_Articulo.Caption + ' and id_bodega=' +
       ModuloBd.qsS_QBode.Fieldbyname('id_bodega').Asstring;
     ModuloBd.qsS_Qedita.close;
     ModuloBd.qsS_Qedita.sql.clear;
     ModuloBd.qsS_Qedita.sql.add(s1);
     ModuloBd.qsS_Qedita.ExecSQL;

     s := 'select id_centroingreso from centro_ingreso';
     ModuloBd.qsS_Qedita.close;
     ModuloBd.qsS_Qedita.sql.clear;
     ModuloBd.qsS_Qedita.sql.add(s);
     ModuloBd.qsS_Qedita.open;

     while not ModuloBd.qsS_Qedita.eof do
     begin

       s2 := 'insert into cingreso_bodega (id_articulo,id_bodega,id_centroingreso) values'
         + '(' + LblId_Articulo.Caption + ',' + ModuloBd.qsS_QBode.Fieldbyname
         ('id_bodega').Asstring + ',' + ModuloBd.qsS_Qedita.Fieldbyname
         ('id_centroingreso').Asstring + ')';
       ModuloBd.qsS_QBode2.close;
       ModuloBd.qsS_QBode2.sql.clear;
       ModuloBd.qsS_QBode2.sql.add(s2);
       ModuloBd.qsS_QBode2.ExecSQL;

       ModuloBd.qsS_Qedita.Next;

     end;

     ModuloBd.qsS_QBode.Next;

   end;

   formatsettings.ShortDateFormat := 'yyyy-mm-dd';
   formatsettings.DateSeparator := '-';

   if   transformacion.Checked = True
   then transforma := 1
   else transforma := 0;

   if   edit1.Text = ''
   then edit1.Text := '0';

   if (ENombre.Text = '') then begin

     showmessage('Debe Ingresar nombre de Artículo');
     ENombre.SetFocus;
     Exit;

   end;

   if (cbx_bodega.Text = '') then begin

     showmessage('Debe seleccionar bodega');
     cbx_bodega.SetFocus;
     Exit;

   end;

   if (cbx_grupo.Text = '') then begin

     showmessage('Debe seleccionar grupo');
     cbx_grupo.SetFocus;
     Exit;

   end;

   if (cbx_compra.Text = '') then begin

     showmessage('Debe seleccionar Unidad de Compra');
     cbx_compra.SetFocus;
     Exit;

   end;

   if (cbx_inventario.Text = '') then begin

     showmessage('Debe seleccionar Unidad de Inventario');
     cbx_inventario.SetFocus;
     Exit;

   end;

   if (cbx_receta.Text = '') then begin

     showmessage('Debe seleccionar Unidad de Receta');
     cbx_receta.SetFocus;
     Exit;

   end;

   if (EInvxCompra.Text = '') then begin

     showmessage('Debe especificar una Conversion Válida');
     EInvxCompra.SetFocus;
     Exit;

   end;

   val(EInvxCompra.Text, r, code);

   if code <> 0 then begin

     showmessage('Debe especificar una Conversion Válida');
     EInvxCompra.enabled := True;
     EInvxCompra.SetFocus;
     Exit;

   end;

   if (ERecetaxInv.Text = '') then begin

     showmessage('Debe especificar una Conversion Válida');
     ERecetaxInv.SetFocus;
     Exit;

   end;

   val(ERecetaxInv.Text, r, code);

   if code <> 0 then begin

     showmessage('Debe especificar una Conversion Válida');
     ERecetaxInv.enabled := True;
     ERecetaxInv.SetFocus;
     Exit;

   end;

   if StrToFloat(ERecetaxInv.Text) <= 0 then begin

     showmessage('La conversión no puede ser cero ni negativa');
     ERecetaxInv.enabled := True;
     ERecetaxInv.SetFocus;
     Exit;

   end;

   if StrToFloat(EInvxCompra.Text) <= 0 then begin

     showmessage('La conversión no puede ser cero ni negativa');
     EInvxCompra.enabled := True;
     EInvxCompra.SetFocus;
     Exit;

   end;

   for i := 1 to sgRebaje.rowcount - 2 do begin

     if trim(sgRebaje.Rows[i].Strings[0]) <> '' then begin

       if trim(sgRebaje.Rows[i].Strings[2]) = '' then begin

         showmessage('La bodega debe estar asociada a un Centro de Ingreso.');
         Exit;

       end;

     end;

   end;

   {
   w := ERecetaxInv.Text;
   w[pos(',', w)] := '.';
   ERecetaxInv.Text := w;
   w := EInvxCompra.Text;
   w[pos(',', w)] := '.';
   EInvxCompra.Text := w;
   }

   val(smin.Text, r, code);

   if   code <> 0
   then smin.Text := '1';

   val(sMax.Text, r, code);

   if   code <> 0
   then sMax.Text := '1';

   if StrToFloat(smin.Text) > StrToFloat(sMax.Text) then begin

     showmessage('Valor de stock mimino debe ser menor que stock maximo');
     Exit;
   end;

   val(sinicial.Text, r, code);

   if   code <> 0
   then sinicial.Text := '1';

   mensage := '';
   mensage2 :=
     '                                                                           ';
   if   UnidCompra <> cbx_compra.Text
   then mensage := 'Si cambia la unidad de compra afectara las facturas ';

   if   UnidReceta <> cbx_receta.Text
   then mensage := 'Si cambia la unidad de receta afectara las recetas ';

   if   (UnidReceta <> cbx_receta.Text) and (UnidCompra <> cbx_compra.Text)
   then  mensage := 'Si cambia la unidad de compra afectara las facturas  ' +
                    'y Si cambia la unidad de receta afectara las recetas' + mensage2;

   // se agrego esta validación para evitar que un articulo se inhabilite, mientras tenga movimiento
   if not(cbActivo.Checked) then begin

     mensage := '';
     s := 'select id_articulo from detalle_factura where id_articulo = ' +
       LblId_Articulo.Caption;
     PQueryADO(ModuloBd.qSS, s, 'o', 'buscando facturas para editar articulo');

     if not ModuloBd.qSS.eof then
       mensage := 'Se han encontrado facturas asociadas al articulo, ' +
         'se recomienda no desactivar, ya que afectara en el proximo cierre de periodo.';

     if mensage <> '' then
       mensage := mensage + chr(13);

     s := 'select * from detalle_guia where id_articulo = ' +
       LblId_Articulo.Caption;
     PQueryADO(ModuloBd.qSS, s, 'o', 'Buscando articulos en guias del periodo');

     if not ModuloBd.qSS.eof then
       mensage := mensage + 'Se han encontrado guias asociadas al articulo, ' +
         'se recomienda no desactivar, ya que afectara en el proximo cierre de periodo';

     if mensage <> '' then
       mensage := mensage + chr(13);

     s := 'select * from detalle_transferencia where id_articulo = ' +
       LblId_Articulo.Caption;
     PQueryADO(ModuloBd.qSS, s, 'o',
       'Buscando articulos en transferencias del periodo');

     if not ModuloBd.qSS.eof then
       mensage := mensage +
         'Se han encontrado transferencias asociadas al articulo, ' +
         'se recomienda no desactivar, ya que afectara en el proximo cierre de periodo.';

     if mensage <> '' then
       mensage := mensage + chr(13);

     s := 'select sum(cantidad) as total from stock_bodega where id_articulo = '
       + LblId_Articulo.Caption;
     PQueryADO(ModuloBd.qSS, s, 'o',
       'verificando si el articulo esta bajo el stock');
     total_bodega := ModuloBd.qSS.Fieldbyname('total').asFloat;
     if total_bodega > 0 then
       mensage := mensage +
         'El stock del articulo esta sobre cero, se recomienda no desactivar, ' +
         'ya que afectara en el proximo cierre de periodo.';

     if mensage <> '' then
       mensage := mensage + chr(13);

   end;

   if not(cbActivo.Checked) then begin

     if notienestockencero(LblId_Articulo.Caption) then
     begin
       showmessage
         ('El Articulo no puede ser Inactivado por tener stock distinto a 0');
       Exit;
     end;

   end;

   if mensage > '' then begin

     Application.Title := 'Advertencia';

     if MessageDlg(mensage + '¿Desea continuar?', mtConfirmation, [mbYes, mbNo],
       0) = mrNo then
       Exit;

     ModalResult := 1;

   end;

   if   (Precio.Text = '')
   then showmessage('Debe indicar precio')
   else begin

     uinv := 0;
     ucompra := 0;
     ureceta := 0;

     with ModuloBd.qSS do
     begin

       id_grupo := cbx_grupo.keyvalue;
       id_bodega := cbx_bodega.keyvalue;

       ucompra := cbx_compra.keyvalue;
       uinv := cbx_inventario.keyvalue;
       ureceta := cbx_receta.keyvalue;

       if   (DCarnes.Checked)
       then reduce_i := 1;

       if   (rbotros.Checked)
       then reduce_i := 4;

       if   (DHarina.Checked)
       then reduce_i := 2;

       if   (DNinguno.Checked)
       then reduce_i := 0;

       if   (cbActivo.Checked)
       then ArtActivo := 1
       else begin

         ArtActivo := 0;

         // movimiento operador
         s := 'select * from operador where login='''+mainform.login+'''';
         PQueryADO(ModuloBd.qSS, s, 'o', 'Ingresando transferencia');

         id_operador := ModuloBd.qSS.Fieldbyname('id_operador').Asstring;
         id_turno := FnSelectTurno;

         if   GetIP(Host, IP, Err)
         then IP := IP
         else IP := '';

         s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
            + 'N_REGISTRO,FECHA,OBSERVACION,HORA,turno,numero_ip) VALUES (' +
            id_operador + ',' + '''' + mainform.login + ''',' + '28,' + '''' +
            LblId_Articulo.Caption + ''',' + '''' + FechaBD(date) + ''',' +
            '''DESACTIVO EL ARTICULO ID =' + LblId_Articulo.Caption + ' Nombre: '
            + trim(ENombre.Text) + ''',' + '''' + TimeToStr(time) + ''',' +
            IntToStr(id_turno) + ',' + '''' + IP + ''')';
         PQueryADO(ModuloBd.qSS2, s, 'e', 'Ingresando articulo desactivado');

       end;

       close;
       sql.clear;

       if (cbxRecetas.Text = '') or (cbxRecetas.keyvalue = 0) then begin

         chkArticuloElaborado.Checked := False;
         cbxRecetas.enabled := False;

         s := 'update articulo '
             +' set nombre=' + '''' + trim(ENombre.Text) + ''','
             + 'ultprecio=' + Precio.Text + ','
             + 'id_bodega=' + IntToStr(id_bodega) + ','
             + 'id_grupo=' + IntToStr(id_grupo) + ','
             + 'sinicial=' + sinicial.Text + ','
             + 'smin=' + smin.Text + ','
             + 'smax=' + sMax.Text + ','
             + 'impuesto1=' + impuesto1.Text + ','
             + 'impuesto2=' + impuesto2.Text + ','
             + 'activo=' + IntToStr(ArtActivo) + ','
             + 'descripcion=' + '''' + trim(Edescripcion.Text) + ''', '
             + 'id_receta=Null,'
             + 'codigo_softland=''' + cod_soft.Text + ''', '
             + 'reduce_imp=''' + IntToStr(reduce_i) + ''', '
             + 'flete=''' + edit1.Text + ''','
             + 'transformado=' + IntToStr(transforma) + ','
             + 'DIAS_VENCIMIENTO=''' + DiasV.Text + ''', '
             + 'subida_cloud=0, '
             + 'id_comision=''' + ID_COMISION_CENTRALIZADO + ''','
             + 'centralizado=2 '
             +' where id_articulo=''' + LblId_Articulo.Caption + '''';

         PQueryADO(ModuloBd.qSS4, s, 'e', 'Actualizando ARTPADRE Articulo');

       end
       else begin

         cadena := IntToStr(cbxRecetas.keyvalue);

         s := 'update articulo '
            + ' set nombre=' + '''' + trim(ENombre.Text) + ''','
            + 'ultprecio=' + Precio.Text + ','
            + 'id_bodega=' + IntToStr(id_bodega) + ','
            + 'id_grupo=' + IntToStr(id_grupo) + ','
            + 'sinicial=' + sinicial.Text + ','
            + 'smin=' + smin.Text + ','
            + 'smax=' + sMax.Text + ','
            + 'impuesto1=' + impuesto1.Text + ','
            + 'impuesto2=' + impuesto2.Text + ','
            + 'activo=' + IntToStr(ArtActivo) + ','
            + 'descripcion=' + '''' + trim(Edescripcion.Text) + ''', '
            + 'id_receta=' + cadena + ','
            + 'codigo_softland=''' + cod_soft.Text + ''', '
            + 'reduce_imp=''' + IntToStr(reduce_i) + ''', '
            + 'flete=''' + edit1.Text + ''','
            + 'transformado=' + IntToStr(transforma) + ','
            + 'DIAS_VENCIMIENTO=''' + DiasV.Text + ''', '
            + 'subida_cloud=0, '
            + 'id_comision=''' + ID_COMISION_CENTRALIZADO + ''','
            + 'centralizado=2 '
            + ' where id_articulo=''' + LblId_Articulo.Caption + '''';

         PQueryADO(ModuloBd.qSS4, s, 'e', 'Actualizando ARTPADRE Articulo');

       end;

       if Chk_Codbarra.Checked then begin

         s := 'update articulo set CODIGO_BARRA_UCOMPRA = ''' + trim(Txt_UcompraCodBarra.Text) + ''','
             +' CODIGO_BARRA_UINVENTARIO = ''' + trim(Txt_UInventarioCodBarra.Text) + ''','
             + 'subida_cloud=0 '
             + ' where id_articulo = ' + LblId_Articulo.Caption;

         PQueryADO(ModuloBd.qSS4, s, 'e', 'Actualizando CODIGO BARRA Articulo');

       end;

       if FrmEArticulos.impuesto2.Text <> '' then begin

         EditaPrecio := (StrToFloat(FrmEArticulos.Precio.Text) * ((StrToFloat(FrmEArticulos.impuesto2.Text) / 100) + 1)
                        / StrToFloat(EInvxCompra.Text));

         s := 'update articulo set precio = ' + FloatToStr(EditaPrecio) +
              ', subida_cloud=0 where id_articulo=' + LblId_Articulo.Caption;

         PQueryADO(ModuloBd.qSS4, s, 'e', 'Actualizando CODBARRA Articulo');

       end;

       if cbx_articulo.Text <> '' then begin

         s := 'update articulo set Id_ArtPadre = ' + IntToStr(cbx_articulo.keyvalue)
            + ', subida_cloud=0 '
            + ' where id_articulo = ' + LblId_Articulo.Caption;

         PQueryADO(ModuloBd.qSS4, s, 'e', 'Actualizando ARTPADRE Articulo');

         formatsettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'insert into movart (tipo, fecha, descripcion) values ('
            + '29,'
            + '''' + DateToStr(date) + ''','
            + '''Transformación Art.Generico A.Hijo ' + LblId_Articulo.Caption
            + ' A.Padre ' + IntToStr(cbx_articulo.keyvalue)
            + ''')';

         PQueryADO(ModuloBd.qSS, s, 'e', 'Generando Movimiento en MovArt');

         s := 'SELECT SCOPE_IDENTITY() AS ultimo';
         PQueryADO(ModuloBd.qSS, s, 'o', 'Generando Movimiento en MovArt');

         id_mov := ModuloBd.qSS.Fieldbyname('ultimo').AsInteger;

         s := 'select id_bodega, cantidad from stock_bodega where id_articulo = '
             + LblId_Articulo.Caption + ' and cantidad > 0';
         PQueryADO(ModuloBd.qSS, s, 'o', '');

         while not ModuloBd.qSS.eof do begin

           Cant_a_Transferir := ModuloBd.qSS.Fieldbyname('cantidad').Asstring;
           id_bodega_Tmp := ModuloBd.qSS.Fieldbyname('id_bodega').Asstring;

           s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
           PQueryADO(ModuloBd.qSS3, s, 'o', 'Nombre Bodega');

           Nombre_Bodega := ModuloBd.qSS3.Fieldbyname('nombre').Asstring;

           squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
             + LblId_Articulo.Caption + '''';
           PQueryADO(ModuloBd.qSS3, squery, 'o', '');

           if trim(ModuloBd.qSS3.Fieldbyname('maximo').Asstring) <> '' then begin

             squery := 'select CostoUnit from detmovart where id_mov=''' +
               trim(ModuloBd.qSS3.Fieldbyname('maximo').Asstring) +
               ''' and id_articulo = ''' + LblId_Articulo.Caption + '''';
             PQueryADO(ModuloBd.qSS3, squery, 'o', '');

             if (ModuloBd.qSS3.Fieldbyname('CostoUnit').asFloat <> 0) then
               Costo_Art := ModuloBd.qSS3.Fieldbyname('CostoUnit').Asstring
             else
               Costo_Art := '0';

           end
           else Costo_Art := '0';

           Saldo_Art := '0';

           squery := 'select cantidad as saldo from  Stock_bodega where id_articulo= '
             + LblId_Articulo.Caption + ' and id_bodega=' + id_bodega_Tmp;
           PQueryADO(ModuloBd.qSS3, squery, 'o', '');

           if   not(ModuloBd.qSS3.eof)
           then Saldo_Art := ModuloBd.qSS3.Fieldbyname('saldo').Asstring
           else Saldo_Art := '0';

           squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
             + LblId_Articulo.Caption;
           PQueryADO(ModuloBd.qSS3, squery, 'o', '');

           if   not(ModuloBd.qSS3.eof)
           then Saldo_en_bodegas := ModuloBd.qSS3.Fieldbyname('saldo').Asstring
           else Saldo_en_bodegas := '0';

           STock_ArtAnt := Saldo_Art;
           Saldo_Art := FloatToStr((StrToFloat(Saldo_Art) - StrToFloat(Cant_a_Transferir)));
           Costo_ArtAnt := Costo_Art;
           Punitcompra := Costo_Art;
           en_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) - StrToFloat(STock_ArtAnt));

           squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodega,'
                   + 'id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, StockAnt, costoUnit,'
                   + 'id_centroINgreso, borigen, bdestino, id_comision, centralizado) '
                   + ' values ('
                   + IntToStr(id_mov) + ','
                   + '29,'
                   + IntToStr(id_mov) + ','
                   + LblId_Articulo.Caption + ','
                   + Punitcompra + ','
                   + Cant_a_Transferir + ','
                   + en_stock + ','
                   + id_bodega_Tmp + ','
                   + id_bodega_Tmp + ','
                   + id_bodega_Tmp + ','
                   + '-1,'
                   + Saldo_Art + ','
                   + '0,'
                   + Cant_a_Transferir + ','
                   + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
                   + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ','
                   + Format('%12.2f', [StrToFloat(STock_ArtAnt)]) + ','
                   + Format('%12.2f', [StrToFloat(Costo_Art)]) + ','
                   + '1,'
                   + '''TRANSF.ART.GENERICO'','''
                   + Nombre_Bodega + ''','
                   + '''' + ID_COMISION_CENTRALIZADO + ''','
                   + '1)';

           PQueryADO(ModuloBd.qSS3, squery, 'e', 'Transferencia: bodega Origen');

           s := 'update stock_bodega set cantidad = ' + Saldo_Art +
                ', subida_cloud=0 where id_articulo = ' + LblId_Articulo.Caption +
                ' and id_bodega = ' + id_bodega_Tmp;
           PQueryADO(ModuloBd.qSS3, s, 'e', '');

           s := 'select id_bodega from articulo where id_articulo = ' +
             IntToStr(cbx_articulo.keyvalue);
           PQueryADO(ModuloBd.qSS3, s, 'o', '');

           Id_Bodega_Compra := ModuloBd.qSS3.Fieldbyname('id_bodega').Asstring;

           s := 'select nombre from bodega where id_bodega = ' +
             Id_Bodega_Compra;
           PQueryADO(ModuloBd.qSS3, s, 'o', 'Nombre Bodega');

           Nombre_Bodega := ModuloBd.qSS3.Fieldbyname('nombre').Asstring;

           squery := 'select max(id_mov) as maximo from detmovart where id_articulo='+IntToStr(cbx_articulo.keyvalue);
           PQueryADO(ModuloBd.qSS3, squery, 'o', '');

           if trim(ModuloBd.qSS3.Fieldbyname('maximo').Asstring) <> '' then begin

             squery := 'select CostoUnit from detmovart where id_mov='+trim(ModuloBd.qSS3.Fieldbyname('maximo').Asstring)
                      +' and id_articulo='+IntToStr(cbx_articulo.keyvalue);
             PQueryADO(ModuloBd.qSS3, squery, 'o', '');

             if   (ModuloBd.qSS3.Fieldbyname('CostoUnit').asFloat <> 0)
             then Costo_Art := ModuloBd.qSS3.Fieldbyname('CostoUnit').Asstring
             else Costo_Art := '0';

           end
           else Costo_Art := '0';

           Saldo_Art := '0';
           squery := 'select cantidad as saldo from  Stock_bodega where id_articulo='+IntToStr(cbx_articulo.keyvalue)
                    +' and id_bodega='+Id_Bodega_Compra;
           PQueryADO(ModuloBd.qSS3, squery, 'o', '');

           if   not(ModuloBd.qSS3.eof)
           then Saldo_Art := ModuloBd.qSS3.Fieldbyname('saldo').Asstring
           else Saldo_Art := '0';

           squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo='+IntToStr(cbx_articulo.keyvalue);
           PQueryADO(ModuloBd.qSS3, squery, 'o', '');

           if   not(ModuloBd.qSS3.eof)
           then Saldo_en_bodegas := ModuloBd.qSS3.Fieldbyname('saldo').Asstring
           else Saldo_en_bodegas := '0';

           STock_ArtAnt := Saldo_Art;
           Saldo_Art := FloatToStr((StrToFloat(Saldo_Art) + StrToFloat(Cant_a_Transferir)));
           Costo_ArtAnt := Costo_Art;
           Punitcompra := Costo_Art;
           en_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) + StrToFloat(Cant_a_Transferir));

           squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
                   + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
                   + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino,'
                   + 'id_comision,centralizado) '
                   + ' values ('
                   + IntToStr(id_mov) + ','
                   + '29,'
                   + IntToStr(id_mov) + ','
                   + IntToStr(cbx_articulo.keyvalue) + ','
                   + Punitcompra + ','
                   + Cant_a_Transferir + ','
                   + en_stock + ','
                   + Id_Bodega_Compra + ','
                   + Id_Bodega_Compra + ','
                   + Id_Bodega_Compra + ','
                   + '1,'
                   + Saldo_Art + ','
                   + Cant_a_Transferir + ','
                   + '0,'
                   + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
                   + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ','
                   + Format('%12.2f', [StrToFloat(STock_ArtAnt)]) + ','
                   + Format('%12.2f', [StrToFloat(Costo_Art)])
                   + ',1,"TRANSF.ART.GENERICO",'''
                   + Nombre_Bodega + ''','
                   + '''' + ID_COMISION_CENTRALIZADO + ''','
                   + '1)';

           PQueryADO(ModuloBd.qSS3, squery, 'e', 'Transferencia: bodega Origen');

           s := 'update stock_bodega set cantidad=cantidad + '
               +Cant_a_Transferir + ', subida_cloud=0 where id_articulo='+IntToStr(cbx_articulo.keyvalue)
               +' and id_bodega='+Id_Bodega_Compra;
           PQueryADO(ModuloBd.qSS3, s, 'e', '');

           ModuloBd.qSS.Next;

         end;

       end;

       id_unidad_tmp := cbx_receta.keyvalue;

       s := 'SELECT abrev FROM unidad WHERE id_unidad='+IntToStr(id_unidad_tmp);
       PQueryADO(ModuloBd.qSS_q5, s, 'o', '');

       Abrev_unidad := ModuloBd.qSS_q5.Fieldbyname('abrev').Asstring;

       s := 'UPDATE receta_ingrediente SET unidad='''+Abrev_unidad+''', subida_cloud=0 '
           +' WHERE id_articulo='+LblId_Articulo.Caption;
       PQueryADO(ModuloBd.qSS_q5, s, 'e', '');

       squery := 'select abrev from unidad where id_unidad='+IntToStr(cbx_inventario.keyvalue);
       PQueryADO(ModuloBd.qSS, squery, 'o', 'grabando edicion de articulo');

       unid_abrev := ModuloBd.qSS.Fieldbyname('abrev').Asstring;

       squery := 'update stock_bodega set unid=''' + unid_abrev + ''',nombre=''' + ENombre.Text + ''', subida_cloud=0 '
                +'where id_articulo='+LblId_Articulo.Caption;
       PQueryADO(ModuloBd.qSS, squery, 'e', 'edicion articulo');

       squery := 'update stock_bodega set smin=''' + smin.Text + ''',' +
                 'smax=''' + sMax.Text + ''',squiebre=' + sCritico.Text +
                 ', subida_cloud=0 where id_articulo=' + LblId_Articulo.Caption +
                 ' and id_bodega=' + IntToStr(id_bodega);
       PQueryADO(ModuloBd.qSS, squery, 'e', 'edicion articulo');

       // BY HSB
       squery := 'update grupo_articulos set SUBIDA_CLOUD=0 where ID_GRUPO='+IntToStr(id_grupo);
       PQueryADO(ModuloBd.qSS, squery, 'e', 'edicion Grupo_Articulos');

       sql.clear;
       sql.add('select id_articulo from stock_bodega where id_articulo='+LblId_Articulo.Caption
              +' and id_bodega='+IntToStr(id_bodega));
       open;

       if (not eof) then
       begin
       end
       else
       begin

         squery := 'select max(secuencia) as MS from Stock_bodega where id_bodega='+IntToStr(id_bodega);
         PQueryADO(ModuloBd.qSS, squery, 'o', '');

         secuencia := ModuloBd.qSS.Fieldbyname('MS').AsInteger + 1;

         squery := 'insert into Stock_bodega (id_bodega,id_articulo,Cantidad,Unid,Nombre,secuencia)'
                 + 'values (' + IntToStr(id_bodega) + ',' +
                 LblId_Articulo.Caption + ','
                 + '0,''' // en cero pues es una nueva bodega. Debería transferir los articulos a la nueva bodega.
                 + cbx_inventario.Text + ''',''' + ENombre.Text + ''',' +
                 IntToStr(secuencia) + ')';
         PQueryADO(ModuloBd.qSS, squery, 'e', '');

       end;

       if   IntToStr(uinv) <> IntToStr(ureceta)
       then EinvxcompraUti.Text := ERecetaxInv.Text;

       sql.clear;
       sql.add('delete from conversion_unid  where id_articulo='+LblId_Articulo.Caption);
       ExecSQL;

       sql.clear;
       sql.add('Insert into conversion_unid (id_articulo, precio, id_unid_compra,'
              +'id_unid_inventario, id_unid_receta, invxcompra, recetaxinv, INVXUTILIZABLE) '
              + ' values ('
              + LblId_Articulo.Caption + ','
              + Precio.Text + ','
              + IntToStr(ucompra) + ','
              + IntToStr(uinv) + ','
              + IntToStr(ureceta) + ','
              + EInvxCompra.Text + ','
              + ERecetaxInv.Text + ','
              + EinvxcompraUti.Text + ' )');

       ExecSQL;

       for i := 1 to sgRebaje.rowcount - 2 do begin

          sql.clear;

          if (sgRebaje.Rows[i].Strings[0] = '') then
            sgRebaje.Rows[i].Strings[0] := '1';

          if (sgRebaje.Rows[i].Strings[2] = '') then
          begin
            showmessage('Falta definir bodega para el centro ingreso: ' +
              sgRebaje.Rows[i].Strings[1]);
            Exit;
          end;

          squery := 'Insert into CIngreso_Bodega (id_bodega,id_articulo,id_centroIngreso) values ('
            + sgRebaje.Rows[i].Strings[2] + ',' + LblId_Articulo.Caption + ',' +
            sgRebaje.Rows[i].Strings[0] + ')';

          if (squery <> '') then
            PQueryADO(ModuloBd.qSS_Query1, squery, 'e', '')

       end;

       FrmEArticulos.ModalResult := 1;
       FrmMArticulos.FormActivate(Sender);
     end;

   end;

   if   dias_refrig.Text = ''
   then dias_refrig.Text := '0';

   if   dias_conge.Text = ''
   then dias_conge.Text := '0';

   if   dias_desconge.Text = ''
   then dias_desconge.Text := '0';

   if   seco.Text = ''
   then seco.Text := '0';

   s := 'UPDATE articulo SET dias_congelacion='+ dias_conge.Text+', dias_descongelacion='+dias_desconge.Text+','
       +' dias_refrigerado='+dias_refrig.Text+', dias_seco='+seco.Text
       +' WHERE id_articulo='+LblId_Articulo.Caption;
   PQueryADO(ModuloBd.qSS4, s, 'e', 'Actualizando ARTPADRE Articulo');

   if QUITAR_RECETA then begin

     squery := 'update receta_ingrediente set estado=0, subida_cloud=0 where id_articulo='+LblId_Articulo.Caption;
     PQueryADO(ModuloBd.qSS_Query1, squery, 'e', '');

   end
   else
   begin

     squery := 'update receta_ingrediente set estado=1, subida_cloud=0 where id_articulo='+LblId_Articulo.Caption;
     PQueryADO(ModuloBd.qSS_Query1, squery, 'e', '');

   end;

   if sinicial.enabled then begin

     art_Precio := (StrToFloat(Precio.Text) / StrToFloat(EInvxCompra.Text)) *
       (((StrToFloat(impuesto2.Text)) / 100) + 1);

     squery := 'update stock_bodega set stockini=''' + sinicial.Text + ''',' +
               'cantidad=''' + sinicial.Text + ''',costoini=' +
               Format('%12.2f', [art_Precio]) + ', subida_cloud=0 where id_articulo=' +
               LblId_Articulo.Caption + ' and id_bodega=' + IntToStr(id_bodega);
     PQueryADO(ModuloBd.qSS_Query1, squery, 'e', '');

   end;

   // INVARIANTES
   FrmMArticulos.FormActivate(Sender);
   FrmMArticulos.qSS_Qart.filtered := False;
   FrmMArticulos.sgrid.SetFocus;
   CbBodegaR.visible := False;

end;

procedure TFrmEArticulos.VolverClick(Sender: TObject);
begin
  close;
end;

procedure TFrmEArticulos.sCriticoExit(Sender: TObject);
begin

  if trim(sCritico.Text) = '' then
    sCritico.Text := smin.Text;

  if StrToFloat(sCritico.Text) <= StrToFloat(smin.Text) then
  Begin
    showmessage('Stock Reposición debe ser mayor al Stock Mínimo');
  End;

  if StrToFloat(sCritico.Text) >= StrToFloat(sMax.Text) then
  Begin
    sCritico.Text := FloatToStr(StrToFloat(sMax.Text) - 1);
    showmessage('Stock Reposición debe ser Menor al Stock Máximo');
  End;

end;

procedure TFrmEArticulos.sCriticoKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', '.', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmEArticulos.sinicialChange(Sender: TObject);
var
  code: integer;
  i: real;
begin
  val(sinicial.Text, i, code);
  if code <> 0 then
  begin
    showmessage('Debe ingresar sólo números');
    Exit;
  end;

end;

procedure TFrmEArticulos.FormActivate(Sender: TObject);
var
  id_unid_compra, id_unid_inventario, id_unid_receta, i, vueltas: integer;
  id_bodega, id_grupo, s: string;
  MOV_VALIDA: boolean;
  IdMov: integer;
begin

  CbBodegaR.visible := False;
  IF USA_DESPERDICIO = False Then
  begin
    EinvxcompraUti.visible := False;
    EinvxcompraUti.Text := '0';
    XUtilizable.visible := False;
  end;
  If USA_FECHA_VENCIMIENTO = False Then
  Begin
    Label16.visible := False;
    DiasV.visible := False;
    DiasV.Text := '0';
  End;

  if USA_FLETE = False then
  begin
    lbl_flete.visible := False;
    lbl_fleteunoid.visible := False;
    edit1.visible := False;
  end;

  with ModuloBd.qSS do
  begin
    sql.clear;
    sql.add('select * from articulo where id_articulo=''' +
      FrmMArticulos.sgrid.fields[0].Asstring + '''');
    open;
    FrmEArticulos.LblId_Articulo.Caption := Fieldbyname('id_articulo').Asstring;
    FrmEArticulos.ENombre.Text := Fieldbyname('nombre').Asstring;
    NomArtold := Fieldbyname('nombre').Asstring;
    FrmEArticulos.Edescripcion.Text := Fieldbyname('descripcion').Asstring;
    FrmEArticulos.sinicial.Text := trim(Fieldbyname('sinicial').Asstring);
    FrmEArticulos.smin.Text := trim(Fieldbyname('smin').Asstring);
    FrmEArticulos.sMax.Text := trim(Fieldbyname('smax').Asstring);
    FrmEArticulos.Precio.Text :=
      trim(Format('%12.' + IntToStr(COSTO_DECIMALES) + 'f',
      [StrToFloat(Fieldbyname('ultprecio').Asstring)]));
    FrmEArticulos.impuesto1.Text := Fieldbyname('impuesto1').Asstring;
    FrmEArticulos.impuesto2.Text := Fieldbyname('impuesto2').Asstring;
    id_grupo := Fieldbyname('id_grupo').Asstring;
    id_bodega := Fieldbyname('id_bodega').Asstring;
    id_bodegaAnt := Fieldbyname('id_bodega').Asstring;
    FrmEArticulos.cbx_articulo.keyvalue := Fieldbyname('Id_ArtPadre').AsInteger;
    FrmEArticulos.dias_conge.Text := Fieldbyname('dias_congelacion').Asstring;
    FrmEArticulos.dias_desconge.Text :=
      Fieldbyname('dias_descongelacion').Asstring;
    FrmEArticulos.dias_refrig.Text := Fieldbyname('dias_refrigerado').Asstring;
    FrmEArticulos.seco.Text := Fieldbyname('dias_seco').Asstring;
    FrmEArticulos.cod_soft.Text := Fieldbyname('codigo_softland').Asstring;
    FrmEArticulos.edit1.Text := Fieldbyname('Flete').Asstring;
    FrmEArticulos.DiasV.Text := Fieldbyname('DIAS_VENCIMIENTO').Asstring;

    if Fieldbyname('reduce_imp').AsInteger = 1 then
      FrmEArticulos.DCarnes.Checked := True;

    if Fieldbyname('reduce_imp').AsInteger = 4 then
      FrmEArticulos.rbotros.Checked := True;

    if Fieldbyname('reduce_imp').AsInteger = 2 then
      FrmEArticulos.DHarina.Checked := True;

    if Fieldbyname('reduce_imp').AsInteger = 0 then
      FrmEArticulos.DNinguno.Checked := True;

    if Fieldbyname('transformado').AsInteger = 1 then
      FrmEArticulos.transformacion.Checked := True;

    if Fieldbyname('activo').AsInteger = 1 then
      FrmEArticulos.cbActivo.Checked := True
    else
      FrmEArticulos.cbActivo.Checked := False;

    FrmEArticulos.Txt_UcompraCodBarra.Text :=
      Fieldbyname('codigo_barra_ucompra').Asstring;
    FrmEArticulos.Txt_UInventarioCodBarra.Text :=
      Fieldbyname('codigo_barra_uinventario').Asstring;

    if Fieldbyname('codigo_barra_ucompra').Asstring <> '' then
    begin
      FrmEArticulos.Chk_Codbarra.Checked := True;
      FrmEArticulos.bt_vercodbarra.visible := True;
    end
    else
    begin
      FrmEArticulos.Chk_Codbarra.Checked := False;
      FrmEArticulos.bt_vercodbarra.visible := False;
    end;

    FrmEArticulos.Pn_CodBarraArt.visible := False;

    sql.clear;
    sql.add('SELECT Cantidad,squiebre FROM Stock_bodega WHERE ' + 'id_bodega=' +
      id_bodega + ' and id_articulo=''' +
      FrmEArticulos.LblId_Articulo.Caption + '''');
    open;
    sCritico.Text := FloatToStr(Fieldbyname('squiebre').asFloat);
    sActual.Text := Format('%12.' + IntToStr(CANTIDAD_DECIMALES) + 'f',
      [Fieldbyname('Cantidad').asFloat]);

    FrmEArticulos.cbx_grupo.keyvalue := id_grupo;
    FrmEArticulos.cbx_bodega.keyvalue := id_bodega;

    sql.clear;
    sql.add('select * from conversion_unid where id_articulo=' +
      FrmMArticulos.sgrid.fields[0].Asstring);
    open;
    FrmEArticulos.EInvxCompra.Text :=
      Format('%12.' + IntToStr(CANTIDAD_DECIMALES) + 'f',
      [StrToFloat(Fieldbyname('invxcompra').Asstring)]);
    FrmEArticulos.ERecetaxInv.Text :=
      Format('%12.' + IntToStr(CANTIDAD_DECIMALES) + 'f',
      [StrToFloat(Fieldbyname('recetaxinv').Asstring)]);
    FrmEArticulos.EinvxcompraUti.Text :=
      Format('%12.' + IntToStr(CANTIDAD_DECIMALES) + 'f',
      [StrToFloat(Fieldbyname('INVXUTILIZABLE').Asstring)]);
    id_unid_compra := Fieldbyname('id_unid_compra').AsInteger;
    id_unid_inventario := Fieldbyname('id_unid_inventario').AsInteger;
    id_unid_receta := Fieldbyname('id_unid_receta').AsInteger;

    FrmEArticulos.cbx_compra.keyvalue := id_unid_compra;

    sql.clear;
    sql.add('select nombre from unidad where id_unidad=' +
      IntToStr(id_unid_compra));
    open;
    UnidCompra := Fieldbyname('nombre').Asstring;

    FrmEArticulos.cbx_inventario.keyvalue := id_unid_inventario;

    FrmEArticulos.cbx_receta.keyvalue := id_unid_receta;
    sql.clear;
    sql.add('select nombre from unidad where id_unidad=' +
      IntToStr(id_unid_receta));
    open;
    UnidReceta := Fieldbyname('nombre').Asstring;

    FrmEArticulos.lblprecio.Caption := cbx_compra.Text;
    FrmEArticulos.lblstock.Caption := cbx_inventario.Text;
    FrmEArticulos.lbinvxcompra.Caption := cbx_inventario.Text + ' X ' +
      cbx_compra.Text;
    FrmEArticulos.lbrecetaxinv.Caption := cbx_receta.Text + ' X ' +
      cbx_inventario.Text;
    FrmEArticulos.XUtilizable.Caption := ' Utilizable';

    sql.clear;
    sql.add('select valor from parametro where codigo = 54');
    open;
    if Fieldbyname('valor').AsInteger = 1 then
    begin
      cbx_compra.enabled := False;
      cbx_inventario.enabled := False;
      cbx_receta.enabled := False;
      EInvxCompra.enabled := False;
      ERecetaxInv.enabled := False;
      chk_receta.enabled := False;
      MOV_VALIDA := True;
      vueltas := vueltas + 1;
    end
    else
    begin
      cbx_compra.enabled := True;
      cbx_inventario.enabled := True;
      cbx_receta.enabled := True;
      chk_receta.enabled := True;
      MOV_VALIDA := True;
      vueltas := vueltas + 1;
    end;
    if USA_EDICION_ARTICULO then
    begin
      /// VALIDO SI HA PARTICIPADO DENTRO DEL PERIODO
      sql.clear;
      sql.add('select top 1 id_mov from movart where tipo=0 order by id_mov desc');
      open;
      if Fieldbyname('id_mov').AsInteger > 0 then
      begin
        IdMov := Fieldbyname('id_mov').AsInteger;
        sql.clear;
        sql.add('select count(nmov) as sum from detmovart where id_Articulo=' +
          FrmMArticulos.sgrid.fields[0].Asstring + ' and id_mov>' +
          IntToStr(IdMov));
        open;
        if Fieldbyname('sum').AsInteger >= 1 then
        begin
          cbx_compra.enabled := False;
          cbx_inventario.enabled := False;
          cbx_receta.enabled := False;
          EInvxCompra.enabled := False;
          ERecetaxInv.enabled := False;
          chk_receta.enabled := False;
          Precio.enabled := False;
          sinicial.enabled := False;
          showmessage('Existen Movimientos dentro del periodo' + chr(13) +
            'por lo cual no es posible la Edicion del Articulo ' +
            FrmMArticulos.sgrid.fields[1].Asstring)
        End;
      end;

      if FrmEArticulos.cbx_articulo.Text <> '' then
        FrmEArticulos.Precio.enabled := False;
    end;
    close;
  end;

  // BY HSB
  ModuloBd.QryExecute.close;
  ModuloBd.QryExecute.sql.Text :=
    'select count(nmov) as sum from detmovart where id_Articulo=' +
    trim(FrmEArticulos.LblId_Articulo.Caption) + ' and id_tipo<>1';
  ModuloBd.QryExecute.open;
  if ModuloBd.QryExecute.Fieldbyname('sum').AsInteger >= 1 then
  begin
    sinicial.enabled := False;
  End;

  // LLENO GRILLA DE REBAJE
  with ModuloBd.qSS do
  begin
    sql.clear;
    sql.add(lowercase('select b.id_Bodega,B.nombre,C.id_centroIngreso ' +
      'from bodega B, CIngreso_Bodega C where C.id_articulo=' +
      LblId_Articulo.Caption + ' and' +
      ' C.id_bodega=B.id_bodega order by C.Id_CentroIngreso'));
    open;
    // for i:=1 to SgRebaje.rowcount-2 do
    i := 1;
    while not eof do
    begin
      // PRIMERAS COLUMNAR CARGADAS EN CREATE DE ARTICULOS
      sgRebaje.Rows[i].Strings[2] := Fieldbyname('id_bodega').Asstring;
      sgRebaje.Rows[i].Strings[3] := Fieldbyname('Nombre').Asstring;
      inc(i);
      Next;
    end;
  end;
  PrecioAnt := StrToFloat(Precio.Text);
end;

procedure TFrmEArticulos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // inherited;

end;

procedure TFrmEArticulos.FormCreate(Sender: TObject);
Var
  s: String;
begin
end;

procedure TFrmEArticulos.PrecioKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', '.', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmEArticulos.rbotrosClick(Sender: TObject);
begin
  inherited;
 if (rbotros.Checked) then
  begin
    DCarnes.Checked := False;
    DNinguno.Checked := False;
    DHarina.Checked:=False;
  end;
end;

procedure TFrmEArticulos.sinicialExit(Sender: TObject);
var
  i, code: integer;
begin
  val(sinicial.Text, i, code);
  if code <> 0 then
  begin
    showmessage('Debe ingresar sólo números');
    Exit;
  end;

  // val(sinicial.Text, i, code);
  // if code <> 0 then
  // sinicial.Text := '1';
end;

procedure TFrmEArticulos.sMaxExit(Sender: TObject);
var
  code: integer;
  i: real;
begin
  if StrToFloat(sMax.Text) <= StrToFloat(smin.Text) then
  Begin
    showmessage('Stock Máximo debe ser mayor al Stock Mínimo');
  End;
  if StrToFloat(sCritico.Text) >= StrToFloat(sMax.Text) then
  Begin
    showmessage('Stock Máximo debe ser mayor al Stock Reposición');
  End;
end;

procedure TFrmEArticulos.sMaxKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', '.', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmEArticulos.sminExit(Sender: TObject);
var
  code: integer;
  i: real;
begin
  if StrToFloat(sCritico.Text) <= StrToFloat(smin.Text) then
  Begin
    showmessage('Stock Mínimo debe ser menor al Stock Reposición');
  End;
  if StrToFloat(smin.Text) >= StrToFloat(sMax.Text) then
  Begin
    showmessage('Stock Mínimo debe ser Menor al Stock Maximo');
  End;

end;

procedure TFrmEArticulos.sminKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', '.', chr(8), chr(46)]) then
    Key := chr(0);
end;

function TFrmEArticulos.notienestockencero(idart: string): boolean;
var
  s: string;
begin
  //
  Result := False;
  // and ID_BODEGA=' + cbx_bodega.keyvalue + '
  ModuloBd.qSS_Query1.close;
  s := 'select cantidad from stock_bodega where ID_ARTICULO=' + idart +
    '  and cantidad <> 0';
  ModuloBd.qSS_Query1.sql.Text := s;
  ModuloBd.qSS_Query1.open;
  if ModuloBd.qSS_Query1.recordcount > 0 then
    Result := True;

end;

procedure TFrmEArticulos.ERecetaXInvExit(Sender: TObject);
var
  w: string;
  r: real;
  code: integer;
begin
  val(ERecetaxInv.Text, r, code);
  if code = 0 then
  begin
    w := ERecetaxInv.Text;
    w[pos(',', w)] := '.';
    ERecetaxInv.Text := w;
  end
  else
    showmessage('Conversion no válida');
end;

procedure TFrmEArticulos.EInvXCompraExit(Sender: TObject);
var
  w: string;
  r: real;
  code: integer;
begin
  val(EInvxCompra.Text, r, code);
  if code = 0 then
  begin
    w := EInvxCompra.Text;
    w[pos(',', w)] := '.';
    EInvxCompra.Text := w;
  end
  else
    showmessage('Conversión no válida');

end;

procedure TFrmEArticulos.EInvXCompraKeyPress(Sender: TObject; var Key: Char);
var
  w: Pchar;
begin
  If Key = ',' then
  begin
    w := Pchar(EInvxCompra.Text);
    showmessage(w);
    w[StrLen(w) + 1] := '.';
    EInvxCompra.Text := w;
    showmessage('Los decimales ingreselos con un punto');
  end;
end;

procedure TFrmEArticulos.EInvXCompraUtiExit(Sender: TObject);
var
  w: string;
  r: real;
  code: integer;
begin
  val(EinvxcompraUti.Text, r, code);
  if code = 0 then
  begin
    w := EinvxcompraUti.Text;
    w[pos(',', w)] := '.';
    EinvxcompraUti.Text := w;
  end
  else
    showmessage('Conversión no válida');

  if trim(EinvxcompraUti.Text) = '' then
    EinvxcompraUti.Text := EInvxCompra.Text;

  if StrToFloat(EinvxcompraUti.Text) > StrToFloat(EInvxCompra.Text) then
  Begin
    if MessageDlg('LA CANTIDAD UTILIZABLE ES' + chr(13) +
      'MAYOR A LA DE INVENTARIO ' + #13 + #13 + '¿ESTÁ CORRECTO?', mtCustom,
      [mbYes, mbNo], 0) = mrNo then
    begin
      EinvxcompraUti.SetFocus;
      Exit;
    end;
  End;
end;

procedure TFrmEArticulos.EInvXCompraUtiKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', '.', chr(8)]) then
    Key := chr(0);

end;

procedure TFrmEArticulos.ERecetaXInvKeyPress(Sender: TObject; var Key: Char);
var
  w: Pchar;
begin
  If not(Key in ['0' .. '9', '.', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmEArticulos.ENombreExit(Sender: TObject);
var
  Sw: boolean;
  Nom: string;
begin

  ENombre.Text := trim(Text2BD(ENombre.Text));

  Sw := False;
  if (uppercase(NomArtold) <> uppercase(ENombre.Text)) then
  // VERIFICO QUE EL NOMBRE CAMBIE
  begin
    Sw := False;
    tSSArticuloT.open;
    while (Not tSSArticuloT.eof) and (Sw = False) do
    begin
      Nom := tSSArticuloT.FieldValues['Nombre'];
      if uppercase(Nom) = uppercase(ENombre.Text) then
        Sw := True
      else
        tSSArticuloT.Next;
    end;
  end;
  if Sw then
  begin
    showmessage('El nombre "' + ENombre.Text + '" ya está siendo utilizado');
    ENombre.Text := '';
    ENombre.SetFocus;
    Exit;
  end;
  tSSArticuloT.close;

end;

procedure TFrmEArticulos.CbUCompraExit(Sender: TObject);
begin
  { inherited; }

end;

procedure TFrmEArticulos.CbUCompraKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  { inherited; }

end;

procedure TFrmEArticulos.CbUInventarioExit(Sender: TObject);
begin
  { inherited; }

end;

procedure TFrmEArticulos.CbURecetaExit(Sender: TObject);
begin
  { inherited; }
end;

procedure TFrmEArticulos.cbx_compraExit(Sender: TObject);
begin
  inherited;
  if cbx_compra.keyvalue > 0 then
    // lbl_fleteunoid.caption:=cbx_compra.Text;

end;

procedure TFrmEArticulos.chkArticuloElaboradoClick(Sender: TObject);
begin
  inherited;
  if chkArticuloElaborado.Checked = False then
  begin
    cbxRecetas.keyvalue := 0;
    cbxRecetas.enabled := False;
    FrmEArticulos.cbxRecetas.Color := clBtnFace;

  end
  else
  begin
    cbxRecetas.keyvalue := 0;
    cbxRecetas.enabled := True;
    // cbxRecetas.Enabled:=False;
    FrmEArticulos.cbxRecetas.Color := clWindow;
  end;
end;

procedure TFrmEArticulos.Cod_softlandKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '_', '-', '*', #8]) THEN
    Key := #0;

end;

procedure TFrmEArticulos.dias_congKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TFrmEArticulos.dias_descongKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TFrmEArticulos.dias_refriKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TFrmEArticulos.dias_secoKeyPress(Sender: TObject; var Key: Char);
begin

  inherited;
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TFrmEArticulos.DVencKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmEArticulos.Button1Click(Sender: TObject);
begin
  DetMovArtARTStock(strToInt(LblId_Articulo.Caption), Fnid_movcp, 0);
  DetMovArtenStock(strToInt(LblId_Articulo.Caption), Fnid_movcp, 0);
end;

procedure TFrmEArticulos.Button3Click(Sender: TObject);
var
  total, i: integer;
begin
  PQueryADO(ModuloBd.qSS, 'select count(id_articulo) as cuantos from articulo',
    'o', 'Ingresando guia sin orden');
  if not ModuloBd.qSS.eof then
    total := ModuloBd.qSS.Fieldbyname('cuantos').AsInteger;
  i := 1;
  PQueryADO(ModuloBd.qSS, 'select id_articulo from articulo', 'o',
    'Ingresando guia sin orden');
  While not ModuloBd.qSS.eof do
  begin
    DetMovArtARTStock(ModuloBd.qSS.Fieldbyname('id_articulo').AsInteger,
      Fnid_movcp, 0);
    DetMovArtenStock(ModuloBd.qSS.Fieldbyname('id_articulo').AsInteger,
      Fnid_movcp, 0);
    Button3.Caption := IntToStr(i) + ' de ' + IntToStr(total);
    inc(i);
    ModuloBd.qSS.Next;
    //Application.processmessages;
  end;
  showmessage('actualización finalizada');

  Button3.Caption := 'recalc TODOS';

end;

procedure TFrmEArticulos.Button4Click(Sender: TObject);
begin
  Application.CreateForm(TfrmActualizaCostoStock, frmActualizaCostoStock);
  frmActualizaCostoStock.tag := strToInt(LblId_Articulo.Caption);
  frmActualizaCostoStock.ShowModal;
  frmActualizaCostoStock.Destroy;
end;

procedure TFrmEArticulos.Button2Click(Sender: TObject);
begin
  // inherited;
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmEArticulos.EdescripcionExit(Sender: TObject);
begin
  inherited;
  Edescripcion.Text := trim(Text2BD(Edescripcion.Text));
end;

procedure TFrmEArticulos.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  IF NOT(Key in ['0' .. '9', #8, '.']) THEN
    Key := #0;
end;

procedure TFrmEArticulos.bt_vercodbarraClick(Sender: TObject);
begin
  inherited;
  FrmEArticulos.St_UCompra.Caption := cbx_compra.Text;
  FrmEArticulos.St_UInventario.Caption := cbx_inventario.Text;
  FrmEArticulos.Pn_CodBarraArt.visible := True;
  FrmEArticulos.Pn_CodBarraArt.BringToFront;
  FrmEArticulos.Pn_CodBarraArt.visible := True;
end;

end.
