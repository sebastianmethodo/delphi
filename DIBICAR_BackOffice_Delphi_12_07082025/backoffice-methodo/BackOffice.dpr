program BackOffice;

uses
  StrUtils,
  SysUtils,
  DBCtrls,
  Windows,
  Messages,
  Dialogs,
  Forms,
  JclDebug,
  CHILDWIN in 'CHILDWIN.PAS' {MDIChild},
  about in 'about.pas' {AboutBox},
  DmBD in 'DmBD.pas' {ModuloBD: TDataModule},
  UFrmIngArt in 'UFrmIngArt.pas' {FrmArticulos},
  URecetaNotasPedido in 'URecetaNotasPedido.pas' {FrmRecetasNotasPedido},
  UFrmMtpl in 'UFrmMtpl.pas' {FrmMtpl},
  UFrmMrecetas in 'UFrmMrecetas.pas' {FrmMRecetas},
  UFrmERecetas in 'UFrmERecetas.pas' {FrmERecetas},
  UFrmMArticulos in 'UFrmMArticulos.pas' {FrmMArticulos},
  UFrmEArticulos in 'UFrmEArticulos.pas' {FrmEArticulos},
  UFrmTransferencias in 'UFrmTransferencias.pas' {FrmTransferencias},
  UFrmCierreBodega in 'UFrmCierreBodega.pas',
  UFrmMSubRecetas in 'UFrmMSubRecetas.pas' {FrmMSubRecetas},
  UFrmESubRecetas in 'UFrmESubRecetas.pas' {FrmESubRecetas},
  sndkey32 in 'sndkey32.pas',
  UFormAcCambio in 'UFormAcCambio.pas' {FormAcCambio},
  UFormAcOrden in 'UFormAcOrden.pas' {FormAcOrden},
  UFormActualizaProv in 'UFormActualizaProv.pas' {FormActualizaProv},
  UFormAGProductos in 'UFormAGProductos.pas' {FormAGProductos},
  UFormCambiOrden in 'UFormCambiOrden.pas' {FormCambiOrden},
  UFormCantidad in 'UFormCantidad.pas' {FormCantidad},
  UFormCompra in 'UFormCompra.pas' {FormCompra},
  UFormEdGuia in 'UFormEdGuia.pas' {FormEdGuia},
  UFormEOrd in 'UFormEOrd.pas' {FormEOrd},
  UIProv in 'UIProv.pas' {FormIProv},
  UFormEProv in 'UFormEProv.pas' {FormEProv},
  UFormIngreso in 'UFormIngreso.pas' {FormIngreso},
  UFormMGuia in 'UFormMGuia.pas' {FormMGuia},
  UFormOrdencompra in 'UFormOrdencompra.pas' {FormOrdencompra},
  UFormPrecioAg in 'UFormPrecioAg.pas' {FormPrecioAg},
  UFormPro in 'UFormPro.pas' {FormProd},
  UFrmEdFactura in 'UFrmEdFactura.pas' {FrmEdFactura},
  UFrmFacGuia in 'UFrmFacGuia.pas' {FrmFacGuia},
  UFrmMProv in 'UFrmMProv.pas' {FormMProv},
  UFrmNfactura in 'UFrmNfactura.pas' {FrmNfactura},
  UPrecio in 'UPrecio.pas' {FormPrecio},
  UFormcompraarticulo in 'UFormcompraarticulo.pas' {Formcompraarticulo},
  UFormusuarios in 'UFormusuarios.pas' {Formusuarios},
  UFrmPrintOC in 'UFrmPrintOC.pas' {FrmPrintOC},
  UFormCambioguia in 'UFormCambioguia.pas' {FormCambioguia},
  UFormArticulo in 'UFormArticulo.pas' {FormArticulo},
  UFormArticulo1 in 'UFormArticulo1.pas' {FormArticulo1},
  UFormOrdencompra1 in 'UFormOrdencompra1.pas' {FormOrdencompra1},
  UFormAcOrden1 in 'UFormAcOrden1.pas' {FormAcOrden1},
  UFormAcCambio1 in 'UFormAcCambio1.pas' {FormAcCambio1},
  UFormPrintHarticulo in 'UFormPrintHarticulo.pas' {FormPrintHarticulo},
  UFormprintHProv in 'UFormprintHProv.pas' {FormprintHProv},
  UFormMCotizacion in 'UFormMCotizacion.pas' {FormMCotizacion},
  UFormCotizacion in 'UFormCotizacion.pas' {FormCotizacion},
  UFormDetalleFacSinGuia in 'UFormDetalleFacSinGuia.pas' {FormDetalleFacSinGuia},
  UFormDetalleCotizacion in 'UFormDetalleCotizacion.pas' {FormDetalleCotizacion},
  UFrmMPerfil in 'UFrmMPerfil.pas' {FrmMPerfil},
  UFrmEPerfil in 'UFrmEPerfil.pas' {FrmEPerfil},
  UfrmBperfil in 'UfrmBperfil.pas' {FrmBperfil},
  UFrmMOperador in 'UFrmMOperador.pas' {FrmMOperador},
  UFrmEOperador in 'UFrmEOperador.pas' {FrmEOperador},
  UFrmMGrupoMay in 'UFrmMGrupoMay.pas' {FrmMGrupoMay},
  UFrmGrupoMay in 'UFrmGrupoMay.pas' {FrmgrupMay},
  UFrmBGrupoMay in 'UFrmBGrupoMay.pas' {FrmBgrupmay},
  UFrmMGrupoArt in 'UFrmMGrupoArt.pas' {FrmMGrupoArt},
  UFrmBgrupart in 'UFrmBgrupart.pas' {FrmBgrupart},
  UFrmgrupart in 'UFrmgrupart.pas' {Frmgrupart},
  UFrmBBodega in 'UFrmBBodega.pas' {FrmBBodega},
  UFormIngresarFamilia in 'UFormIngresarFamilia.pas' {FormIngresarFamilia},
  UFormMFamilia in 'UFormMFamilia.pas' {FormMFamilia},
  UFrmRegistro in 'UFrmRegistro.pas' {FrmRegistro},
  UFrmCentroIngreso in 'UFrmCentroIngreso.pas' {FrmCentroIngreso},
  UFrmMCentroIngreso in 'UFrmMCentroIngreso.pas' {FrmMCentroIngreso},
  UFrmBClase_Producto_Cfg in 'UFrmBClase_Producto_Cfg.pas' {FrmBClase_Producto_Cfg},
  UFrmClase_Producto_Cfg in 'UFrmClase_Producto_Cfg.pas' {FrmClase_Producto_Cfg},
  UFrmMClase_Producto_Cfg in 'UFrmMClase_Producto_Cfg.pas' {FrmMClase_Producto_Cfg},
  UFrmBClase_Producto in 'UFrmBClase_Producto.pas' {FrmBClase_Producto},
  UFrmMClase_Producto in 'UFrmMClase_Producto.pas' {FrmMClase_Producto},
  UFrmClase_Producto in 'UFrmClase_Producto.pas' {FrmClase_Producto},
  UFrmEPeriodoAtencion in 'UFrmEPeriodoAtencion.pas' {FrmEPeriodoAtencion},
  UFrmMPeriodoAtencion in 'UFrmMPeriodoAtencion.pas' {FrmMPeriodoAtencion},
  UFrmFormaPago in 'UFrmFormaPago.pas' {frmFormapago},
  UFrmMFormaPago in 'UFrmMFormaPago.pas' {FrmMFormapago},
  Ufrmlogin in 'Ufrmlogin.pas' {FrmLogin},
  UFrmRptStockNegativo in 'UFrmRptStockNegativo.pas' {FrmRptStockNegativo},
  UFrmLibreFormaPago in 'UFrmLibreFormaPago.pas' {FrmLibreFormaPago},
  UFrmPropinaFormaPago in 'UFrmPropinaFormaPago.pas' {FrmPropinaFormaPago},
  UformMuestraSubFamilia in 'UformMuestraSubFamilia.pas' {FormMuestraSubFamilia},
  UFrmMTransferencias in 'UFrmMTransferencias.pas' {FrmMTransferencias},
  UFrmRptTrans in 'UFrmRptTrans.pas' {FrmRptTransfer},
  Main in 'Main.pas' {MainForm},
  UFrmSubRecetas in 'UFrmSubRecetas.pas' {FrmSubRecetas},
  DecGral in 'DecGral.pas' {DmGral: TDataModule},
  UFormFamiliaProducto in 'UFormFamiliaProducto.pas' {FormFamiliaProducto},
  Shared in '..\Shared\Shared.pas',
  UFrmEspera in 'UFrmEspera.pas' {FrmEspera},
  UFrmSelecPrivilegio in 'UFrmSelecPrivilegio.pas' {FrmSelecPrivilegio},
  UFrmMConfigPantalla in 'pantallas botones\UFrmMConfigPantalla.pas' {FrmMConfigPantalla},
  UfrmConfigPantalla in 'pantallas botones\UfrmConfigPantalla.pas' {frmConfigPantalla},
  UfrmFactProv in 'UfrmFactProv.pas' {FrmFactProv},
  UFrmRegistra in '..\Nueva Licencia\Evalua\UFrmRegistra.pas' {FrmRegistra},
  UFrmGMayorArt in 'GMayor_Art\UFrmGMayorArt.pas' {frmGMayorArt},
  UfrmMGrupoMayorArt in 'UfrmMGrupoMayorArt.pas' {frmmgrupoMayorart},
  UFrmUtilitarios in '..\Utilitarios\RepairStockB\UFrmUtilitarios.pas' {FrmUtilitarios},
  UFrmConsumodirecto in 'UFrmConsumodirecto.pas' {FrmConsumoDirecto},
  UFrmMCD in 'UFrmMCD.pas' {FrmMCD},
  UFrmNotaCredito in 'UFrmNotaCredito.pas' {FrmNotaCredito},
  UFrmMNotaAjuste in 'UFrmMNotaAjuste.pas' {FrmMNotaAjuste},
  UFrmRptFactGuia in 'UFrmRptFactGuia.pas' {FrmrptFactGuia},
  UFrmEditCentroIngreso in 'UFrmEditCentroIngreso.pas' {frmEditCentroIngreso},
  UFrmSetCliente in 'UFrmSetCliente.pas' {FrmSetCliente},
  UFrmNewOperador in 'UFrmNewOperador.pas' {frmNewOperador},
  UGuias in 'Guias\UGuias.pas' {frmGuias},
  UfrmNuevaGuia in 'UfrmNuevaGuia.pas' {frmNuevaGuia},
  frmMGuiasSinOrden in 'frmMGuiasSinOrden.pas' {frmMGuiaSinOrden},
  UformNuevaGuia in 'UformNuevaGuia.pas' {FormNuevaGuia},
  UConfProductosLineaStock in 'Configura Producto Stock\UConfProductosLineaStock.pas' {frmConfProductosLineaStock},
  UProductos in 'Configura Producto Stock\UProductos.pas' {frmProductos},
  UProductosAsociados in 'Productos Asociados-Version 2\UProductosAsociados.pas' {frmConfigProductosAsociados},
  UDetalle in 'Productos Asociados-Version 2\UDetalle.pas' {frmDetalle},
  URazones in 'Conf-Razones\URazones.pas' {frmRazones},
  uEmiteNotaCredito in 'EmiteNotasCredito\uEmiteNotaCredito.pas' {frmEmiteNotaCredito},
  uFacturaGuias in 'FacturaGuias\uFacturaGuias.pas' {frmFacturaGuias},
  Unit1 in 'Produccion\Unit1.pas' {frmProduccionArticulos},
  Unit2 in 'Produccion\Unit2.pas' {frmVerReceta},
  UEditarProduccion in 'Produccion\UEditarProduccion.pas' {frmEditarProduccion},
  uClaveEditarDocumento in 'ClaveEditarDocumento\uClaveEditarDocumento.pas' {frmClaveEditarDocumento},
  UnotacreditoGL in 'NotaCreditoGL\UnotacreditoGL.pas' {frmNotacreditoGL},
  UnotacreditoGL_main in 'NotaCreditoGL\UnotacreditoGL_main.pas' {frmNotaCreditoGL_main},
  UnotadebitoGL in 'NotaDebitoGL\UnotadebitoGL.pas' {frmNotadebitoGL},
  UnotadebitoGL_main in 'NotaDebitoGL\UnotadebitoGL_main.pas' {frmNotadebitoGL_main},
  UactualizaCostoStock in 'ActualizaCostoStock\UactualizaCostoStock.pas' {frmActualizaCostoStock},
  UFrmRptNotaCredito in 'UFrmRptNotaCredito.pas' {FrmRptNotaCredito},
  UFrmRptComprobanteEgreso in 'UFrmRptComprobanteEgreso.pas' {FrmRptComEgreso},
  UFormFacturaOC in 'UFormFacturaOC.pas' {FrmFacturaconOC},
  UfrmSelecOCFactura in 'UfrmSelecOCFactura.pas' {FrmSelecOCFactura},
  UFormMermas in 'UFormMermas.pas' {frmMerma_main},
  UfrmHoraCierre in 'UfrmHoraCierre.pas' {FrmHoraCierre},
  UFrmDevolucionMerma in 'UFrmDevolucionMerma.pas' {FrmAjusteMerma},
  UFrmAyuda in 'UFrmAyuda.pas' {FrmAyuda},
  WSKey in 'WSKey.pas',
  UFrmRptArticulosStockCritico in 'UFrmRptArticulosStockCritico.pas' {FrmRptArticulosStockCritico},
  UFrmMArqueoCaja in 'UFrmMArqueoCaja.pas' {FrmMArqueoCaja},
  UFrmMantCocina in 'UFrmMantCocina.pas' {FrmMantCocina},
  UFrmRptRecetaProd in 'Produccion\UFrmRptRecetaProd.pas' {FrmRptRecetaProd},
  UfrmModificadores in 'UfrmModificadores.pas' {FrmModificadores},
  UfrmProductoModificador in 'UfrmProductoModificador.pas' {FrmProductoModificador},
  UFrmAdminComidaChina in 'Menu Comida China\UFrmAdminComidaChina.pas' {FrmAdminComidaChina},
  UFrmMenuComidaChina in 'Menu Comida China\UFrmMenuComidaChina.pas' {FrmMenuComidaChina},
  UFrmListaProd in 'Menu Comida China\UFrmListaProd.pas' {FrmListaProd},
  UFormMConfigSalon in 'Admin Salones\UFormMConfigSalon.pas' {FrmMConfigSalon},
  UFrmConfigSalon in 'Admin Salones\UFrmConfigSalon.pas' {FrmConfigSalon},
  UFrmPeriodicidadArticulos in 'Periodicidad Articulos\UFrmPeriodicidadArticulos.pas' {FrmPeriodicidadArticulos},
  UFrmAlertaFactura in 'Alerta Factura\UFrmAlertaFactura.pas' {FrmAlertaFactura},
  UFrmMinventarioParcial in 'InventarioParcial\UFrmMinventarioParcial.pas' {FrmMInventarioParcial},
  UFrmListadoInvParcial in 'InventarioParcial\UFrmListadoInvParcial.pas' {FrmListadoInvParcial},
  UFrmRptListadoArticulos in 'InventarioParcial\UFrmRptListadoArticulos.pas' {FrmRptListadoArticulos},
  Frm_Config in 'Facturacion electronica Leo\Frm_Config.pas' {FRMconfiguracion},
  UFrmBolElectronica in 'Boleta Electronica\UFrmBolElectronica.pas' {FrmBolElectronica},
  UFrmConsumoInterno in 'Consumo Interno\UFrmConsumoInterno.pas' {FrmConsumoInterno},
  UFrmMantVisualizador in 'UFrmMantVisualizador.pas' {frmcomandas},
  frm_agrega in 'Cocineros\frm_agrega.pas' {frmagrega},
  UFrmEditaRegEgresos in 'Registro de Egresos\UFrmEditaRegEgresos.pas' {FrmEditaRegEgresos},
  UFrmMenuRegEgresos in 'Registro de Egresos\UFrmMenuRegEgresos.pas' {FrmMenuRegEgresos},
  UFrmRegistrarEgresos in 'Registro de Egresos\UFrmRegistrarEgresos.pas' {FrmRegistrarEgresos},
  Vcl.Themes,
  Vcl.Styles,
  FrmEcongelados in 'FrmEcongelados.pas' {UfrmCongelados},
  UFrmVencimientoProductos in 'UFrmVencimientoProductos.pas' {FrmVencimientoProductos},
  FrmEtiquetado in 'FrmEtiquetado.pas' {UFrmEtiquetado},
  UFrmRptGuiasD in 'Guias\UFrmRptGuiasD.pas' {FrmRptGuiasD},
  UFrmMonedaExtranjera in 'UFrmMonedaExtranjera.pas' {FrmMonedaExtranjera},
  UFrmMMonedaExtranjera in 'UFrmMMonedaExtranjera.pas' {FrmMMonedaExtranjera},
  UFrmAcepta in 'UFrmAcepta.pas' {FrmAcepta},
  EasyCloud in 'EasyCloud.pas',
  Ufrmrptproductosvencidos in 'Ufrmrptproductosvencidos.pas' {rptproductosvencidos},
  UFrmNotaPedidoBodega in 'Nota Pedido Bodega\UFrmNotaPedidoBodega.pas' {FrmNotaPedidoBodega},
  UFrmRptNotaPedido in 'Nota Pedido Bodega\UFrmRptNotaPedido.pas' {FrmRptNotaPedido},
  UFrmSolicituPedido in 'Nota Pedido Bodega\UFrmSolicituPedido.pas' {FrmSolicituPedido},
  UfrmCentro_Gasto_New in 'Centro Gasto\UfrmCentro_Gasto_New.pas' {FrmCentro_Gasto_New},
  UFrmClasificacionCompra in 'Clasificacion Compra\UFrmClasificacionCompra.pas' {FrmClasificacionCompra},
  UFrmClasificacionCompraNueva in 'Clasificacion Compra\UFrmClasificacionCompraNueva.pas' {FrmClasificacionCompraNueva},
  AlertaNotaAjuste in 'AlertaNotaAjuste.pas' {UFrmAlertaNotaAjuste},
  AlertaProductoSinReceta in 'AlertaProductoSinReceta.pas' {UfrmAlertaProductoSinReceta},
  RptProductoSinReceta in 'RptProductoSinReceta.pas' {UfrmRptProductoSinReceta},
  UfrmRptEventosPend in 'UfrmRptEventosPend.pas' {FrmRptEventosPend},
  UFrmconfImpresoras in 'UFrmconfImpresoras.pas' {FrmconfImpresoras},
  UFrmEConfImpresoras in 'UFrmEConfImpresoras.pas' {FrmEConfImpresoras},
  FrmPausaInventario in 'PausaInventario\FrmPausaInventario.pas' {UfrmPausaInventario},
  FrmAlertaInvPausado in 'PausaInventario\FrmAlertaInvPausado.pas' {UFrmAlertaInvPausado},
  UfrmMantenedorPantallaVentaDirecta in 'Admin Venta Directa\UfrmMantenedorPantallaVentaDirecta.pas' {FrmConfPantallaVentaDirecta},
  UFrmEditaPantallaVentaDirecta in 'Admin Venta Directa\UFrmEditaPantallaVentaDirecta.pas' {FrmEditaPantallaVentaDirecta},
  FrmMantenerDescuentoCash in 'Descuento Cash\FrmMantenerDescuentoCash.pas' {UFrmMantenerDescuentoCash},
  UFrmDescuentoMonto in 'Descuento Cash\UFrmDescuentoMonto.pas' {FrmDescuentoMonto},
  FrmMensajesTablet in 'Mensajes Tablet\FrmMensajesTablet.pas' {UFrmMensajesTablet},
  UFrmVentaFutura in 'Venta Futura\UFrmVentaFutura.pas' {FrmVentaFutura},
  UFrmRptVentaFutura in 'Venta Futura\UFrmRptVentaFutura.pas' {FrmRptVentaFutura},
  UFrmReferenciaSii in 'Referencia SII\UFrmReferenciaSii.pas' {FrmReferenciaSii},
  UFrmReferenciaDTE in 'Referencia DTE\UFrmReferenciaDTE.pas' {FrmReferenciaDTE},
  UFrmCashDro in 'CashDro\UFrmCashDro.pas' {FrmCashDro},
  UFrmMantenedorStock in 'StockMinimoMaximo\UFrmMantenedorStock.pas' {FrmMantenedorStock},
  UFrmEdicionStockMinMax in 'StockMinimoMaximo\UFrmEdicionStockMinMax.pas' {FrmEdicionStockMinMax},
  UFrmAlertaProduccion in 'Alerta_Produccion\UFrmAlertaProduccion.pas' {FrmAlertaProduccion},
  UFrmBuscaProductos in 'Busca Productos\UFrmBuscaProductos.pas' {FrmBuscaProductos},
  UFrmGeneraCodigo in 'Codigo de Barra\UFrmGeneraCodigo.pas' {FrmGeneraCodigo},
  UFrmImpresionMasivaCodigo in 'Codigo de Barra\UFrmImpresionMasivaCodigo.pas' {FrmImpresionMasivaCodigo},
  UFrmMTipoCarta in 'TipoCarta\UFrmMTipoCarta.pas' {FrmMTipoCarta},
  UFrmTipoCarta in 'TipoCarta\UFrmTipoCarta.pas' {FrmTipoCarta},
  UadminClientes_v2 in 'Clientes\UadminClientes_v2.pas' {frmAdminClientes_v2},
  UDescargasOC in 'UDescargasOC.pas' {FrmDescargasOC},
  UfrmCentroGasto in 'Centro Gasto\UfrmCentroGasto.pas' {FmrCentroGasto},
  UfrmCentroEntrega in 'Centro entrega\UfrmCentroEntrega.pas' {FmrCentroEntrega},
  UfrmCentro_Entrega_New in 'Centro entrega\UfrmCentro_Entrega_New.pas' {FrmCentro_Entrega_New},
  UFrmNotaAjuste in 'UFrmNotaAjuste.pas' {FrmNotaAjuste},
  UFrmeCargaMasivaAsistenFuncio in 'UFrmeCargaMasivaAsistenFuncio.pas' {frmeCargaMasivaAsistenFuncio},
  FrmCargaCliente1 in 'Clientes\FrmCargaCliente1.pas' {FrmCargaClientes1},
  FrmCargaCliente in 'Clientes\FrmCargaCliente.pas' {FrmCargaClientes},
  UFrmProdVerIngreFaltas in 'UFrmProdVerIngreFaltas.pas' {FrmProdVerIngreFalta},
  UFrmeRanchosDiarios in 'UFrmeRanchosDiarios.pas' {frmeRanchosDiarios},
  UFrmMRanchosDiarios in 'UFrmMRanchosDiarios.pas' {FrmMRanchosDiarios},
  UFrmRptRanchosDiarios in 'UFrmRptRanchosDiarios.pas' {FrmRptRanchosDiarios},
  URecetasNotaPed in 'URecetasNotaPed.pas' {frmMRecetasNotaPed},
  UProduccionArticulos in 'Produccion\UProduccionArticulos.pas' {frmMProduccionArticulos},
  UReceta in 'UReceta.pas' {FrmRecetas},
  UFrmAlarmaEventosAbiertos in 'UFrmAlarmaEventosAbiertos.pas' {FrmAlarmaEventosAbiertos},
  UFrmMUnidades in 'UFrmMUnidades.pas' {FrmMUnidades},
  UFrmMBoletaCompra in 'UFrmMBoletaCompra.pas' {FrmMBoletaCompra},
  UFrmNBoletaCompra in 'UFrmNBoletaCompra.pas' {FrmNBoletaCompra},
  UFrmNFacturaSG in 'UFrmNFacturaSG.pas' {FrmNFacturaSG},
  UFrmPDVCIngre in 'UFrmPDVCIngre.pas' {FrmPDVCIngre},
  UFrmMPDVCIngre in 'UFrmMPDVCIngre.pas' {FrmMPDVCIngre},
  UfrmComparaOCvsFact in 'UfrmComparaOCvsFact.pas' {FrmComparaOCvsFact},
  UfrmRepComparaOC2 in 'UfrmRepComparaOC2.pas' {frmRepComparaOC2},
  UfrmRepComparaOC in 'UfrmRepComparaOC.pas' {frmRepComparaOC},
  UComprasVentas in 'UComprasVentas.pas' {frmReporteComprasVentas},
  UFrmRptNotaAjuste in 'UFrmRptNotaAjuste.pas' {FrmRptNotaAjuste},
  UFrmMAnulaVtaDiasAnt in 'UFrmMAnulaVtaDiasAnt.pas' {FrmMAnulaVtaDiasAnt},
  UFrmRptAnulaVentasAnt in 'UFrmRptAnulaVentasAnt.pas' {FrmRptAnulaVentasAnt},
  UFrmMCambiaEstadoRanchosPag in 'UFrmMCambiaEstadoRanchosPag.pas' {FrmMCambiaEstadoRanchosPag},
  UFrmeAsistenciaFuncio in 'UFrmeAsistenciaFuncio.pas' {frmeAsistenciaFuncio},
  UFrmeAsistenciaNuevoFuncio in 'UFrmeAsistenciaNuevoFuncio.pas' {frmeAsistenciaNuevoFuncio},
  UFormAutorizaNotaAjuste in 'UFormAutorizaNotaAjuste.pas' {FormAutorizaNotaAjuste},
  UFrmMRazonesajustebodega in 'UFrmMRazonesajustebodega.pas' {FrmMRazonesAjustebodega},
  UfrmeRazonesajusteBodega in 'UfrmeRazonesajusteBodega.pas' {frmeRazonesajusteBodega},
  UFrmCambiaXFacturar in 'EstadoXFacturar\UFrmCambiaXFacturar.pas' {FrmCambiaXFacturar},
  UFrmRptXFacturar in 'EstadoXFacturar\UFrmRptXFacturar.pas' {FrmRptXFacturar},
  UFrmFacturaExenta in 'Facturas Exentas\UFrmFacturaExenta.pas' {UFrmFacturasExenta},
  UFrmDetFacturaExenta in 'Facturas Exentas\UFrmDetFacturaExenta.pas' {FrmDetFacturaExenta},
  UFrmRptFacturaExenta in 'Facturas Exentas\UFrmRptFacturaExenta.pas' {FrmRptFacturaExenta},
  UFrmNotaPedidoAbierta in 'Nota Pedido Bodega\UFrmNotaPedidoAbierta.pas' {FrmNotaPedidoAbierta},
  UFrmBodegaPerimetral in 'Bodega Perimetral\UFrmBodegaPerimetral.pas' {FrmBodegaPerimetral},
  FuncionesGenericasMethodo in 'FuncionesGenericasMethodo.pas',
  UFrmNuevoUnidades in 'UFrmNuevoUnidades.pas' {FrmNuevoUnidades},
  BackOffice.dxSettings in 'BackOffice.dxSettings.pas',
  UFrmNuevasGuias in 'UFrmNuevasGuias.pas' {FrmNuevasGuias},
  UFrmAuditaMargenFamilia in 'UFrmAuditaMargenFamilia.pas' {FrmAuditaMargenFamilia},
  UFormRestauraPreciosFam in 'UFormRestauraPreciosFam.pas' {FrmRestauraPreciosFam},
  UFormMConfMargenes in 'UFormMConfMargenes.pas' {FormMConfMargenes},
  UFrmNuevoTipoCarta in 'UFrmNuevoTipoCarta.pas' {FrmNuevoTipoCarta},
  UFrmNuevoArtOC in 'UFrmNuevoArtOC.pas' {FrmNuevoArtOC},
  UFormFiltroDatosPerim in 'Bodega Perimetral\UFormFiltroDatosPerim.pas' {FrmFiltrarDatosPerim};

{$R *.RES}

procedure InicializarDebug;
begin

   Include(JclStackTrackingOptions, stRawMode);

   Include(JclStackTrackingOptions, stStaticModuleList);

   JclStartExceptionTracking;

end;


function GetAppNameWithoutExtension: string;
begin

   Result := ChangeFileExt(ExtractFileName(ParamStr(0)), '');

end;

var
  NombreLog: string;
  json: TextFile;
  hMutex: THandle;
  nombre_programa: string;

begin


   nombre_programa := GetAppNameWithoutExtension;

   hMutex := CreateMutex(nil, False, PChar(nombre_programa));

   if (hMutex = 0) then begin

      ShowMessage('Error al crear mutex.');

      Halt(1);

   end;

   if GetLastError = ERROR_ALREADY_EXISTS then begin

      ShowMessage('Este programa ya se está ejecutando.');

      ReleaseMutex(hMutex);

      CloseHandle(hMutex);

      Application.Terminate;

      Sleep(100);

      Halt(0);

   end;

  Application.HelpFile := '';

  Application.CreateForm(TModuloBD, ModuloBD);
  FrmRegistra := TFrmRegistra.Create(Application);

  InicializarDebug;

  Application.Initialize;

  FrmRegistra.Pbar.Max := 27;

  FrmRegistra.Show;

  FrmRegistra.Update;

  Application.CreateForm(TMainForm, MainForm);

  Application.CreateForm(TFmrCentroGasto, FmrCentroGasto);

  Application.CreateForm(TFrmRptNotaAjuste, FrmRptNotaAjuste);

  Application.CreateForm(TFrmCargaClientes, FrmCargaClientes);

  Application.CreateForm(TFrmRptRanchosDiarios, FrmRptRanchosDiarios);

  Application.CreateForm(TfrmMProduccionArticulos, frmMProduccionArticulos);

  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmRecetas, FrmRecetas);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TfrmMRecetasNotaPed, frmMRecetasNotaPed);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFmrCentroEntrega, FmrCentroEntrega);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmCentro_Entrega_New, FrmCentro_Entrega_New);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmNotaCredito, FrmNotaCredito);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmNotaAjuste, FrmNotaAjuste);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFmrCentroEntrega, FmrCentroEntrega);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmDescargasOC, FrmDescargasOC);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TfrmGMayorArt, frmGMayorArt);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmMArticulos, FrmMArticulos);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmRecetas, FrmRecetas);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmESubRecetas, FrmESubRecetas);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormActualizaProv, FormActualizaProv);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormAGProductos, FormAGProductos);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormCompra, FormCompra);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormIProv, FormIProv);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormEProv, FormEProv);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormProd, FormProd);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormMProv, FormMProv);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormPrecio, FormPrecio);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormcompraarticulo, Formcompraarticulo);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormArticulo1, FormArticulo1);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormCotizacion, FormCotizacion);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmMUnidades, FrmMUnidades);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmEArticulos, FrmEArticulos);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmERecetas, FrmERecetas);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmLogin, FrmLogin);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmNBoletaCompra, FrmNBoletaCompra);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmNFacturaSG, FrmNFacturaSG);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmArticulos, FrmArticulos);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmSubRecetas, FrmSubRecetas);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmNotaAjuste, FrmNotaAjuste);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmConsumodirecto, FrmConsumodirecto);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TDmGral, DmGral);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmNuevaGuia, FrmNuevaGuia);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmGuias, FrmGuias);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmMGuiasinOrden, FrmMGuiasinOrden);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFormNuevaGuia, FormNuevaGuia);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmBolElectronica, FrmBolElectronica);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmAcepta, FrmAcepta);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmNotaPedidoBodega, FrmNotaPedidoBodega);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFmrCentroEntrega, FmrCentroEntrega);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmMTipoCarta, FrmMTipoCarta);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TfrmAdminClientes_v2, frmAdminClientes_v2);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmCargaClientes, FrmCargaClientes);
  FrmRegistra.Pbar.stepit;
  Application.CreateForm(TFrmDetFacturaExenta, FrmDetFacturaExenta);
  FrmRegistra.Pbar.stepit;


  FrmRegistra.close;
  FrmRegistra.Free;

  Application.Run;

end.
