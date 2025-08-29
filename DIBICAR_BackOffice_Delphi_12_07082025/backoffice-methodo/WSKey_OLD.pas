// ************************************************************************ //
// The types declared in this file were generated from data read from the
// WSDL File described below:
// WSDL     : http://desarrollo.isc.cl/~methodoc/ws/WS/WSKey.php?wsdl
// Encoding : ISO-8859-1
// Version  : 1.0
// (10-03-2010 15:16:55 - 1.33.2.5)
// ************************************************************************ //

unit WSKey;

interface

uses InvokeRegistry, SOAPHTTPClient, Types, XSBuiltIns;

type

  // ************************************************************************ //
  // The following types, referred to in the WSDL document are not being represented
  // in this file. They are either aliases[@] of other types represented or were referred
  // to but never[!] declared in the document. The types from the latter category
  // typically map to predefined/known XML or Borland types; however, they could also 
  // indicate incorrect WSDL documents that failed to declare or import a schema type.
  // ************************************************************************ //
  // !:String          - "http://www.w3.org/2001/XMLSchema"


  // ************************************************************************ //
  // Namespace : http://desarrollo.isc.cl/~methodoc/ws/WS
  // soapAction: http://desarrollo.isc.cl/~methodoc/ws/WS/WSKey.php/ObtieneFecha
  // transport : http://schemas.xmlsoap.org/soap/http
  // style     : rpc
  // binding   : webServiceBinding
  // service   : webService
  // port      : webServicePort
  // URL       : http://desarrollo.isc.cl/~methodoc/ws/WS/WSKey.php
  // ************************************************************************ //
  webServicePortType = interface(IInvokable)
  ['{00947835-E3A3-D5D3-3DFD-0DA936CAB085}']
    function  ObtieneFecha(const fecha: String): String; stdcall;
  end;

function GetwebServicePortType(UseWSDL: Boolean=System.False; Addr: string=''; HTTPRIO: THTTPRIO = nil): webServicePortType;


implementation

function GetwebServicePortType(UseWSDL: Boolean; Addr: string; HTTPRIO: THTTPRIO): webServicePortType;
const
  defWSDL = 'http://desarrollo.isc.cl/~methodoc/ws/WS/WSKey.php?wsdl';
  defURL  = 'http://desarrollo.isc.cl/~methodoc/ws/WS/WSKey.php';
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
  InvRegistry.RegisterInterface(TypeInfo(webServicePortType), 'http://desarrollo.isc.cl/~methodoc/ws/WS', 'ISO-8859-1');
  InvRegistry.RegisterDefaultSOAPAction(TypeInfo(webServicePortType), 'http://desarrollo.isc.cl/~methodoc/ws/WS/WSKey.php/ObtieneFecha');

end. 