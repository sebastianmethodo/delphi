// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : http://wscurry.methodo.cl/WS/EasyCloud.php?wsdl
//  >Import : http://wscurry.methodo.cl/WS/EasyCloud.php?wsdl>0
// Encoding : ISO-8859-1
// Version  : 1.0
// (05-04-2017 12:18:03 - - $Rev: 69934 $)
// ************************************************************************ //

unit EasyCloud;

interface

uses Soap.InvokeRegistry, Soap.SOAPHTTPClient, System.Types, Soap.XSBuiltIns;

type

  // ************************************************************************ //
  // The following types, referred to in the WSDL document are not being represented
  // in this file. They are either aliases[@] of other types represented or were referred
  // to but never[!] declared in the document. The types from the latter category
  // typically map to predefined/known XML or Embarcadero types; however, they could also 
  // indicate incorrect WSDL documents that failed to declare or import a schema type.
  // ************************************************************************ //
  // !:String          - "http://www.w3.org/2001/XMLSchema"[]


  // ************************************************************************ //
  // Namespace : http://wscurry.methodo.cl/WS/
  // soapAction: http://wscurry.methodo.cl/WS/EasyCloud.php/%operationName%
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : rpc
  // use       : encoded
  // binding   : webServiceBinding
  // service   : webService
  // port      : webServicePort
  // URL       : http://wscurry.methodo.cl/WS/EasyCloud.php
  // ************************************************************************ //
  webServicePortType = interface(IInvokable)
  ['{BAA84422-E34A-BFCE-C7B9-243AA0A88FA2}']
    function  RecibeDID(const key: String; const id_local: String; const id_did: String; const id_facturalocal: String; const id_guialocal: String; const fecha: String; 
                        const total: String; const id_facturacentralizador: String; const id_guiacentralizador: String): String; stdcall;
    function  RecibeDetalleDID(const key: String; const id_local: String; const id_did: String; const detalle: String): String; stdcall;
    function  RecibeOC(const key: String; const id_local: String; const id_orden: String; const norden: String; const id_proveedor: String; const fecha_creacion: String; 
                       const estado: String; const fecha_modificacion: String; const total_orden: String; const observacion: String; const id_operador: String; 
                       const guia: String; const factura: String; const externa: String): String; stdcall;
    function  RecibeDetalleOC(const key: String; const id_local: String; const id_orden: String; const detalle: String): String; stdcall;
    function  RecibeEstadoFactura(const key: String; const id_factura: String; const id_local: String; const respuesta: String): String; stdcall;
    function  RecibeEstadoGuia(const key: String; const id_guia: String; const id_local: String; const respuesta: String): String; stdcall;
    function  RecibeIP(const id_local: String; const ip: String): String; stdcall;
    function  RecibeMesaHist(const key: String; const id_local: String; const id_mesa: String; const operador: String; const abierta: String; const cerrada: String; 
                             const numero: String; const invitados: String; const consumo: String; const propina: String; const descuento: String; 
                             const fecha: String; const tipo_docto: String; const id_centroingreso: String; const id_tipoventa: String; const id_turno: String; 
                             const id_cliente: String; const tdocto: String): String; stdcall;
    function  RecibeFpagoMesa(const key: String; const id_mesa: String; const id_tipopago: String; const monto: String; const dia_fiscal: String; const infopago: String; 
                              const id_centroingreso: String; const turno: String; const id_cliente: String; const id_local: String): String; stdcall;
    function  RecibeVentaHist(const key: String; const id_local: String; const id_mesa: String; const id_producto: String; const descripcion: String; const preciounit: String; 
                              const cantidad: String; const hora: String; const dia_fiscal: String; const id_periodoatencion: String; const id_familia: String; 
                              const id_centroingreso: String; const turno: String; const id_operador: String; const pago_prepago: String): String; stdcall;
    function  RecibeDoctosAnul(const key: String; const id_tipodocto: String; const numero: String; const fecha: String; const id_mesa: String; const id_operador: String; 
                               const monto: String; const nmesa: String; const id_local: String; const id_docto_anul: String): String; stdcall;
    function  Test(const cliente: String): String; stdcall;
    function  RecibeDoctoCliente(const key: String; const id_local: String; const id_mesa: String; const id_tipodocto: String; const ndocto: String; const monto: String; 
                                 const fecha: String; const estado: String): String; stdcall;
    function  RecibeOperadorTransaccion(const key: String; const id_local: String; const id_transaccion: String; const id_operador: String; const login: String; const id_tipo_registro: String; 
                                        const n_registro: String; const fecha: String; const observacion: String; const hora: String; const id_mesa: String; 
                                        const id_producto: String; const id_turno: String): String; stdcall;
    function  RecibeBoletas(const key: String; const id_local: String; const id: String; const fecha: String; const ncaja: String; const nmonto: String; 
                            const nboleini: String; const nbolefin: String; const id_turno: String; const nombreDocto: String): String; stdcall;
    function  RecibeEgresos(const key: String; const id_mesa: String; const id_tipopago: String; const monto: String; const dia_fiscal: String; const infopago: String; 
                            const id_centroingreso: String; const turno: String; const id_cliente: String; const id_local: String): String; stdcall;
    function  RecibeInicioCaja(const key: String; const id_mesa: String; const id_tipopago: String; const monto: String; const dia_fiscal: String; const infopago: String; 
                               const id_centroingreso: String; const turno: String; const id_cliente: String; const id_local: String): String; stdcall;
    function  ConsultaArticulo(const key: String; const id_local: String): String; stdcall;
    function  CambiaEstArticulo(const key: String; const id_local: String): String; stdcall;
    function  ConsultaFamilia(const key: String; const id_local: String): String; stdcall;
    function  CambiaEstFamilia(const key: String; const id_local: String): String; stdcall;
    function  ConsultaProducto(const key: String; const id_local: String): String; stdcall;
    function  CambiaEstProducto(const key: String; const id_local: String): String; stdcall;
    function  ConsultaReceta(const key: String; const id_local: String): String; stdcall;
    function  ConsultaIngreReceta(const key: String; const id_local: String): String; stdcall;
    function  CambiaEstReceta(const key: String; const id_local: String): String; stdcall;
    function  ConsultaSubReceta(const key: String; const id_local: String): String; stdcall;
    function  ConsultaIngreSubReceta(const key: String; const id_local: String): String; stdcall;
    function  CambiaEstSubReceta(const key: String; const id_local: String): String; stdcall;
    function  ConsultarProgramacionCambioPrecio(const key: String; const id_local: String): String; stdcall;
    function  CambiarEstadoProgramacionCambioPrecio(const key: String; const id_local: String; const idsCabecera: String): String; stdcall;
  end;

function GetwebServicePortType(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): webServicePortType;


implementation
  uses System.SysUtils;

function GetwebServicePortType(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): webServicePortType;
const
  defWSDL = 'http://wscurry.methodo.cl/WS/EasyCloud.php?wsdl';
  defURL  = 'http://wscurry.methodo.cl/WS/EasyCloud.php';
  defSvc  = 'webService';
  defPrt  = 'webServicePort';
var
  RIO: THTTPRIO;
begin
  Result := nil;
  if (Addr = '') then
  begin
    if UseWSDL then
      Addr := defWSDL
    else
      Addr := defURL;
  end;
  if HTTPRIO = nil then
    RIO := THTTPRIO.Create(nil)
  else
    RIO := HTTPRIO;
  try
    Result := (RIO as webServicePortType);
    if UseWSDL then
    begin
      RIO.WSDLLocation := Addr;
      RIO.Service := defSvc;
      RIO.Port := defPrt;
    end else
      RIO.URL := Addr;
  finally
    if (Result = nil) and (HTTPRIO = nil) then
      RIO.Free;
  end;
end;


initialization
  { webServicePortType }
  InvRegistry.RegisterInterface(TypeInfo(webServicePortType), 'http://wscurry.methodo.cl/WS/', 'ISO-8859-1');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(webServicePortType), 'http://wscurry.methodo.cl/WS/EasyCloud.php/%operationName%');

end.