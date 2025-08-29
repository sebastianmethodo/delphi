unit UFrmMNotaAjuste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, shared, decgral,
  UFRMUTILITARIOS,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMNotaAjuste = class(TForm)
    g: TDBGrid;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    DataSource1: TDataSource;
    EPatron: TEdit;
    GroupBox1: TGroupBox;
    Edit1: TEdit;
    Txt_EstadoNCCentralizador: TEdit;
    Edit2: TEdit;
    qSS_Qm: TADOQuery;
    qSS_Qmid_mov: TStringField;
    qSS_Qmnombre: TWideStringField;
    qSS_Qmborigen: TWideStringField;
    qSS_Qmnc_fecha: TDateField;
    qSS_QmESTADO_AJUSTE_BODEGA: TStringField;
    tver: TRadioGroup;
    qSS_Qmid_notacredito: TAutoIncField;
    procedure EditarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure tverClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMNotaAjuste: TFrmMNotaAjuste;
  finicio: string;
  CostoPP: real;
  CierraVentana: Boolean;

implementation

uses DmBD, UFrmNotaAjuste, Main, uClaveEditarDocumento, UFrmNotaCredito;

{$R *.DFM}

procedure TFrmMNotaAjuste.EditarClick(Sender: TObject);
var

   sg: TStringList;

   i, tipo, TipoNota: integer;

   sidbodega, s, bori, bdest: string;

   cant, ttotal, preciounit, imp1, imp2, total, precsinimp2, precneto, fiva,
   TotalDescto, SubTotal: real;

begin

   if qSS_Qm.recordcount = 0 then begin

      Application.MessageBox('¡Primero debe seleccionar la nota!', 'Error', MB_OK + MB_ICONEXCLAMATION);
      exit;

   end;

   s := 'select * from nota_credito nc, proveedor p where id_mov=' + trim(FrmMNotaAjuste.g.fields[0].asString)
       +' and nc.id_proveedor=p.id_proveedor';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Vales de Consumo:');

   TipoNota := ModuloBD.qSS.fieldbyname('NC_CLASE').asInteger;

   if TipoNota = 8 then begin

      FrmNotaAjuste.Bt_Imprime.Enabled := true;
      FrmNotaAjuste.LimpiaGrillas;
      FrmNotaAjuste.edicion := true;
      FrmNotaAjuste.gbnota.Enabled := false;
      FrmNotaAjuste.rbCCantidad.Enabled := false;
      FrmNotaAjuste.rbCPrecio.Enabled := false;
      FrmNotaAjuste.BtnProcesar.Enabled := false;
      FrmNotaAjuste.btnsolicita.Enabled := false;
      FrmNotaAjuste.sestado := qSS_QmESTADO_AJUSTE_BODEGA.asString;

      if   (qSS_QmESTADO_AJUSTE_BODEGA.asString = 'P')
      then FrmNotaAjuste.ESTADO_AJUSTE_BODEGA := 'P'
      else
      if   (qSS_QmESTADO_AJUSTE_BODEGA.IsNull)
      then FrmNotaAjuste.ESTADO_AJUSTE_BODEGA := ''
      else FrmNotaAjuste.ESTADO_AJUSTE_BODEGA := qSS_QmESTADO_AJUSTE_BODEGA.asString;

      if (qSS_QmESTADO_AJUSTE_BODEGA.asString = 'A') or (qSS_QmESTADO_AJUSTE_BODEGA.asString = 'I') then begin

         FrmNotaAjuste.Fecha.Enabled := false;
         FrmNotaAjuste.ndocto.Enabled := false;
         FrmNotaAjuste.bt_agrega.Enabled := false;
         FrmNotaAjuste.SgIngredientes.Enabled := false;
         FrmNotaAjuste.cbBodega.Enabled := false;
         FrmNotaAjuste.Eliminar.Enabled := false;
         FrmNotaAjuste.edglosa.Enabled := false;
         FrmNotaAjuste.BtnAutorizar.Enabled := false;
         FrmNotaAjuste.Bt_Imprime.Enabled := true;

      end
      else
      if qSS_QmESTADO_AJUSTE_BODEGA.asString = 'P' then begin

         FrmNotaAjuste.Fecha.Enabled := true;
         FrmNotaAjuste.ndocto.Enabled := true;
         FrmNotaAjuste.SgIngredientes.Enabled := true;
         FrmNotaAjuste.cbBodega.Enabled := true;
         FrmNotaAjuste.BtnAutorizar.Enabled := true;
         FrmNotaAjuste.bt_agrega.Enabled := true;
         FrmNotaAjuste.Eliminar.Enabled := true;
         FrmNotaAjuste.edglosa.Enabled := true;

      end;

   end
   else begin

      FrmNotaCredito.Bt_Imprime.Enabled := true;
      FrmNotaCredito.LimpiaGrillas;
      FrmNotaCredito.edicion := true;
      FrmNotaCredito.rbCCantidad.Enabled := true;
      FrmNotaCredito.rbCPrecio.Enabled := true;
      FrmNotaCredito.rbambas.Enabled := true;

      FrmNotaCredito.BtnProcesar.Enabled := false; // Alejandra

   end;


   if not TienePrivilegio(Operador, EDICIONNOTAAJUSTE) then begin

      if   TipoNota = 8
      then FrmNotaAjuste.Eliminar.Enabled := false
      else FrmNotaCredito.Eliminar.Enabled := false

   end
   else begin

      if TipoNota = 8 then begin

         FrmNotaAjuste.BtnProcesar.Enabled := true;
         FrmNotaAjuste.Eliminar.Enabled := true;

      end
      else begin

         FrmNotaCredito.BtnProcesar.Enabled := true;
         FrmNotaCredito.Eliminar.Enabled := true;

      end;

   end;

   if TipoNota = 8 then begin

      for i := 1 to FrmNotaAjuste.SgIngredientes.RowCount
      do  FrmNotaAjuste.SgIngredientes.Rows[i].clear;

      FrmNotaAjuste.SgIngredientes.RowCount := 2;

      s := 'select nc.id_proveedor, p.nombre, p.rut, cast(p.dv as char) as dv, nc.NC_NDOCTO, nc.id_mov, nc.ID_NOTACREDITO, nc.NC_FECHA, NC.ESTADO_CENTRALIZADOR, '
         + 'NC.ID_FACTURA, NC.DESCRIPCION from nota_credito nc, proveedor p where id_mov=' + trim(FrmMNotaAjuste.g.fields[0].asString)
         + ' and nc.id_proveedor=p.id_proveedor';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Vales de Consumo:');

      // BY HSB para el boton imprimir
      s := 'select id from razones_ajuste_bodega where nombre=' + QuotedStr(ModuloBD.qSS.fieldbyname('descripcion').asString);
      ModuloBD.QryExecute.Close;
      ModuloBD.QryExecute.SQL.Text := s;
      ModuloBD.QryExecute.open;

      FrmNotaAjuste.edglosa.KeyValue := ModuloBD.QryExecute.fieldbyname('id').asInteger;

      FrmNotaAjuste.codProv.Text := ModuloBD.qSS.fieldbyname('id_proveedor').asString;
      FrmNotaAjuste.prov.Text    := ModuloBD.qSS.fieldbyname('nombre').asString;
      FrmNotaAjuste.rut.Text     := ModuloBD.qSS.fieldbyname('rut').asString;
      FrmNotaAjuste.dv.Text      := ModuloBD.qSS.fieldbyname('dv').asString;
      FrmNotaAjuste.ndocto.Text  := ModuloBD.qSS.fieldbyname('nc_ndocto').asString;
      FrmNotaAjuste.eid_mov.Text := ModuloBD.qSS.fieldbyname('id_mov').asString;
      FrmNotaAjuste.eNC.Text     := ModuloBD.qSS.fieldbyname('id_notacredito').asString;
      FrmNotaAjuste.Fecha.date   := StrToDate(ModuloBD.qSS.fieldbyname('nc_fecha').asString);

      FrmMNotaAjuste.Txt_EstadoNCCentralizador.Text := ModuloBD.qSS.fieldbyname('estado_centralizador').asString;
      FrmNotaAjuste.txt_idfactura.Text := ModuloBD.qSS.fieldbyname('id_factura').asString;

   end
   else begin

      for i := 1 to FrmNotaCredito.SgIngredientes.RowCount
      do  FrmNotaCredito.SgIngredientes.Rows[i].clear;

      FrmNotaCredito.SgIngredientes.RowCount := 2;

      s := 'select nc.nc_clase, nc.nc_ndocto, nc.id_mov, nc.id_notacredito, nc.nc_fecha, nc.estado_centralizador, nc.id_factura, '
          +'nc.descripcion, p.id_proveedor, p.RUT, p.DV, p.nombre '
          +'from nota_credito nc, proveedor p where id_mov=' + trim(FrmMNotaAjuste.g.fields[0].asString)
          +' and nc.id_proveedor=p.id_proveedor';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Vales de Consumo:');

      // BY HSB para el boton imprimir
      FrmNotaCredito.NACIMPRE := ModuloBD.qSS.fieldbyname('NC_CLASE').asInteger;

      FrmNotaCredito.edglosa.Text  := ModuloBD.qSS.fieldbyname('descripcion').asString;
      FrmNotaCredito.codProv.Text  := ModuloBD.qSS.fieldbyname('id_proveedor').asString;
      FrmNotaCredito.prov.Text     := ModuloBD.qSS.fieldbyname('nombre').asString;
      FrmNotaCredito.rut.Text      := ModuloBD.qSS.fieldbyname('rut').asString;
      FrmNotaCredito.dv.Text       := ModuloBD.qSS.fieldbyname('dv').asString;
      FrmNotaCredito.ndocto.Text   := ModuloBD.qSS.fieldbyname('nc_ndocto').asString;
      FrmNotaCredito.eid_mov.Text  := ModuloBD.qSS.fieldbyname('id_mov').asString;
      FrmNotaCredito.eNC.Text      := ModuloBD.qSS.fieldbyname('id_notacredito').asString;
      FrmNotaCredito.Fecha.date    := StrToDate(ModuloBD.qSS.fieldbyname('nc_fecha').asString);
      FrmNotaCredito.Fecha.Enabled := false;

      FrmMNotaAjuste.Txt_EstadoNCCentralizador.Text := ModuloBD.qSS.fieldbyname('estado_centralizador').asString;
      FrmNotaCredito.txt_idfactura.Text := ModuloBD.qSS.fieldbyname('id_factura').asString;

   end;

   if TipoNota <> 8 then begin

      s := 'select f.id_factura,cast(CONCAT(''N.FACT: '',f.nfactura,'' - '',p.nombre, '' - Fecha: '',f.fecha) as CHAR) as glosa '
          +' from factura f , proveedor p where f.id_proveedor=p.id_proveedor '
          +' and f.id_proveedor = ' + ModuloBD.qSS.fieldbyname('id_proveedor').asString
          +' and f.id_factura = ' + ModuloBD.qSS.fieldbyname('id_factura').asString;
      PQueryADO(ModuloBD.qSS2, s, 'o', '');

      FrmNotaCredito.Txt_FacturaProveedor.Top   := 96;
      FrmNotaCredito.Txt_FacturaProveedor.Width := 409;
      FrmNotaCredito.Txt_FacturaProveedor.Left  := 96;
      FrmNotaCredito.Txt_FacturaProveedor.Text  := ModuloBD.qSS2.fieldbyname('glosa').asString;

      FrmNotaCredito.cbx_factura.Visible          := false;
      FrmNotaCredito.Txt_FacturaProveedor.Visible := true;
      FrmNotaCredito.Txt_FacturaProveedor.Enabled := false;

   end;

   if not((TipoNota = 8) or (TipoNota = 12)) then begin // NO ES NOTA DE AJUSTE --> UNIDAD DE INVENTARIO

      s := 'select a.id_articulo, a.nombre, a.impuesto1, a.impuesto2, dn.id_notacredito, dn.dnc_preciounit, dn.DNC_PRECIOUNIT_MODIFICADO, '
          +'dn.DNC_CANTIDAD_NUEVA, dn.DNC_DIFERENCIA, dn.dnc_cantidad, dn.id_proveedor, cu.id_unid_compra, cu.invxcompra, u.id_unidad, '
          +'u.abrev, d.id_mov,d.id_bodega, dn.desc_porc, dn.desc_monto, dn.recargo_monto, a.precio '
          +'from articulo a, detalle_nc dn, conversion_unid cu, unidad u, detmovart d '
          +'where a.id_articulo=dn.id_articulo and  cu.id_articulo=a.id_articulo '
          +'and u.id_unidad=cu.id_unid_compra and d.id_mov = ' + FrmNotaCredito.eid_mov.Text
          +' and d.id_articulo = dn.id_articulo and dn.id_notacredito = ' + FrmNotaCredito.eNC.Text;

      FrmNotaCredito.Eliminar.Visible  := true;
      FrmNotaCredito.bt_agrega.Visible := true;

   end
   else begin

      if (qSS_QmESTADO_AJUSTE_BODEGA.asString = 'P') then begin

         s := 'select d.id_detallenc, d.id_articulo, d.DESC_MONTO, d.DESC_PORC, d.DNC_CANTIDAD, d.DNC_CANTIDAD_NUEVA, d.DNC_DIFERENCIA,'
            + 'd.DNC_PRECIOUNIT, d.DNC_PRECIOUNIT_MODIFICADO, d.FLETE_UNIT, d.RECARGO_MONTO, n.nc_ndocto,n.id_bodega_ajuste,'
            + 'n.nc_fecha,p.nombre as n_proveedor, a.IMPUESTO1, a.IMPUESTO2 '
            + 'from detalle_nc d, articulo a , conversion_unid c, unidad u, nota_credito n , '
            + 'proveedor p where a.id_articulo=d.id_articulo and  c.id_articulo=a.id_articulo '
            + 'and u.id_unidad=c.id_unid_inventario  and n.id_notacredito = ' + FrmNotaAjuste.eNC.Text
            + ' and n.id_proveedor = p.id_proveedor   and n.id_notacredito=d.id_notacredito ';

      end
      else begin

         s := 'SELECT id_bodega_ajuste from nota_credito where id_notacredito = ' + FrmNotaAjuste.eNC.Text;

      end;

      FrmNotaAjuste.Eliminar.Visible      := false;
      FrmNotaAjuste.bt_agrega.Visible     := false;
      FrmNotaAjuste.Bt_Imprime.Visible    := true;
      FrmNotaAjuste.BtnProcesar.Enabled   := false;
      FrmNotaAjuste.codProv.Enabled       := false;
      FrmNotaAjuste.prov.Enabled          := false;

   end;

   PQueryADO(ModuloBD.qSS, s, 'o', 'Vales de Consumo:');

   i := 1;

   tipo := TipoNota; // ModuloBD.qvacia.fieldbyname('id_tipo').asInteger;

   if TipoNota = 8 then begin

      case tipo of

         5, 8, 11: FrmNotaAjuste.rbCCantidad.Checked := true;
         6, 7, 12: FrmNotaAjuste.rbCPrecio.Checked := true;

      end;

   end
   else begin

      case tipo of

         5, 8, 11: FrmNotaCredito.rbCCantidad.Checked := true;
         6, 7, 12: FrmNotaCredito.rbCPrecio.Checked := true;
         13: FrmNotaCredito.rbambas.Checked := true;

      end;

   end;

   if TipoNota = 8 then begin

      s := 'SELECT nombre FROM bodega WHERE id_bodega=' + IntToStr(ModuloBD.qSS.fieldbyname('id_bodega_ajuste').AsInteger);
      PQueryADO(ModuloBD.qSS4, s, 'o', 'Vales de Consumo:');

      FrmNotaAjuste.cbBodega.ItemIndex := FrmNotaAjuste.cbBodega.items.indexof(ModuloBD.qSS4.fieldbyname('nombre').asString);
      FrmNotaAjuste.cbBodega.Enabled := true;
      FrmNotaAjuste.txt_editabodega.Text := FrmNotaAjuste.cbBodega.Text;

      if (qSS_QmESTADO_AJUSTE_BODEGA.asString <> 'P') then begin

         if   (qSS_QmESTADO_AJUSTE_BODEGA.asString = 'A') or
              (qSS_QmESTADO_AJUSTE_BODEGA.asString = 'I')
         then FrmNotaAjuste.cbBodega.Enabled := false;

      end;

   end;

   if (qSS_QmESTADO_AJUSTE_BODEGA.asString = 'P') then begin

      s := 'select a.id_articulo,a.nombre,a.impuesto1,a.impuesto2,dn.id_notacredito,dn.dnc_preciounit,dn.DNC_PRECIOUNIT_MODIFICADO,'
          +'dn.DNC_CANTIDAD_NUEVA,dn.DNC_DIFERENCIA,dn.dnc_cantidad,dn.id_proveedor, cu.id_unid_compra,cu.invxcompra,u.id_unidad,u.abrev '
          +'from articulo a, detalle_nc dn, conversion_unid cu, unidad u, nota_credito nc '
          +'where a.id_articulo=dn.id_articulo and  cu.id_articulo=a.id_articulo '
          +'and nc.id_notacredito=dn.id_notacredito and u.id_unidad=cu.id_unid_compra '
          +' and nc.id_mov = ' + qSS_Qmid_mov.asString;

      PQueryADO(ModuloBD.qSS, s, 'o', '');

   end
   else begin

      s := 'SELECT dn.id_articulo, dn.DNC_CANTIDAD_NUEVA, dn.DNC_CANTIDAD, dn.DNC_PRECIOUNIT, dn.DNC_PRECIOUNIT_MODIFICADO, '
          +'dn.DNC_CANTIDAD_NUEVA, dn.DNC_DIFERENCIA, a.NOMBRE, a.IMPUESTO1, a.IMPUESTO2, cu.ID_UNID_INVENTARIO, u.ABREV '
          +'FROM detalle_nc dn INNER JOIN  articulo a ON dn.id_articulo=a.ID_ARTICULO '
          +'INNER JOIN conversion_unid cu ON a.ID_ARTICULO=cu.ID_ARTICULO '
          +'INNER JOIN unidad u ON cu.ID_UNID_INVENTARIO=u.ID_UNIDAD '
          +'WHERE dn.id_notacredito=' + FrmNotaAjuste.eNC.Text;

      PQueryADO(ModuloBD.qSS, s, 'o', '');

   end;

   ModuloBD.qSS.first;

   while not ModuloBD.qSS.eof do begin

      cant       := ModuloBD.qSS.fieldbyname('dnc_cantidad').asFloat;
      preciounit := ModuloBD.qSS.fieldbyname('dnc_PrecioUnit').asFloat;
      imp1       := cant * preciounit * ModuloBD.qSS.fieldbyname('impuesto1').asFloat / 100;
      imp2       := cant * preciounit * ModuloBD.qSS.fieldbyname('impuesto2').asFloat / 100;

      total := (ModuloBD.qSS.fieldbyname('DNC_CANTIDAD_NUEVA').asFloat -
                ModuloBD.qSS.fieldbyname('DNC_CANTIDAD').asFloat) *
                ModuloBD.qSS.fieldbyname('DNC_PRECIOUNIT').asFloat +
               (ModuloBD.qSS.fieldbyname('DNC_PRECIOUNIT_MODIFICADO').asFloat -
                ModuloBD.qSS.fieldbyname('DNC_PRECIOUNIT').asFloat) *
                ModuloBD.qSS.fieldbyname('DNC_CANTIDAD_NUEVA').asFloat;

      sg := TStringList.Create;

      precsinimp2 := abs(total) / (1 + (ModuloBD.qSS.fieldbyname('impuesto2').asFloat / 100));
      precneto    := abs(precsinimp2);
      fiva        := abs(precneto) * 0.19;

      if   total > 0
      then imp1 := fiva
      else imp1 := (fiva * -1);

      with sg do begin

         Add(ModuloBD.qSS.fieldbyname('id_articulo').asString);
         Add(ModuloBD.qSS.fieldbyname('nombre').asString);
         Add(n2bd(cant));
         Add(n2bd(ModuloBD.qSS.fieldbyname('DNC_CANTIDAD_NUEVA').asFloat));

         // BY HSB modificado 27/04/2022 pedido por ricardo
         if   cant > ModuloBD.qSS.fieldbyname('DNC_CANTIDAD_NUEVA').asFloat
         then Add(n2bd(ModuloBD.qSS.fieldbyname('DNC_DIFERENCIA').asFloat * -1))
         else Add(n2bd(ModuloBD.qSS.fieldbyname('DNC_DIFERENCIA').asFloat));

         Add(n2bd(preciounit));
         Add(n2bd(ModuloBD.qSS.fieldbyname('DNC_PRECIOUNIT_MODIFICADO').asFloat));
         Add(ModuloBD.qSS.fieldbyname('Abrev').asString);
         Add(n2bd(total));
         Add(n2bd(imp1));
         Add(n2bd(imp2));

      end;

      FrmNotaAjuste.SgIngredientes.Rows[i] := sg;
      FrmNotaAjuste.sgc.Rows[i] := sg;
      FrmNotaAjuste.SgIngredientes.RowCount := FrmNotaAjuste.SgIngredientes.RowCount + 1;
      FrmNotaAjuste.sgc.RowCount := FrmNotaAjuste.sgc.RowCount + 1;

      sg.free;

      ModuloBD.qSS.next;

      i := i + 1

   end;

   if tipo = 8 then begin

      FrmNotaAjuste.showmodal;
      PUEDE_EDITAR := false;

   end;

   FrmMNotaAjuste.qSS_Qm.Close;

   case tver.ItemIndex of

      0:
      begin

         FrmMNotaAjuste.qSS_Qm.SQL.Text := 'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, '
                                          +'p.nombre, m.borigen, nc.nc_fecha '
                                          +'from nota_credito nc, proveedor p, movart m where m.borigen='+QuotedStr('N.AJUSTE')
                                          +' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA='+QuotedStr('P');

      end;

      1:
      begin

         FrmMNotaAjuste.qSS_Qm.SQL.Text := 'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, '
                                          +'p.nombre, m.borigen, nc.nc_fecha '
                                          +'from nota_credito nc, proveedor p, movart m where m.borigen='+QuotedStr('N.AJUSTE')
                                          +' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA='+QuotedStr('A');

      end;

      2:
      begin

         FrmMNotaAjuste.qSS_Qm.SQL.Text := 'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, '
                                          +'p.nombre, m.borigen, nc.nc_fecha '
                                          +'from nota_credito nc, proveedor p, movart m where m.borigen='+QuotedStr('N.AJUSTE')
                                          +' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov';

      end;

   end;

   FrmMNotaAjuste.qSS_Qm.open;

end;

procedure TFrmMNotaAjuste.BtnSalirClick(Sender: TObject);
var
  s: string;
begin

  PQueryADO(ModuloBD.qSS_QCierraFn, Edit2.Text, 'e', '');
  CierraVentana := true;

  Close;

end;

procedure TFrmMNotaAjuste.NuevoClick(Sender: TObject);
var
   i: integer;
begin

   if Self.Caption = 'Ajustes Bodega' then begin

      FrmNotaAjuste.edicion                      := false;
      FrmNotaAjuste.gbnota.Enabled               := true;
      FrmNotaAjuste.rbCCantidad.Enabled          := true;
      FrmNotaAjuste.Fecha.date                   := date;
      FrmNotaAjuste.Txt_FacturaProveedor.Visible := false;
      FrmNotaAjuste.Eliminar.Visible             := true;
      FrmNotaAjuste.bt_agrega.Visible            := true;
      FrmNotaAjuste.Bt_Imprime.Enabled           := false;

      for i := 1 to FrmNotaAjuste.SgIngredientes.RowCount
      do  FrmNotaAjuste.SgIngredientes.Rows[i].clear;

      FrmNotaAjuste.codProv.Text            := '';
      FrmNotaAjuste.prov.Text               := '';
      FrmNotaAjuste.rut.Text                := '';
      FrmNotaAjuste.dv.Text                 := '';
      FrmNotaAjuste.ndocto.Text             := '';
      FrmNotaAjuste.eid_mov.Text            := '';
      FrmNotaAjuste.eNC.Text                := '';
      FrmNotaAjuste.cbBodega.Enabled        := true;
      FrmNotaAjuste.Fecha.Enabled           := true;
      FrmNotaAjuste.SgIngredientes.RowCount := 2;
      FrmNotaAjuste.Fecha.date              := date;

      FrmNotaAjuste.btnsolicita.Enabled := true;

      if   qSS_QmESTADO_AJUSTE_BODEGA.asString = 'P'
      then FrmNotaAjuste.BtnAutorizar.Enabled := true
      else FrmNotaAjuste.BtnAutorizar.Enabled := false;

      FrmNotaAjuste.ESTADO_AJUSTE_BODEGA := 'P';

      FrmNotaAjuste.edglosa.ReadOnly     := false;
      FrmNotaAjuste.BtnAutorizar.Enabled := false;
      FrmNotaAjuste.Bt_Imprime.Enabled   := false;

      FrmNotaAjuste.cbBodega.Enabled       := true;
      FrmNotaAjuste.BtnAutorizar.Enabled   := true;
      FrmNotaAjuste.bt_agrega.Enabled      := true;
      FrmNotaAjuste.Eliminar.Enabled       := true;
      FrmNotaAjuste.edglosa.Enabled        := true;
      FrmNotaAjuste.Fecha.Enabled          := true;
      FrmNotaAjuste.ndocto.Enabled         := true;
      FrmNotaAjuste.SgIngredientes.Enabled := true;

      FrmNotaAjuste.show;

   end
   else begin

      FrmNotaCredito.edicion                      := false;
      FrmNotaCredito.gbnota.Enabled               := true;
      FrmNotaCredito.rbCCantidad.Enabled          := true;
      FrmNotaCredito.rbCPrecio.Enabled            := true;
      FrmNotaCredito.rbambas.Enabled              := true;
      FrmNotaCredito.Fecha.date                   := date;
      FrmNotaCredito.Txt_FacturaProveedor.Visible := false;
      FrmNotaCredito.cbx_factura.Visible          := true;
      FrmNotaCredito.Eliminar.Visible             := true;
      FrmNotaCredito.bt_agrega.Visible            := true;
      FrmNotaCredito.Bt_Imprime.Enabled           := false;

      for i := 1 to FrmNotaCredito.SgIngredientes.RowCount
      do  FrmNotaCredito.SgIngredientes.Rows[i].clear;

      FrmNotaCredito.codProv.Text            := '';
      FrmNotaCredito.prov.Text               := '';
      FrmNotaCredito.rut.Text                := '';
      FrmNotaCredito.dv.Text                 := '';
      FrmNotaCredito.ndocto.Text             := '';
      FrmNotaCredito.eid_mov.Text            := '';
      FrmNotaCredito.eNC.Text                := '';
      FrmNotaCredito.cbBodega.Enabled        := true;
      FrmNotaCredito.Fecha.Enabled           := true;
      FrmNotaCredito.SgIngredientes.RowCount := 2;
      FrmNotaCredito.Fecha.date              := date;
      FrmNotaCredito.cbx_factura.KeyValue    := -1;
      FrmNotaCredito.txt_idfactura.Text      := '';

      FrmNotaCredito.show;

   end;

end;

procedure TFrmMNotaAjuste.tverClick(Sender: TObject);
begin

   FrmMNotaAjuste.qSS_Qm.Close;

   case tver.ItemIndex of

      0:
      begin

         FrmMNotaAjuste.qSS_Qm.SQL.Text := 'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha '
                                          +'from nota_credito nc, proveedor p, movart m where m.borigen='+QuotedStr('N.AJUSTE')
                                          +' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA='+QuotedStr('P');

      end;

      1:
      begin

         FrmMNotaAjuste.qSS_Qm.SQL.Text := 'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha '
                                          +'from nota_credito nc, proveedor p, movart m where m.borigen='+QuotedStr('N.AJUSTE')
                                          +' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA='+QuotedStr('A');

      end;

      2:
      begin

         FrmMNotaAjuste.qSS_Qm.SQL.Text := 'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha '
                                          +'from nota_credito nc, proveedor p, movart m where m.borigen='+QuotedStr('N.AJUSTE')
                                          +' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov';

      end;

   end;

   FrmMNotaAjuste.qSS_Qm.open;

end;

procedure TFrmMNotaAjuste.FormActivate(Sender: TObject);
var
  s: String;
  sqlOK: Boolean;
begin

   s := 'delete from nota_credito where id_factura is null';
   PQueryADO(ModuloBD.qSS, s, 'e', 'Libero nota de credito erroneas');

   CierraVentana := false;

   if Caption = 'Ajustes Bodega' then begin

      tver.ItemIndex := 2;
      tver.Visible := true;

   end
   else begin

      tver.Visible := false;

   end;

   FrmMNotaAjuste.qSS_Qm.Close;

   if Caption = 'Ajustes Bodega' then begin

      FrmMNotaAjuste.qSS_Qm.SQL.Text := 'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha '
                                       +'from nota_credito nc, proveedor p, movart m where m.borigen='+QuotedStr('N.AJUSTE')
                                       +' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov';

   end
   else begin

      FrmMNotaAjuste.qSS_Qm.SQL.Text := 'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha '
                                       +'from nota_credito nc, proveedor p, movart m where m.borigen<>'+QuotedStr('N.AJUSTE')
                                       +' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov';

   end;

   FrmMNotaAjuste.qSS_Qm.open;

end;

procedure TFrmMNotaAjuste.BorrarClick(Sender: TObject);
var

   s, ndocto, Id_Nota, BO, BD, Id_Proveedor, id_operador, TipoMov, id_bodega, TopeIDMov, IdFacturaNC : string;

   id_mov, id_nc, id_articulo, id_mov_busca, Tipo_Nota, Mov, BOrigen, BDestino, id_mov_eliminacion, TipoNota,
   id_turno : integer;

   cant, InvXCompra, PUnitC, Impuesto2 : real;

   sqlOK : Boolean;

begin
   if not TienePrivilegio(Operador, 275) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   if   not TienePrivilegio(Operador, EDICIONNOTAAJUSTE)
   then Borrar.Enabled := false
   else Borrar.Enabled := true;

   s := 'select estado_centralizador from nota_credito where id_mov = ' + qSS_Qmid_mov.asString;
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando Estado de la NC en el centralizador');

   if ModuloBD.qSS.fieldbyname('estado_centralizador').asString = 'A' then begin

      Showmessage('No se puede ELIMINAR notas de crédito recibidas desde el CENTRALIZADOR');
      Exit;

   end;

   VALOR_RESPUESTA := MessageDlg('Va a eliminar este documento. ¿Desea continuar?', mtConfirmation, [mbYes, mbNo], 0);


   if (VALOR_RESPUESTA = 1) or (VALOR_RESPUESTA = 6) then begin

      if Caption = 'Ajustes Bodega' then begin

         if qSS_QmESTADO_AJUSTE_BODEGA.asString <> 'P' then begin

            Showmessage('Solo puede borrar Notas de Ajuste Pendientes');
            exit;

         end;

         s := 'select id_notacredito from nota_credito where id_mov = ' + qSS_Qmid_mov.asString;
         PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando N.Ajuste');

         Id_Nota := ModuloBD.qSS.fieldbyname('id_notacredito').asString;

         PQueryADO(ModuloBD.qSS3, 'select id_operador from operador where login = ''' +  mainform.login + '''', 'o', 'Operador que borro la NC/ND');
         id_operador := ModuloBD.qSS3.fieldbyname('id_operador').asString;

         id_turno := FnSelectTurno;

         if   GetIP(Host, IP, Err)
         then IP := IP
         else IP := '';

         s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, NUMERO_IP) '
            + ' values('
            + id_operador + ','
            + '''' + mainform.login + ''','
            + inttostr(33) + ','
            + Id_Nota + ','
            + '''' + FechaBD(date) + ''','
            + '''' + 'Eliminar NOTA AJUSTE Nro: ' + qSS_Qmid_notacredito.asString + ''','
            + '''' + TimeToStr(time) + ''',' + inttostr(id_turno) + ','
            + '''' + IP + ''')';
         PQueryADO(ModuloBD.qSS3, s , 'e', 'Eliminando NOTA AJUSTE');

         s := 'Delete from detalle_nc where id_notacredito = ' + qSS_Qmid_notacredito.asString;
         PQueryADO(ModuloBD.qSS3, s, 'e', 'Borro N.Credito detalle ');

         s := 'Delete from nota_credito where id_mov = ' + qSS_Qmid_mov.asString;
         PQueryADO(ModuloBD.qSS3, s, 'e', 'Borro N.Credito')

      end
      else begin

         s := 'select * from nota_credito nc, proveedor p where id_mov=' + trim(FrmMNotaAjuste.g.fields[0].asString) + ' and nc.id_proveedor=p.id_proveedor';

         if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Vales de Consumo:'))
         then Exit;

         TipoNota := ModuloBD.qSS.fieldbyname('NC_CLASE').asInteger;

         formatsettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'insert into movart (tipo, fecha, descripcion, borigen, bdestino, id_comision, centralizado) values ('
            + '33,'
            + '''' + DateToStr(date) + ''','
            + '''ELIMINACION NOTA CREDITO/DEBITO'',' + ''''','
            + ''''','
            + ''''+ID_COMISION_CENTRALIZADO+''','
            + '1)';

         PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

         s := 'SELECT SCOPE_IDENTITY() AS ultimo';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

         id_mov_eliminacion := ModuloBD.qSS.fieldbyname('ultimo').asInteger;

         id_mov_busca := strtoint(trim(qSS_Qmid_mov.asString));
         TipoMov := 'ELIMINACION';

         s := 'select * from nota_credito where id_mov = ' + inttostr(id_mov_busca);
         PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando N.Credito');

         if not ModuloBD.qSS.eof then begin

            Tipo_Nota    := ModuloBD.qSS.fieldbyname('nc_clase').asInteger;
            Id_Nota      := ModuloBD.qSS.fieldbyname('id_notacredito').asString;
            Id_Proveedor := ModuloBD.qSS.fieldbyname('id_proveedor').asString;

            s := 'select id_bodega from detmovart where id_mov = ' + inttostr(id_mov_busca);
            PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando N.Credito');

            BOrigen := ModuloBD.qSS2.fieldbyname('id_bodega').asInteger;
            BDestino := 1;

            s := 'SELECT top 1 id_notacredito, id_mov FROM nota_credito WHERE nc_clase IN (5,6) AND id_notacredito < ' + Id_Nota
               + ' ORDER BY id_notacredito DESC';

            PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando N.Credito');

            TopeIDMov := ModuloBD.qSS2.FieldByName('id_mov').AsString;

            // validacion de mysql, no existen notas de credito 04/06/2025
            if TopeIdMov = '' then begin

               s := 'SELECT id_factura FROM nota_credito WHERE id_notacredito = ' + Id_Nota;

               PQueryADO(ModuloBD.qSS2, s, 'o', '');

               IdFacturaNC := ModuloBD.qSS2.FieldByName('id_factura').AsString;

            end;

            s := 'select * from detalle_nc where id_notacredito = ' + Id_Nota;
            PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'Buscando N.Credito');

            while not ModuloBD.qSS_Q1.eof do begin

               id_articulo := ModuloBD.qSS_Q1.fieldbyname('id_articulo').asInteger;
               cant        := ModuloBD.qSS_Q1.fieldbyname('dnc_cantidad').asFloat;
               PUnitC      := ModuloBD.qSS_Q1.fieldbyname('dnc_preciounit').asFloat;

               s := 'select invxcompra from conversion_unid where id_articulo=' + inttostr(id_articulo);
               PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando InvXCompra Articulo');

               InvXCompra := ModuloBD.qSS.fieldbyname('invxcompra').asFloat;
               cant       := cant * InvXCompra;

               if VerificaNotaAjuste(id_articulo, id_mov_busca) then begin

                  s := 'update DetMovArt set borigen=concat(''[E]-'',borigen) '
                     + ' where id_mov = ' + inttostr(id_mov_busca)
                     + ' and id_articulo = ' + inttostr(id_articulo);
                  PQueryADO(ModuloBD.qSS, s, 'e', 'Linea en detmovart [E]');

                  //Aqui incluir la linea nueva en la detmovart, al igual que las facturas - 02/06/2023
                  s := 'select id_bodega from articulo where id_articulo='+IntToStr(id_articulo);

                  PQueryADO(ModuloBD.qSS, s, 'o', '');

                  id_bodega := ModuloBD.qSS.FieldByName('id_bodega').AsString;

                  s := 'select top 1 preciounit, costounit, costounitant, enstock, saldo, stockant, total, id_bodega, id_centroingreso, bdestino '
                     + 'from detmovart where id_articulo='+IntToStr(id_articulo)
                     + ' and id_bodega='+id_bodega
                     + ' order by id_detmovart desc';
                  PQueryADO(ModuloBD.qSS, s, 'o', '');

                  s := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,'
                      +'id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,'
                      +'id_centroingreso,borigen,bdestino) values ('
                      +IntToStr(id_mov_eliminacion)+','
                      +IntToStr(33)+','
                      +IntToStr(id_mov_busca)+','
                      +IntToStr(id_articulo)+','
                      +ModuloBD.qSS.FieldByName('preciounit').AsString+','
                      +'0,'
                      +ModuloBD.qSS.FieldByName('enstock').AsString+','
                      +id_bodega+','
                      +id_bodega+','
                      +'-1,'
                      +ModuloBD.qSS.FieldByName('saldo').AsString+','
                      +'0,'
                      +'0,'
                      +ModuloBD.qSS.FieldByName('total').AsString+','
                      +ModuloBD.qSS.FieldByName('costounit').AsString+','
                      +ModuloBD.qSS.FieldByName('costounit').AsString+','
                      +ModuloBD.qSS.FieldByName('stockant').AsString+','
                      +id_bodega+','
                      +ModuloBD.qSS.FieldByName('id_centroingreso').AsString+','
                      +'"[R]-Elim. NC: '+IntToStr(id_mov_busca)+'",'
                      +'"'+ModuloBD.qSS.FieldByName('bdestino').AsString+'")';

                  PQueryADO(ModuloBD.qSS, s, 'e', '');

               end
               else begin

                  //CostoPP := RecalculaCPP(id_articulo, id_mov_busca);
                  // nueva forma de obtener el costo. 02/05/2024
                  s := 'select id_bodega, impuesto2 from articulo where id_articulo='+IntToStr(id_articulo);

                  PQueryADO(ModuloBD.qSS, s, 'o', '');

                  id_bodega := ModuloBD.qSS.FieldByName('id_bodega').AsString;

                  Impuesto2 := ModuloBD.qSS.FieldByName('impuesto2').AsFloat;

                  if Tipo_Nota = 5 then begin // NOTA CREDITO CANTIDAD

                     if TopeIDMov = '' then begin

                        s := 'SELECT id_mov FROM factura WHERE id_factura = ' + IdFacturaNC;

                         PQueryADO(ModuloBD.qSS, s, 'o', '');

                        s := 'SELECT top 1 costounit, preciounit from detmovart where id_articulo = ' + IntToStr(id_articulo) + ' and id_bodega = ' + id_bodega
                           + ' AND id_mov = ' + ModuloBD.qSS.FieldByName('id_mov').AsString
                           + ' order by id_detmovart asc';

                        PQueryADO(ModuloBD.qSS, s, 'o', '');

                        CostoPP := ModuloBD.qSS.FieldByName('costounit').AsFloat;

                        PunitC := ModuloBD.qSS.FieldByName('preciounit').AsFloat;

                     end
                     else begin

                        s := 'SELECT top 1 costounitant, costounit from detmovart where id_articulo = ' + IntToStr(id_articulo)
                            +' and id_bodega = ' + id_bodega
                            +' AND id_tipo IN (5, 23) AND id_mov > ' + TopeIDMov + ' order by id_detmovart asc';

                        PQueryADO(ModuloBD.qSS, s, 'o', '');

                        CostoPP := ModuloBD.qSS.FieldByName('costounitant').AsFloat;

                        PunitC  := CostoPP / (1 + (Impuesto2 / 100));


                     end;

                     Mov := 1;

                     BO := '[R]-Elim. NCxCANT ';

                     BD := 'PROV: ' + Id_Proveedor;

                     FrmNotaCredito.InsertaEdicionNC(BO,
                                                     BD,
                                                     TipoMov,
                                                     Mov,
                                                     id_mov_eliminacion,
                                                     id_mov_busca,
                                                     id_articulo,
                                                     Tipo_Nota,
                                                     PUnitC,
                                                     CostoPP,
                                                     cant,
                                                     0);

                  end
                  else
                  if Tipo_Nota = 6 then begin // NOTA CREDITO PRECIO

                     s := 'SELECT top 1 costounitant, costounit from detmovart where id_articulo = ' + IntToStr(id_articulo)
                        + ' and id_bodega = ' + id_bodega
                        + ' AND id_tipo IN (6, 46) AND id_mov > ' + TopeIDMov + ' order by id_detmovart asc';

                     PQueryADO(ModuloBD.qSS, s, 'o', '');

                     CostoPP := ModuloBD.qSS.FieldByName('costounitant').AsFloat;

                     PunitC  := CostoPP / (1 + (Impuesto2 / 100));

                     Mov := 1;

                     PUnitC := PUnitC;

                     BO := '[R]-Elim. NCxPREC ';

                     BD := 'PROV: ' + Id_Proveedor;

                     FrmNotaCredito.InsertaEdicionNC(BO,
                                                     BD,
                                                     TipoMov,
                                                     Mov,
                                                     id_mov_eliminacion,
                                                     id_mov_busca,
                                                     id_articulo,
                                                     Tipo_Nota,
                                                     PUnitC,
                                                     CostoPP,
                                                     0,
                                                     0);

                  end
                  else
                  if Tipo_Nota = 7 then begin // NOTA DEBITO PRECIO


                     Mov := -1;

                     PUnitC := PUnitC * -1;

                     BO := '[R]-Elim. NDxPREC ';

                     BD := 'PROV: ' + Id_Proveedor;

                     FrmNotaCredito.InsertaEdicionNC(BO,
                                                     BD,
                                                     TipoMov,
                                                     Mov,
                                                     id_mov_eliminacion,
                                                     id_mov_busca,
                                                     id_articulo,
                                                     Tipo_Nota,
                                                     PUnitC,
                                                     CostoPP,
                                                     0,
                                                     0);

                  end
                  else
                  if Tipo_Nota = 11 then begin // NOTA DEBITO CANTIDAD

                     Mov := -1;

                     cant := cant * -1;

                     BO := '[R]-Elim. NDxCANT ';

                     BD := 'PROV: ' + Id_Proveedor;

                     FrmNotaCredito.InsertaEdicionNC(BO,
                                                     BD,
                                                     TipoMov,
                                                     Mov,
                                                     id_mov_eliminacion,
                                                     id_mov_busca,
                                                     id_articulo,
                                                     Tipo_Nota,
                                                     PUnitC,
                                                     CostoPP,
                                                     cant,
                                                     0);

                  end;

               end;

               ModuloBD.qSS_Q1.next;

            end;

            // Eliminando de Nota_credito
            s := 'Delete from nota_credito where id_notacredito = ' + Id_Nota;

            PQueryADO(ModuloBD.qSS3, s, 'e', 'Buscando N.Credito');

            // Eliminando de detalle_nc
            s := 'Delete from detalle_nc where id_notacredito = ' + Id_Nota;

            PQueryADO(ModuloBD.qSS3, s, 'e', 'Buscando N.Credito');

            // Operador Transaccion
            PQueryADO(ModuloBD.qSS3, 'select id_operador from operador where login = ''' + mainform.login + '''', 'o', '');

            id_operador := ModuloBD.qSS3.fieldbyname('id_operador').asString;

            id_turno := FnSelectTurno;

            if   GetIP(Host, IP, Err)
            then IP := IP
            else IP := '';

            s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, NUMERO_IP) values('
               + id_operador +','
               + '''' + mainform.login + ''','
               + inttostr(33) + ','
               + Id_Nota + ','
               + '''' + FechaBD(date) + ''','
               + '''' + BO + BD + ''','
               + '''' + TimeToStr(time) + ''','
               + inttostr(id_turno) + ','
               + '''' + IP + ''')';

            PQueryADO(ModuloBD.qSS3, s, 'e', 'Eliminando NOTA CREDITO');

         end;

      end;

   end;

   qSS_Qm.Close;

   qSS_Qm.open;

end;

procedure TFrmMNotaAjuste.Edit1Change(Sender: TObject);
begin

  FrmMNotaAjuste.qSS_Qm.Close;

  if Edit1.Text = '' then begin

    if Caption = 'Ajustes Bodega' then begin

      case tver.ItemIndex of
        0:
          begin
            FrmMNotaAjuste.qSS_Qm.SQL.Text :=
              'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha'
              + ' from nota_credito nc, proveedor p, movart m where m.borigen='
              + QuotedStr('N.AJUSTE') +
              ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA='
              + QuotedStr('P');

          end;
        1:
          begin
            FrmMNotaAjuste.qSS_Qm.SQL.Text :=
              'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha'
              + ' from nota_credito nc, proveedor p, movart m where m.borigen='
              + QuotedStr('N.AJUSTE') +
              ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA='
              + QuotedStr('A');

          end;
        2:
          begin
            FrmMNotaAjuste.qSS_Qm.SQL.Text :=
              'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha'
              + ' from nota_credito nc, proveedor p, movart m where m.borigen='
              + QuotedStr('N.AJUSTE') +
              ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov';

          end;
      end;

    end
    else
    begin

      FrmMNotaAjuste.qSS_Qm.SQL.Text :=
        'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha'
        + ' from nota_credito nc, proveedor p, movart m where m.borigen<>' +
        QuotedStr('N.AJUSTE') +
        ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov';

    end;

  end
  else
  begin

    if Caption = 'Ajustes Bodega' then begin

      case tver.ItemIndex of

        0:
          begin
            FrmMNotaAjuste.qSS_Qm.SQL.Text :=
              'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha'
              + ' from nota_credito nc, proveedor p, movart m where m.borigen='
              + QuotedStr('N.AJUSTE') +
              ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA='
              + QuotedStr('P') + ' and nc.id_mov like' + #39 + Edit1.Text +
              '%' + #39;

          end;
        1:
          begin
            FrmMNotaAjuste.qSS_Qm.SQL.Text :=
              'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha'
              + ' from nota_credito nc, proveedor p, movart m where m.borigen='
              + QuotedStr('N.AJUSTE') +
              ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA='
              + QuotedStr('A') + ' and nc.id_mov like' + #39 + Edit1.Text +
              '%' + #39;

          end;
        2:
          begin
            FrmMNotaAjuste.qSS_Qm.SQL.Text :=
              'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha'
              + ' from nota_credito nc, proveedor p, movart m where m.borigen='
              + QuotedStr('N.AJUSTE') +
              ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov' +
              ' and nc.id_mov like' + #39 + Edit1.Text + '%' + #39;

          end;

      end;

    end
    else
    begin

      FrmMNotaAjuste.qSS_Qm.SQL.Text :=
        'select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha'
        + ' from nota_credito nc, proveedor p, movart m where m.borigen<>' +
        QuotedStr('N.AJUSTE') +
        ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and ' +
        'nc.id_mov like ' + #39 + Edit1.Text + '%' + #39;

    end;

  end;

  FrmMNotaAjuste.qSS_Qm.open;

end;

procedure TFrmMNotaAjuste.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (CanClose) and not(CierraVentana) then
  begin
    Application.Title := 'METHODO S.A';
    Showmessage('Favor, cierre la ventana de ' + FrmMNotaAjuste.Caption +
      ' de forma correcta.' + chr(13) +
      '                                 ¡¡Muchas Gracias!!');
    CanClose := false;
  end;
end;

end.
