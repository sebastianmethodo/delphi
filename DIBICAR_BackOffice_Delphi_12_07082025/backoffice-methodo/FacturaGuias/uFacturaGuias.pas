unit uFacturaGuias;

interface

uses
  Windows, Messages, SysUtils, System.Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids,  Db,  shared, ComCtrls, AdvObj,
  BaseGrid, AdvGrid,Printers,UFrmBolElectronica,
  IdHTTP, IdSSLOpenSSL, StrUtils, Data.Win.ADODB, AdvUtil, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmFacturaGuias = class(TForm)
    GB_cliente: TGroupBox;
    txt_nombre: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    txt_apellidos: TEdit;
    txt_rut: TEdit;
    Label3: TLabel;
    ID: TLabel;
    Label4: TLabel;
    txt_direccion: TEdit;
    txt_comuna: TEdit;
    Label5: TLabel;
    txt_giro: TEdit;
    Label6: TLabel;
    txt_fono: TEdit;
    Label7: TLabel;
    txt_ciudad: TEdit;
    Label8: TLabel;
    btn_busca: TcxButton;
    pnl_sombra: TPanel;
    pnl_clientes: TPanel;
    GB_guias: TGroupBox;
    btn_muestra_guias: TcxButton;
    btn_muestra_facturas: TcxButton;
    Label9: TLabel;
    btn_accion: TcxButton;
    lbl_docs: TLabel;
    Button4: TcxButton;
    chk_modo: TCheckBox;
    btn_salir: TcxButton;
    btn_cambio: TcxButton;
    pnl_factura: TPanel;
    Label10: TLabel;
    txt_nfactura: TEdit;
    Label11: TLabel;
    lbl_neto: TLabel;
    Button2: TcxButton;
    Label12: TLabel;
    lbl_iva: TLabel;
    Label16: TLabel;
    lbl_total: TLabel;
    btn_facturar: TcxButton;
    cbx_fecha: TDateTimePicker;
    Label13: TLabel;
    txt_busca: TEdit;
    Label17: TLabel;
    sg_clientes: TAdvStringGrid;
    sg_docs: TAdvStringGrid;
    sg_facturar: TAdvStringGrid;
    procedure FormShow(Sender: TObject);
    procedure btn_buscaClick(Sender: TObject);
    procedure btn_muestra_guiasClick(Sender: TObject);
    procedure sg_docsClick(Sender: TObject);
    procedure btn_accionClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure btn_muestra_facturasClick(Sender: TObject);
    procedure chk_modoClick(Sender: TObject);
    procedure btn_cambioClick(Sender: TObject);
    procedure btn_salirClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btn_facturarClick(Sender: TObject);
    procedure txt_buscaChange(Sender: TObject);
    procedure generoarchivo;
    Procedure ImprimeDoctoElectronico(id_mesa,TipoDoctoElectronico,id_cliente:string;Vuelta,Folio:integer);

  private
    { Private declarations }
    procedure LimpiaDatos;
    Procedure OcultarPanel(panel:TPanel);
    Procedure MostrarPanel(panel:TPanel);
    procedure LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);

  public
    { Public declarations }
  end;

var
  frmFacturaGuias: TfrmFacturaGuias;
  cantidad:real;
  borigen,bdestino,Grow,GrowDest,rowdescount:integer;
  fila:TstringList;
  validoTotal:Boolean;
//  A:Arreglo;
  s,namelocal1,namelocal2:string;
  PrintType,Printidx,PrintHeight,Folio,Vueltas:integer;
  DoctoElectronico,id_mesa,id_cliente:string;
  IMPRIMEDATOS:boolean;
  id_docto_gu:string;

  type
  Producto=record
     Id:Integer;
     Nombre:string;
     Cantidad:real;
  end;
  Arreglo=Array[1..1000] of Producto;

Const
  //TIPO DE IMPRESORA
  TMT88II=1;
  TMU200D=2;
  IBM4610=3;
  PTRSTD=4;
  SAMSUMG=5;
  SAMSUNG=6;
  SRP270=7;
  SRP270C=8;
  SRP270C2=9;
  SAMSUNG_ESP=10;
  EPSON_SRP=12;


implementation

uses Main, DmBD, UFrmAcepta;

{$R *.DFM}

function CenterString(aStr: String; Len: Integer): String;
var
  posStr : integer;
begin
  if Length(aStr)>Len then
    Result := Copy(aStr, 1, Len)
  else
  begin
    posStr := (len - Length(aStr)) div 2;
    Result := Format('%*s', [len, aStr + Format('%-*s', [posStr, ''])]);
  end;
end;

function DevuelveEntero(Numero:string):string;
var
  i:integer;
  Entero:string;
begin
  Entero:='';
  for i:=1 to Length(Numero) do
    if Numero[i] = '.' then
        Break
    else
       Entero:=Entero + Numero[i];

  DevuelveEntero:=Entero;
end;

function DevuelveDosDecimales(Numero:string):string;
var
  i:integer;
  Entero,Decimal:string;
begin
  Entero:='';
  for i:=1 to Length(Numero) do
    if Numero[i] = '.' then
        Break
    else
       Entero:=Entero + Numero[i];

  Decimal:=Copy(Numero,i+1,Length(Numero)-i);
  Decimal:=Decimal + '000';
  Decimal:=Copy(Decimal,1,2);

  DevuelveDosDecimales:=Decimal;
end;

procedure TfrmFacturaGuias.generoarchivo;
var
   id_mov,idoc,id_articulo,id_transferencia,ndocumentos,i,j,id_tipoDocto:integer;
   stockant,enstock:real;
   S,squery, id_operador, id_local_destino, externa_estado, id_td:String;
   Extern:Boolean;
   SaldoArt,CostoARt,CostoArtAnt,STockArtAnt,Punitcompra,cant_articulo,StockOrigen:real;
   Mayor1, Mayor2,id_merma:integer;
   sqlOK:boolean;   //-- alejandra commit
   id_turno:integer;
   ComentExt,msn:string;
   PtrCuenta:Integer;

  IdLocal,IdCliente,TipoDocto,PeriodoAtencion:string;
  RutLocal,NombreLocal,TDocto,NombreSucursal:string;

  DireccionLocal,ComunaLocal,CiudadLocal,Iva,InfoReceptor,IdLocalSII,GiroLocal:string;

  LineaCeroFactura,HeadFactura,DiaFiscalGuia,NumeroFacturaElectronica,FechaVcmtoGuia:string;
  LoginOpGuia,InfoEmisorGuia,LineaGuiaElectronica,DiaFiscal,TipoPago,IvaSTR:string;
  IvaGuia,TotalNetoFacturaElectronica,TotalIVAFacturaElectronica,TotalFacturaElectronica:real;
  RutPrinter,DVPrinter,RutCLPrinter,DvCLPrinter,NombreCLPrinter,ActividadEconomica,LineaDespuesTotal:string;
  RutReceptor,NombreReceptor,GiroReceptor,TelefonoReceptor,DireccionReceptor,ComunaReceptor,CiudadReceptor:string;
  PrecioUnitNeto:real;

  arch:textfile;
  Neto,Consumo,Division,TotalNeto,FactorIva:real;

  Contador,Vueltas:integer;
  LineaDetalle,NombreArchivo,InfoEmisorFactura, LlevaExenta,totalsa:string;
  ParteEntera,ParteDecimal,CantVueltas,FrmBolElectronicaVueltas,nombre_prod,Totaliva,TotalBoleta:integer;
  DoctoElectronico:string;
  {Variables Boleta Electronica}
//  obj:IDteControlDll1;
  pStrTed, pTmstp, pCodigo, pMensaje:widestring;
  pFolio:integer;

  {Facturacion ACEPTA}
  FolioAcepta:Integer;
  EMailReceptor:string;
  LineaCero,LineaEmisor,LineaReceptor,LoginOpFactura:string;
  LineaTransporte,LineaTotales,LineaDescuento:string;
  SeparadorItem:string;
  LineaReferencia,LineaObservacion:string;
  FinDocto,LineaAEnviar:string;
  SiteInfo:TStringList;
  httpfacturaPost:TIdHTTP;
  PrecioUnitSTR:string;
  IntentosEnvio:Integer;
  EstaOK:Boolean;
  Ceros,TotalBoletaAcepta:string;
  LineaAdjuntosBoleta:string;
  MontoEscrito:string;
  IvaFactura,TotalNetoFactElectronica,TotalFactElectronica:real;
  SubTotalFactElectronica,NetoDesctoFactElect:real;
  DesctoFactElectronica,TotalIVAFactElectronica:real;
  ArchLog:TextFile;
  NombreLog:String;
  html:string;
  {-}
begin
    if FACTURADOR_ELECTRONICO = 1 then begin //POR DBNET
         				  NumeroFacturaElectronica:=inttostr(Folio);
                  TipoPago:='OT';
                  s:='select rut,nombre,direccion,comuna,ciudad,iva,id_local_sii,actividad_economica,diafiscal,'
                       +'rut_docto_electronico,dv_docto_electronico,nombre_docto_electronico,giro_docto_electronico from conf_sistema';
                  PQueryADO(ModuloBD.qSS3,s,'o','');
                  RutLocal:=ModuloBD.qSS3.FieldByName('rut').AsString;
                  RutLocal:=StringReplace(RutLocal,'.','',[rfReplaceAll]);
                  NombreLocal:=ModuloBD.qSS3.FieldByName('nombre_docto_electronico').AsString;
                  GiroLocal:=ModuloBD.qSS3.FieldByName('giro_docto_electronico').AsString;
                  DireccionLocal:=ModuloBD.qSS3.FieldByName('direccion').AsString;
                  ComunaLocal:=ModuloBD.qSS3.FieldByName('comuna').AsString;
                  CiudadLocal:=ModuloBD.qSS3.FieldByName('ciudad').AsString;
                  RutPrinter:=ModuloBD.qSS3.FieldByName('rut_docto_electronico').AsString;
                  DVPrinter:=ModuloBD.qSS3.FieldByName('dv_docto_electronico').AsString;
                  IvaSTR:=Format('%12.2f',[ModuloBD.qSS3.FieldByName('iva').AsFloat]);
                  IvaGuia:=(ModuloBD.qSS3.FieldByName('iva').AsFloat / 100) + 1;
                  DiaFiscal:=ModuloBD.qSS3.FieldByName('diafiscal').AsString;
                  ActividadEconomica:='A1;'+ModuloBD.qSS3.FieldByName('actividad_economica').AsString+';'+CHR(13)+CHR(10);

                  LineaCeroFactura:='A0;;;;;;;;;;;'+CHR(13)+CHR(10);
                  HeadFactura:='A;52;1.0;';
                  DiaFiscalGuia:=DiaFiscal+';';
                  FrmBolElectronica.Txt_Fecha.Text:=DiaFiscal;
                  FechaVcmtoGuia:=';;5;;;1;;;;'+TipoPago+';;;'+DiaFiscal+';';
                  LoginOpGuia:=MainForm.Login;

                  InfoEmisorGuia:=RutLocal+';'
                                  +NombreLocal+';'
                                  +GiroLocal+';;;'
                                  +DireccionLocal+';'
                                  +ComunaLocal+';'
                                  +CiudadLocal+';'
                                  +LoginOpGuia+';;';

                  {OJO CON EL ID_CLIENTE... VIENE EN CERO}

                  s:='select rut, dv, nombre, actividad, telefono_casa, direccion, comuna, ciudad from clientes where id_cliente='''+id_cliente+'''';
                  PQueryADO(ModuloBD.qSS3,s,'o','');
                  RutCLPrinter:=ModuloBD.qSS3.FieldByName('rut').AsString;
                  DvCLPrinter:=ModuloBD.qSS3.FieldByName('dv').AsString;
                  NombreCLPrinter:=ModuloBD.qSS3.FieldByName('nombre').AsString;
                  RutReceptor:=ModuloBD.qSS3.FieldByName('rut').AsString+'-'+ModuloBD.qSS3.FieldByName('dv').AsString;
                  NombreReceptor:=ModuloBD.qSS3.FieldByName('nombre').AsString;
                  GiroReceptor:=ModuloBD.qSS3.FieldByName('actividad').AsString;
                  TelefonoReceptor:=ModuloBD.qSS3.FieldByName('telefono_casa').AsString;
                  DireccionReceptor:=ModuloBD.qSS3.FieldByName('direccion').AsString;
                  ComunaReceptor:=ModuloBD.qSS3.FieldByName('comuna').AsString;
                  CiudadReceptor:=ModuloBD.qSS3.FieldByName('ciudad').AsString;
                  InfoReceptor:=RutReceptor+';;'
                                 +NombreReceptor+';'
                                 +GiroReceptor+';'
                                 +TelefonoReceptor+';'
                                 +DireccionReceptor+';'
                                 +ComunaReceptor+';'
                                 +CiudadReceptor+';;;;;;;'
                                 +DireccionReceptor;

                  s:='select id_producto,preciounit,cantidad,descripcion from venta_docto_electronico where id_mesa='''+id_mesa+'''';
                        //  +' and vuelta='+IntToStr(Vueltas);
                  PQueryADO(ModuloBD.qSS3,s,'o','');
                  Contador:=1;
                  LineaDetalle:='';
                  TotalNetoFacturaElectronica:=0;
                  nombre_prod:=0;
                  FactorIva:=(gIVA / 100) + 1;
                  TotalNeto:=0;
                  Totaliva:=0;
                  TotalBoleta:=0;

                  while NOT(ModuloBD.qSS3.Eof) do begin
                         PrecioUnitNeto:=RoundN(ModuloBD.qSS3.FieldByName('preciounit').AsFloat);
                         LineaDetalle:=LineaDetalle+'B;'+IntToStr(Contador)+';;'
                                       +ModuloBD.qSS3.FieldByName('descripcion').AsString+';;;;;'
                                       +ModuloBD.qSS3.FieldByName('cantidad').AsString+';;;;'
                                       +FloatToStr(PrecioUnitNeto)+';;;;;;;;;'
                                       +FloatToStr(PrecioUnitNeto * ModuloBD.qSS3.FieldByName('cantidad').AsFloat)+';;;;;;;;'+CHR(13)+CHR(10);
                         if nombre_prod=0 then
                         begin
                            FrmBolElectronica.Txt_NombreEmpresa.Text:=ModuloBD.qSS3.FieldByName('descripcion').AsString;
                            nombre_prod:=nombre_prod+1;
                         end;

                         Contador:=Contador+1;
                         ModuloBD.qSS3.Next;
                  end;

                  s:='select monto from docto_cliente where id_mesa='''+id_mesa+'''';
                   PQueryADO(ModuloBD.qSS3,s,'o','');
                   totalboleta:=Modulobd.qSS3.FieldByName('monto').AsInteger;

                  TotalIVAFacturaElectronica:=totalboleta-(Totalboleta/factoriva);
                  TotalNetoFacturaElectronica:=TotalBoleta-TotalIVAFacturaElectronica;
                  FrmBolElectronica.Txt_Total.Text:=InttoStr(TotalBoleta);
                  TotalfacturaElectronica:=TotalBoleta;

                  LineaDespuesTotal:=';;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;';

                  LineaGuiaElectronica:=LineaCeroFactura
                                         +HeadFactura
                                         +NumeroFacturaElectronica
                                         +DiaFiscalGuia
                                         +FechaVcmtoGuia
                                         +InfoEmisorGuia
                                         +InfoReceptor+';;;'
                                         +FloatToStr(TotalNetoFacturaElectronica)+';0;;'
                                         +IvaSTR+';'
                                         +FloatToStr(TotalIVAFacturaElectronica)+';;;;;;'
                                         +FloatToStr(TotalFacturaElectronica)
                                         +LineaDespuesTotal+chr(13)+CHR(10)
                                         +ActividadEconomica;

                  LineaGuiaElectronica:=LineaGuiaElectronica+LineaDetalle;
                  NombreArchivo:=NombreDoctoElectronico(RutPrinter,'33',inttostr(Folio))+'.txt';
                  NombreArchivo:=CARPETA_DOCTO_ELECTRONICO+NombreArchivo;
                  AssignFile(arch,NombreArchivo);
                    {$i-}
                  append(arch);
                    {$i+}
                  if IOResult<>0 then
                      Rewrite(arch);

                  Writeln(arch,LineaGuiaElectronica);
                  CloseFile(arch);
                  DoctoElectronico:='Factura';
    end;

    if FACTURADOR_ELECTRONICO = 2 then begin //POR ACEPTA
                    TipoPago:='1';
                    FolioAcepta:=StrToInt(Txt_NFactura.Text);
                    LineaCero:='33|'+IntToStr(FolioAcepta)+'|'+DiaFiscalBD+'|0|2|0|'+TipoPago+'|'+DiaFiscalBD+'}';
                    LoginOpFactura:=MainForm.Login;


                    s:='select rut,nombre,direccion,comuna,ciudad,iva,id_local_sii,actividad_economica,'
                          +'rut_docto_electronico,dv_docto_electronico,nombre_docto_electronico,giro_docto_electronico from conf_sistema';
                    PQueryADO(ModuloBD.qSS3,s,'o','');
                    RutLocal:=ModuloBD.qSS3.FieldByName('rut').AsString;
                    RutLocal:=StringReplace(RutLocal,'.','',[rfReplaceAll]);
                    NombreLocal:=ModuloBD.qSS3.FieldByName('nombre_docto_electronico').AsString;
                    NombreSucursal:=ModuloBD.qSS3.FieldByName('nombre').AsString;
                    GiroLocal:=ModuloBD.qSS3.FieldByName('giro_docto_electronico').AsString;
                    DireccionLocal:=ModuloBD.qSS3.FieldByName('direccion').AsString;
                    ComunaLocal:=ModuloBD.qSS3.FieldByName('comuna').AsString;
                    CiudadLocal:=ModuloBD.qSS3.FieldByName('ciudad').AsString;
                    RutPrinter:=ModuloBD.qSS3.FieldByName('rut_docto_electronico').AsString;
                    DVPrinter:=ModuloBD.qSS3.FieldByName('dv_docto_electronico').AsString;
                    IvaSTR:=Format('%12.2f',[ModuloBD.qSS3.FieldByName('iva').AsFloat]);
                    IvaFactura:=(ModuloBD.qSS3.FieldByName('iva').AsFloat / 100) + 1;
                    ActividadEconomica:=ModuloBD.qSS3.FieldByName('actividad_economica').AsString;
                    LineaEmisor:=RutLocal+'|'+NombreLocal+'|'+GiroLocal+'|'+ActividadEconomica+'|||'
                                 +DireccionLocal+'|'+ComunaLocal+'|'+CiudadLocal+'||}';

                    s:='select rut, dv, nombre, actividad, telefono_casa, direccion, comuna, ciudad, email from clientes where id_cliente='+id_cliente;
                    PQueryADO(ModuloBD.qSS3,s,'o','');
                    RutCLPrinter:=ModuloBD.qSS3.FieldByName('rut').AsString;
                    DvCLPrinter:=ModuloBD.qSS3.FieldByName('dv').AsString;
                    NombreCLPrinter:=ModuloBD.qSS3.FieldByName('nombre').AsString;
                    RutReceptor:=ModuloBD.qSS3.FieldByName('rut').AsString+'-'+ModuloBD.qSS3.FieldByName('dv').AsString;
                    NombreReceptor:=ModuloBD.qSS3.FieldByName('nombre').AsString;
                    GiroReceptor:=ModuloBD.qSS3.FieldByName('actividad').AsString;
                    TelefonoReceptor:=ModuloBD.qSS3.FieldByName('telefono_casa').AsString;
                    DireccionReceptor:=ModuloBD.qSS3.FieldByName('direccion').AsString;
                    ComunaReceptor:=ModuloBD.qSS3.FieldByName('comuna').AsString;
                    CiudadReceptor:=ModuloBD.qSS3.FieldByName('ciudad').AsString;
                    EMailReceptor:=ModuloBD.qSS3.FieldByName('email').AsString;

                    LineaReceptor:=RutCLPrinter+'-'+DvCLPrinter
                                   +'||'
                                   +NombreCLPrinter+'|'
                                   +GiroReceptor+'|'
                                   +EMailReceptor+'|'
                                   +DireccionReceptor+'|'
                                   +ComunaReceptor+'|'
                                   +CiudadReceptor+'||}';

                    s:='select id_producto, preciounit, cantidad, descripcion from venta_docto_electronico '
                           +'where id_mesa='+id_mesa+' and vuelta='+IntToStr(Vueltas);
                    PQueryADO(ModuloBD.qSS3,s,'o','');
                    Contador:=1;
                    LineaDetalle:='';
                    TotalNetoFactElectronica:=0;
                    TotalFactElectronica:=0;
                    while NOT(ModuloBD.qSS3.Eof) do begin
                          PrecioUnitNeto:=ModuloBD.qSS3.FieldByName('preciounit').AsFloat; {Ya viene neteado}
                          PrecioUnitSTR:=Format('%12.3f',[PrecioUnitNeto]);
                          PrecioUnitNeto:=StrToFloat(PrecioUnitSTR);
                          if PrecioUnitNeto > 0 then begin
                                LineaDetalle:=LineaDetalle
                                              +'|'
                                              +ModuloBD.qSS3.FieldByName('descripcion').AsString+'|'
                                              +'|'
                                              +ModuloBD.qSS3.FieldByName('cantidad').AsString+'|'
                                              +'|'
                                              +FloatToStr(PrecioUnitNeto)+'|'
                                              +'||'
                                              +FloatToStr(RoundN(PrecioUnitNeto * ModuloBD.qSS3.FieldByName('cantidad').AsFloat))+'|'
                                              +ModuloBD.qSS3.FieldByName('id_producto').AsString+'|}';

                                Contador:=Contador+1;
                          end;

                          TotalFactElectronica:=TotalFactElectronica + RoundN((ModuloBD.qSS3.FieldByName('preciounit').AsFloat * IvaFactura) * ModuloBD.qSS3.FieldByName('cantidad').AsFloat);
                          TotalNetoFactElectronica:=TotalNetoFactElectronica + (ModuloBD.qSS3.FieldByName('preciounit').AsFloat * ModuloBD.qSS3.FieldByName('cantidad').AsFloat);
                          ModuloBD.qSS3.Next;
                    end;

                    {
                        Calculos para obtener el total bruto, total neto e iva.
                        ya que esta causando errores por decimales.
                    }
                    SubTotalFactElectronica:=TotalNetoFactElectronica;
                    NetoDesctoFactElect:=0;
                    DesctoFactElectronica:=0;
                    LineaDescuento:='|||||}';

                    TotalNetoFactElectronica:=RoundN(SubTotalFactElectronica + NetoDesctoFactElect);
                    TotalFactElectronica:=TotalFactElectronica + DesctoFactElectronica;
                    TotalIVAFactElectronica:=TotalFactElectronica - TotalNetoFactElectronica;
                    MontoEscrito:=MontoPalabras(TotalFactElectronica);

                    LineaTotales:=FloatToStr(TotalNetoFactElectronica)
                                  +'|0|'
                                  +IvaStr
                                  +'|'+FloatToStr(TotalIVAFactElectronica)
                                  +'|'+FloatToStr(TotalFactElectronica)
                                  +'|||||||||||||}';

                    LineaTransporte:='|||||}';
                    SeparadorItem:='~';
                    LineaReferencia:='|||||||}';
                    LineaObservacion:='||||||||'+MontoEscrito+'||||}';
                    FinDocto:='\';

                    LineaAEnviar:=LineaCero
                                  +LineaEmisor
                                  +LineaReceptor
                                  +LineaTransporte
                                  +LineaTotales
                                  +SeparadorItem
                                  +LineaDetalle
                                  +SeparadorItem
                                  +LineaDescuento
                                  +SeparadorItem
                                  +LineaReferencia
                                  +SeparadorItem
                                  +LineaObservacion
                                  +SeparadorItem
                                  +FinDocto;

                    Ceros:='000000000';
                    SiteInfo:=TStringList.Create;
                    SiteInfo.Add('docid=T33F'+AnsiRightStr(Ceros+IntToStr(FolioAcepta),9));
                    SiteInfo.Add('comando=emitir');
                    SiteInfo.Add('datos='+LineaAEnviar);

                    NombreArchivo:=NombreDoctoElectronico(RutPrinter,'33',IntToStr(FolioAcepta))+'.txt';
                    NombreArchivo:=CARPETA_DOCTO_ELECTRONICO+NombreArchivo;
                    AssignFile(arch,NombreArchivo);
                      {$i-}
                    append(arch);
                      {$i+}
                    if IOResult<>0 then
                      Rewrite(arch);


                    Writeln(arch,'url='+URL_FACTURADOR_ACEPTA);
                    Writeln(arch,'id_mesa='+id_mesa);
                    Writeln(arch,'docid=T33F'+AnsiRightStr(Ceros+IntToStr(FolioAcepta),9));
                    Writeln(arch,'comando=emitir');
                    Writeln(arch,'datos='+LineaAEnviar);
                    CloseFile(arch);

                    NombreLog:=ExtractFilePath(ParamStr(0))+'LogACEPTA.txt';
                    AssignFile(ArchLog,NombreLog);
                      {$i-}
                    append(ArchLog);
                      {$i+}

                    if IOResult<>0 then
                      Rewrite(ArchLog);

                    Writeln(ArchLog,DateToStr(Date)+' - '+TimeToStr(Time));
                    httpfacturapost:=TIdHTTP.Create(self);
                    IntentosEnvio:=0;
                    Repeat
                        EstaOK:=False;
                        Try
                            html:=httpfacturapost.Post(URL_FACTURADOR_ACEPTA,SiteInfo);
                            Writeln(ArchLog,'Factura Electrónica Acepta... OK');
                            EstaOK:=True;
                        Except
                            on E : Exception do begin
                                 IntentosEnvio:=IntentosEnvio+1;
                                 Writeln(ArchLog,'Cantidad de Intentos: '+IntToStr(IntentosEnvio));
                                 Writeln(ArchLog,E.ClassName);
                                 Writeln(ArchLog,E.Message);
                                 RemoveComponent(httpfacturapost);
                                 httpfacturapost.Free;
                                 httpfacturapost := Nil;
                                 httpfacturapost := TIdHTTP.Create(self);
                            end;
                        End;
                    Until (IntentosEnvio > 4) Or EstaOK;
                    Writeln(ArchLog,html);
                    CloseFile(ArchLog);

                    if Not(EstaOK) then begin
                        ShowMessage('ERROR: No se logro generar la Factura Electrónica');
                        Exit;
                    end;

                    FrmAcepta.Memo1.Lines.Clear;
                    FrmAcepta.Memo1.Lines.Add(html);
                    FrmAcepta.Txt_IdMesa.Text:=id_mesa;
                    FrmAcepta.Txt_TipoDocto.Text:='FACTURA';
                    FrmAcepta.Txt_Folio.Text:=IntToStr(FolioAcepta);
                    FrmAcepta.Txt_Vuelta.Text:=IntToStr(Vueltas);
                    FrmAcepta.Txt_RutPrinter.Text:=RutPrinter;
                    FrmAcepta.Txt_GuiaSDX.Text:=id_cliente; {envio el id_cliente, y lo recibe el Text Guia sodexo}
                    FrmAcepta.btn_separar.Click;

                    httpfacturapost.Free;
    end;
end;
procedure ImprimeHeadFactura(Folio:integer;id_cliente:string);
var
  s:string;
  RutLocal,NombreLocal,DireccionLocal,ComunaLocal,CiudadLocal,IdLocalSII:string;
  tmp_sizeFE:integer;
  tmp_fontFE:string;
  RUTCliente,NombreCliente,DireccionCliente,ComunaCliente,CiudadCliente,ActividadCliente:string;
  NombreSucursal,GiroLocal,OficinaSII,DiaFiscal:string;
  CasaMatriz,CalleCasaMatriz,CiudadCasaMatriz:string;
  ComunaCasaMatriz:string;
  Giro1,Giro2, Giro3:string;
  Cliente1,Cliente2:string;
  NameLocal1,NameLocal2:string;
  Direccion1,Direccion2:string;
begin
  s:='select rut_cliente,dv_cliente,nombre,direccion,comuna,ciudad,iva,id_local_sii,actividad_economica,'
       +'rut_docto_electronico,dv_docto_electronico,nombre_docto_electronico,'
       +'giro_docto_electronico,oficina_sii_docto_electronico,diafiscal,'
       +'casa_matriz_dte,calle_casa_matriz_dte,comuna_casa_matriz_dte,ciudad_casa_matriz_dte '
       +'from conf_sistema';
  PQueryADO(ModuloBD.qSS3,s,'o','');
  RutLocal:=ModuloBD.qSS3.FieldByName('rut_cliente').AsString;
  NombreLocal:=ModuloBD.qSS3.FieldByName('nombre_docto_electronico').AsString;
  DireccionLocal:=ModuloBD.qSS3.FieldByName('direccion').AsString;
  ComunaLocal:=ModuloBD.qSS3.FieldByName('comuna').AsString;
  CiudadLocal:=ModuloBD.qSS3.FieldByName('ciudad').AsString;
  IdLocalSII:=ModuloBD.qSS3.FieldByName('id_local_sii').AsString;
  NombreSucursal:=ModuloBD.qSS3.FieldByName('nombre').AsString;
  GiroLocal:=ModuloBD.qSS3.FieldByName('giro_docto_electronico').AsString;
  OficinaSII:=ModuloBD.qSS3.FieldByName('oficina_sii_docto_electronico').AsString;
  DiaFiscal:=ModuloBD.qSS3.FieldByName('diafiscal').AsString;
  CasaMatriz:=ModuloBD.qSS3.FieldByName('casa_matriz_dte').AsString;
  CalleCasaMatriz:=ModuloBD.qSS3.FieldByName('calle_casa_matriz_dte').AsString;
  CiudadCasaMatriz:=ModuloBD.qSS3.FieldByName('ciudad_casa_matriz_dte').AsString;
  ComunaCasaMatriz:=ModuloBD.qSS3.FieldByName('comuna_casa_matriz_dte').AsString;

if IMPRIMEDATOS=false then
 begin
  FrmBolElectronica.Txt_Rutempresa.Text:=ModuloBD.qSS3.FieldByName('rut_cliente').AsString;
  FrmBolElectronica.Txt_DVEmpresa.Text:=ModuloBD.qSS3.FieldByName('dv_cliente').AsString;
 end;

  {tmp_sizeFE:=Printer.canvas.font.Size;
  tmp_fontFE:=Printer.canvas.font.name;

  Printer.canvas.font.name:=Printer.fonts[1]; }

  Printer.Canvas.Font.Size:=10;
  Printer.canvas.font.style:=[fsBold];
  Printer.Canvas.Font.Name:='FontH1x1';

  Printer.Canvas.Pen.Style:=psSolid;
  Printer.Canvas.Pen.Width:=3;
  Printer.Canvas.Rectangle(0,0,500,150);

  Printer.Canvas.TextOut(1,20,CenterString('FACTURA ELECTRONICA',45));

  Printer.Canvas.TextOut(1,50,CenterString('R.U.T.: '+RutLocal,55));

  Printer.Canvas.TextOut(1,80,CenterString('Nº '+IntToStr(Folio),60));

  PrintIdx:=PrintIdx+12;

  {Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,'------------------------------------------');
  PrintIdx:=PrintIdx+1;
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,'|                                        |');
  PrintIdx:=PrintIdx+1;
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,'|                                        |');
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,CenterString('FACTURA ELECTRONICA',42));
  {PrintIdx:=PrintIdx+1;
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,'|                                        |');
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,CenterString('R.U.T.: '+RutLocal,42));
  {PrintIdx:=PrintIdx+1;
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,'|                                        |');
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,CenterString('Nº '+inttostr(Folio),40));
  {PrintIdx:=PrintIdx+1;
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,'|                                        |');
  PrintIdx:=PrintIdx+1;
  Printer.Canvas.TextOut(0,PrintIdx*PrintHeight,'------------------------------------------');
  PrintIdx:=PrintIdx+10;

  Printer.canvas.font.Size:=tmp_sizeFE;
  Printer.canvas.font.name:=tmp_fontFE;
  Printer.canvas.font.style:=[];

  tmp_sizeFE:=Printer.canvas.font.Size;
  tmp_fontFE:=Printer.canvas.font.name;}

  Printer.Canvas.Font.Size:=10;
  Printer.canvas.font.style:=[];
  Printer.Canvas.Font.Name:='FontB1x1';


  //Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'         '+OficinaSII);
  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,CenterString(OficinaSII,60));
  PrintIdx:=PrintIdx+10;

  //Printer.canvas.font.name:=Printer.fonts[1]; {Agrando el Nombre del Local}

  //Permite aumentar tamaño de nombre local
    Printer.Canvas.Font.Size:=12;
    Printer.Canvas.Font.Style:=[fsBold];
    Printer.Canvas.Font.Name:='Calibri';
    //-----------------------------------

  if Length(NombreLocal) > 40 then begin
      NameLocal1:=Copy(NombreLocal,1,40);
      NameLocal2:=Copy(NombreLocal,41,40);
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,NameLocal1);
      PrintIdx:=PrintIdx+4;
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,NameLocal2);
      PrintIdx:=PrintIdx+4;
  end
  else begin
        Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,NombreLocal);
        PrintIdx:=PrintIdx+4;
  end;

  {Printer.canvas.font.Size:=tmp_sizeFE;
  Printer.canvas.font.name:=tmp_fontFE;
  Printer.canvas.font.style:=[]; }

  Printer.Canvas.Font.Size:=10;
  Printer.canvas.font.style:=[];
  Printer.Canvas.Font.Name:='FontB1x1';

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Casa Matriz:'+CasaMatriz);
  PrintIdx:=PrintIdx+6;

  Direccion1:=CalleCasaMatriz+', '+ComunaCasaMatriz;
  if Length(Direccion1) > 40 then begin
      Direccion1:=Copy(CalleCasaMatriz+', '+ComunaCasaMatriz,1,40);
      Direccion2:=Copy(CalleCasaMatriz+', '+ComunaCasaMatriz,41,40);
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,Direccion1);
      PrintIdx:=PrintIdx+6;
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,Direccion2);
      PrintIdx:=PrintIdx+6;
  end
  else begin
        Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,CalleCasaMatriz+', '+ComunaCasaMatriz);
        PrintIdx:=PrintIdx+6;
  end;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,CiudadCasaMatriz);
  PrintIdx:=PrintIdx+6;

  if Length(GiroLocal) > 35 then begin
      Giro1:=Copy(GiroLocal,1,35);
      Giro2:=Copy(GiroLocal,36,35);
      Giro3:=Copy(GiroLocal,71,35);
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Giro: '+Giro1);
      PrintIdx:=PrintIdx+6;
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,Giro2);
      PrintIdx:=PrintIdx+6;
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,Giro3);
      PrintIdx:=PrintIdx+6;
  end
  else begin
        Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Giro: '+GiroLocal);
        PrintIdx:=PrintIdx+6;
  end;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Sucursal:'+NombreSucursal);
  PrintIdx:=PrintIdx+6;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,DireccionLocal);
  PrintIdx:=PrintIdx+6;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,ComunaLocal);
  PrintIdx:=PrintIdx+6;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,CiudadLocal);
  PrintIdx:=PrintIdx+8;

  s:='select rut, dv, nombre, direccion, comuna, ciudad, actividad from clientes where id_cliente='+id_cliente;
  PQueryADO(ModuloBD.qSS3,s,'o','');
  RUTCliente:=ModuloBD.qSS3.FieldByName('rut').AsString+'-'+ModuloBD.qSS3.FieldByName('dv').AsString;
  NombreCliente:=ModuloBD.qSS3.FieldByName('nombre').AsString;
  DireccionCliente:=ModuloBD.qSS3.FieldByName('direccion').AsString;
  ComunaCliente:=ModuloBD.qSS3.FieldByName('comuna').AsString;
  CiudadCliente:=ModuloBD.qSS3.FieldByName('ciudad').AsString;
  ActividadCliente:=ModuloBD.qSS3.FieldByName('actividad').AsString;

  if Length(NombreCliente) > 30 then begin
      Cliente1:=Copy(NombreCliente,1,30);
      Cliente2:=Copy(NombreCliente,31,Length(NombreCliente)-30);
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Sr(es)   :'+Cliente1);
      PrintIdx:=PrintIdx+6;
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,Cliente2);
      PrintIdx:=PrintIdx+6;
  end
  else begin
        Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Sr(es)   :'+NombreCliente);
        PrintIdx:=PrintIdx+6;
  end;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'R.U.T.   :'+RUTCliente);
  PrintIdx:=PrintIdx+6;

  {Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Giro     :'+ActividadCliente);
  PrintIdx:=PrintIdx+6;}

  if Length(ActividadCliente) > 35 then begin
      Giro1:=Copy(ActividadCliente,1,35);
      Giro2:=Copy(ActividadCliente,36,35);
      Giro3:=Copy(ActividadCliente,71,35);
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Giro     : '+Giro1);
      PrintIdx:=PrintIdx+6;
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,Giro2);
      PrintIdx:=PrintIdx+6;
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,Giro3);
      PrintIdx:=PrintIdx+6;
  end
  else begin
        Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Giro     : '+ActividadCliente);
        PrintIdx:=PrintIdx+6;
  end;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Dirección: '+DireccionCliente);
  PrintIdx:=PrintIdx+6;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Comuna   : '+ComunaCliente);
  PrintIdx:=PrintIdx+6;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Ciudad   : '+CiudadCliente);
  PrintIdx:=PrintIdx+6;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Fecha    : '+DiaFiscal);
  PrintIdx:=PrintIdx+6;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Hora     : '+TimeToStr(time));
  PrintIdx:=PrintIdx+6;

  //Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'___________________________________________________');
  PrintIdx:=PrintIdx+6;

if IMPRIMEDATOS=false then
 begin
  FrmBolElectronica.Txt_RutCliente.Text:=ModuloBD.qSS3.FieldByName('rut').AsString;
  FrmBolElectronica.Txt_DVCliente.Text:=ModuloBD.qSS3.FieldByName('dv').AsString;
  FrmBolElectronica.Txt_NombreCliente.Text:=ModuloBD.qSS3.FieldByName('nombre').AsString;
  IMPRIMEDATOS:=True;
  end;

 end;


procedure ImprimeCuerpoFactura(id_mesa:string;TipoImpresora,NumVuelta:integer);
var
  s:string;
  FactorIva,PrecioNeto,PrecioBruto,TotalIva,TotalNeto:Real;
  SumaCantidades:real;
  vfmtstr,vfmtdsc,vfmtstotal,vfmCstr:string;
  Prod_Entra, Prod_Sale:string;
  DiferenciaMenuChino,TotalBoleta,SumaDif,SubTotalBoleta:real;
  tmp_size:integer;
  tmp_font:string;
  Cantidad,Precio,Consumo,Descto,ValorPagado,Vuelto:Real;
  Descripcion,CaptionDescto,vfmtsbt,vfmttotal,DescripcionUno,DescripcionDos:String;
  vfmtstr1,vfmtstr2,vfmCstr1,vfmCstr2,montoboleta1,montoboleta2:string;
  HayExentos:boolean;
begin

  Case TipoImpresora of
        TMT88II:
                  begin
                  end;
        TMU200D:
                  begin
                  end;
        PTRSTD:
                  begin
                  end;
        SAMSUMG:
                  begin
                  end;
        SAMSUNG:
                  begin
                  end;
        SRP270:
                  begin
                       PrintHeight:=12;
                       Printer.canvas.font.name:='FontA1x1';
                       vfmtstr:='%3.2f %-23.23s%10m';
                       vfmCstr:='%-5s %-24s %-10s';
                       //vfmtsbt:='%-15s%10m';
                       vfmtsbt:='%-40s%10m';
                       vfmttotal:='%-15s%10m';
                       vfmtstr1:='           %3.2f   x%10m';
                       vfmtstr2:='%-28s %10m';
                       vfmCstr1:='           %-10s %-10s';
                       vfmCstr2:='%-30s %-10s';
                  end;
        SRP270C2:
                  begin
                  end;
        SAMSUNG_ESP:
                  begin
                  end;
        EPSON_SRP:
                  begin
                  end;
        else
                  begin
                       PrintHeight:=TipoImpresora;
                       Printer.canvas.font.name:=Printer.fonts[0];
                       vfmtstr:='%3.2f %-23.23s%10m';
                       vfmCstr:='%-5s %-24s %-10s';
                       vfmtsbt:='%-23.23s%10m';
                       vfmttotal:='%-23.23s%10m';
                  end;
  end;

  FactorIva:=(gIVA / 100) + 1;

  s:='select id_producto, preciounit, cantidad, descripcion from venta_docto_electronico where id_mesa='+id_mesa+' and vuelta='+IntToStr(NumVuelta);
  PQueryADO(ModuloBD.qSS3,s,'o','');
  HayExentos:=False;
  TotalBoleta:=0;
  TotalIva:=0;
  TotalNeto:=0;
  SumaCantidades:=0;

    Printer.Canvas.Font.Size:=10;
    Printer.Canvas.Font.Style:=[];
    printer.Canvas.Font.Name:='FontB1x1';

  while NOT(ModuloBD.qSS3.Eof) do begin
          Cantidad:=ModuloBD.qSS3.FieldByName('cantidad').AsFloat;
          PrecioNeto:=RoundN(ModuloBD.qSS3.FieldByName('preciounit').AsFloat / FactorIva);
          PrecioBruto:=ModuloBD.qSS3.FieldByName('preciounit').AsFloat;
          Descripcion:=ModuloBD.qSS3.FieldByName('descripcion').AsString;
          DescripcionUno:=Copy(Descripcion,1,25);
          DescripcionDos:=Copy(Descripcion,26,Length(Descripcion)-15);

          TotalIva:=totaliva+((precioBruto*factoriva)-PrecioBruto);
          TotalNeto:=totalneto+precioBruto;
          TotalBoleta:=(totalIva+TotalNeto);
          {TotalBoleta:=(Cantidad * PrecioBruto) + TotalBoleta;
          TotalIva:=((PrecioBruto - PrecioNeto)*Cantidad) + TotalIva;
          TotalNeto:=(Cantidad * PrecioNeto) + TotalNeto;    }

          SumaCantidades:=Cantidad + SumaCantidades;
          if PrecioNeto > 0 then begin
              Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmtstr1,[Cantidad,PrecioBruto]));
              PrintIdx:=PrintIdx+6;
              Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,DescripcionUno);
              PrintIdx:=PrintIdx+6;
              Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmtstr2,[DescripcionDos,(Preciobruto*Cantidad)]));
          end;

          PrintIdx:=PrintIdx+6;
          ModuloBD.qSS3.Next;
  end;

    Printer.Canvas.Font.Size:=10;
    Printer.Canvas.Font.Style:=[];
    printer.Canvas.Font.Name:='FontB1x1';


  //Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'___________________________________________________');
  PrintIdx:=PrintIdx+8;
  Printer.Canvas.Font.Size:=10;
  Printer.canvas.font.style:=[];
  Printer.Canvas.Font.Name:='FontB1x1';
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmtsbt,['NETO',TotalNeto]));
  PrintIdx:=PrintIdx+5;

  {Imprime IVA}
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmtsbt,['IVA '+FloatToStr(gIVA)+'%',TotalIva]));
  PrintIdx:=PrintIdx+5;

  //Enviar Descuentos si es que hay
  s:='select sum( monto ) as monto, tipo_pago from fpago_mesa where '
        + 'id_mesa = ' + id_mesa + ' and monto < 0 GROUP BY tipo_pago';
  PQueryADO(ModuloBD.qSS3,s,'o','');
  if ModuloBD.qSS3.FieldByName('monto').AsString <> '' then begin
       Descto:=ModuloBD.qSS3.FieldByName('monto').AsInteger;
       CaptionDescto:=ModuloBD.qSS3.FieldByName('tipo_pago').AsString;

       Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmtsbt,[CaptionDescto,Descto]));
       PrintIdx:=PrintIdx+10;
  end;

  Printer.Canvas.Font.Size:=10;
  Printer.canvas.font.style:=[];
  Printer.Canvas.Font.Name:='FontB2x1';

  TotalBoleta:=TotalBoleta + Descto; {ya viene en negativo el descuento, por eso se suma}
  {Imprime Total}
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmttotal,['TOTAL',TotalBoleta]));


  {Printer.canvas.font.Size:=tmp_size;
  Printer.canvas.font.name:=tmp_font;
  Printer.canvas.font.style:=[];}

  Printer.Canvas.Font.Size:=10;
  Printer.canvas.font.style:=[];
  Printer.Canvas.Font.Name:='FontB1x1';

  PrintIdx:=PrintIdx+8;

  if Length(MontoPalabras(TotalBoleta)) > 30 then begin
      montoboleta1:=Copy(MontoPalabras(TotalBoleta),1,30);
      montoboleta2:=Copy(MontoPalabras(TotalBoleta),31,Length(MontoPalabras(TotalBoleta))-30);
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Son: '+montoboleta1);
      PrintIdx:=PrintIdx+6;
      Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,montoboleta2);
      PrintIdx:=PrintIdx+6;
    end
 else
    begin
      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'Son: '+MontoPalabras(TotalBoleta));
      PrintIdx:=PrintIdx+6;
    end;

  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'CANT. PRODUCTOS:'+FloatToStr(SumaCantidades));
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'OPERADOR       :'+MainForm.login);
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'NUMERO CUENTA  :'+id_mesa);
  PrintIdx:=PrintIdx+8;
end;

Procedure TfrmFacturaGuias.ImprimeDoctoElectronico(id_mesa,TipoDoctoElectronico,id_cliente:string;Vuelta,Folio:integer);
var
  s:string;
  PtrCuenta:Integer;
  vfmtstr,vfmtdsc,vfmtstotal,gnombre,vfmtstrSinPrecio,vfmCstr:string;
  Prod_Entra, Prod_Sale, LineaPrintCambio,vfmtstrCambio:string;
  DiferenciaMenuChino,TotalBoleta,SumaDif,SubTotalBoleta, TotalExentos:real;
  tmp_size:integer;
  tmp_font,vfmtpago,vfmCstr1,vfmCstr2,vfmtstr1,vfmtstr2:string;
  Cantidad,Precio,Consumo,Descto,ValorPagado,Vuelto:Real;
  Descripcion,CaptionDescto,vfmtsbt,vfmttotal:String;
  IdFamilia:string;
  HayExentos:Boolean;

  {.....CONTROLA IMPRESORA PREDETERMINADA.............}
  ADevice, ADriver, APort : array[0..255] of char;
  DevMode : THandle;
  PtrDevMode : PDevMode;
  PaperWidth,PaperLength,PaperSize:integer;
  {....................................................}
begin
  FormatSettings.CurrencyString:='$';
  FormatSettings.THOUSANDSEPARATOR:='.';
  FormatSettings.CurrencyFormat:=2;
  FormatSettings.CurrencyDecimals:=0;
  FormatSettings.NegCurrFormat:= 12;

  PrintIdx:=0;
  PrintHeight:=10;

  PtrCuenta:=LocalPrintIdx('FACTURACION');

  if (PtrCuenta<>-100) then
      Printer.printerindex:=PtrCuenta;

 {Impresora Predeterminada}
  PaperWidth:=2000;
  PaperLength:=10000;
  PaperSize:=10000;

  printer.GetPrinter(ADevice, ADriver, APort, DevMode);
  if DevMode <> 0 then begin
    PtrDevMode := GlobalLock(DevMode);
    with PtrDevMode^ do begin
      strcopy(dmDevicename,ADevice);
      dmFields:=dmFields or DM_PAPERWIDTH or DM_PAPERLENGTH or DM_PAPERSIZE;
      dmPaperWidth:=PaperWidth;
      dmPaperLength:=PaperLength;
      dmPaperSize:=PaperSize;
    end;
    GlobalUnlock(DevMode);
    Printer.PrinterIndex := PtrCuenta;
  end;
  {Fin Impresora Predeterminada}

  s:='select tipo from Impresora where UPPER(nombre)=''FACTURACION''';
  PQueryADO(ModuloBD.qSS,s,'o','');
  PrintType:=ModuloBD.qSS.FieldByName('Tipo').asInteger;

  Case PrintType of
        TMT88II:
                  begin
                       vfmtstr:='%3.2f %-23.23s%12m';
                       vfmtdsc:='     %-23.23s%12m';
                       vfmtstotal:='     %-23.23s%12m';
                       vfmtstrCambio:='%3.2f %-23.23s';
                       vfmtstrSinPrecio:='%3.2f %-23.23s';
                  end;
        TMU200D:
                  begin
                       PrintHeight:=10;
                       vfmtstr:='%3.2f %-13.13s%12m';
                       vfmtdsc:='     %-13.13s%12m';
                       vfmtstotal:='     %-13.13s%12m';
                       vfmtstrCambio:='%3.2f %-13.13s';
                       vfmtstrSinPrecio:='%3.2f %-13.13s';
                  end;
        PTRSTD:
                  begin
                       PrintHeight:=20;
                       vfmtstr:='%3.2f %-13.13s%12m';
                       vfmtdsc:='     %-13.13s%12m';
                       vfmtstotal:='     %-13.13s%12m';
                       vfmtstrCambio:='%3.2f %-13.13s';
                       vfmtstrSinPrecio:='%3.2f %-13.13s';
                  end;
        SAMSUMG:
                  begin
                       PrintHeight:=20;
                       Printer.canvas.font.name:='13.3 cpi';
                       vfmtstr:='%3.2f %-13.13s%12m';
                       vfmtdsc:='     %-13.13s%12m';
                       vfmtstotal:='     %-13.13s%12m';
                       vfmtstrCambio:='%3.2f %-13.13s';
                       vfmtstrSinPrecio:='%3.2f %-13.13s';
                  end;
        SAMSUNG:
                  begin
                       Printer.canvas.font.name:='FontA1x1';
                       vfmtstr:='%3.2f %-28s%7m';
                       vfmtdsc:='     %-28s%7m';
                       vfmtstotal:='     %-7.7s%7m';
                       vfmtstrCambio:='%3.2f %-28s';
                       vfmtstrSinPrecio:='%3.2f %-28s';
                  end;
        SRP270:
                  begin
                       PrintHeight:=12;
                       Printer.canvas.font.name:='FontA1x1';
                       vfmtstr:='%3.2f %-23.23s%10m';
                       vfmtstr1:='           %3.2f   x%10m';
                       vfmtstr2:='%-28s %10m';
                       vfmCstr:='%-5s %-24s %-10s';
                       vfmCstr1:='           %-10s %-10s';
                       vfmCstr2:='%-30s %-10s';
                       vfmtpago:='%-29s%-10m';
                       vfmtstrCambio:='%3.2f %-23.23s';
                       vfmtstrSinPrecio:='%3.2f %-23.23s';
                       vfmtsbt:='%-15s%10m';
                       vfmttotal:='%-15s%10m';
                  end;
        SRP270C2:
                  begin
                       Printer.canvas.font.name:='FontA1x1';
                       vfmtstr:='%3.2f %-16.13s%10m';
                       vfmtdsc:='     %-16.13s%10m';
                       vfmtstotal:='     %-16.13s%10m';
                       vfmtstrCambio:='%3.2f %-16.13s';
                       vfmtstrSinPrecio:='%3.2f %-16.13s';
                  end;
        SAMSUNG_ESP:
                  begin
                       Printer.canvas.font.name:='FontA1x1';
                       vfmtstr:='%3.2f %-21s%7m';  //estaba en 21
                       vfmtdsc:='     %-21s%7m';   //estaba en 21
                       vfmtstotal:='     %-7.7s%7m';
                       vfmtstrCambio:='%3.2f %-21s';
                       vfmtstrSinPrecio:='%3.2f %-21s';
                  end;
        EPSON_SRP:
                  begin
                       PrintHeight:=10;
                       vfmtstr:='%3.2f %-13.13s%12m';
                       vfmtdsc:='     %-13.13s%12m';
                       vfmtstotal:='     %-13.13s%12m';
                       vfmtstrCambio:='%3.2f %-13.13s';
                       vfmtstrSinPrecio:='%3.2f %13.13s';
                  end;
        else
                  begin
                       PrintHeight:=PrintType;
                       vfmtstr:='%3.2f %-23.23s%10m';
                       vfmtdsc:='     %-23.23s%10m';
                       vfmtstotal:='     %-23.23s%10m';
                       vfmtstrCambio:='%3.2f %-23.23s';
                       vfmtstrSinPrecio:='%3.2f %-23.23s';
                  end;
  end;

  Printer.BeginDoc;
  PrintIdx:=PrintIdx+1;

  ImprimeHeadFactura(Folio,id_cliente);

  Printer.canvas.font.Size:=10;
  Printer.canvas.font.style:=[];
  printer.Canvas.Font.Name:='FontB1x1';

  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmCstr1,['Cant.','Precio Unit.']));
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmCstr2,['Descripción','Sub Total']));
  PrintIdx:=PrintIdx+6;
  //Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'___________________________________________________');
  PrintIdx:=PrintIdx+8;

  ImprimeCuerpoFactura(id_mesa,PrintType,Vuelta);

  printer.Canvas.Font.Name:='FontA1x1';

  PrintIdx:=PrintIdx + 10;
  MARGEN_TOP:=PrintIdx*PrintHeight;

  if FACTURADOR_ELECTRONICO = 1 then
    FrmBolElectronica.Button1.Click;

  if FACTURADOR_ELECTRONICO = 2 then
    FrmAcepta.btn_imprime.Click;

  printer.Canvas.Font.Name:='FontA1x1';

  Printer.Canvas.Font.Style:=[];
  Printer.Canvas.Font.Size:=10;
  printer.Canvas.Font.Name:='FontB1x1';

  PrintIdx:=PrintIdx + 30;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                TIMBRE ELECTRONICO SII         ');
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                '+RESOLUCION_SII);
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'             Verifique documento www.sii.cl     ');
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                GRACIAS POR SU COMPRA!!!!       ');
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                     www.methodo.cl       ');
  Printer.EndDoc;

  {Imprimo la segunda hoja, para que la firme el comprador}

  PrintIdx:=0;
  Printer.BeginDoc;
  PrintIdx:=PrintIdx+1;
  ImprimeHeadFactura(Folio,id_cliente);

  Printer.Canvas.Font.Style:=[];
  Printer.Canvas.Font.Size:=10;
  printer.Canvas.Font.Name:='FontB1x1';

  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmCstr1,['Cant.','Precio Unit.']));
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmCstr2,['Descripción','Sub Total']));
  PrintIdx:=PrintIdx+6;
  //Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'___________________________________________________');
  PrintIdx:=PrintIdx+8;

  ImprimeCuerpoFactura(id_mesa,PrintType,Vuelta);
  //ImprimeFormaPagoDoctoElectronico(id_mesa,PrintType);

  Printer.Canvas.Font.Style:=[];
  Printer.Canvas.Font.Size:=10;
  printer.Canvas.Font.Name:='FontB1x1';

  PrintIdx:=PrintIdx+2;
  //Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'___________________________________________________');
  PrintIdx:=PrintIdx+6;

  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'Nombre:____________________________________________');
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'R.U.T.:_________________ Firma:____________________');
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'Fecha :_________________ Recinto:__________________');
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'___________________________________________________');
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'El acuse de recibo que se declara en acto,  ');
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'de acuerdo a lo dispuesto en la letra  ');
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,' b) del Art.4 y la letra c) del Art.5 de la ley 19.983,');
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,' acredita que la entrega de mercaderias o servicio(s) ');
  PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'prestado(s) ha(n) sido recibido(s).     ');
  PrintIdx:=PrintIdx+6;
  //Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'prestado(s) ha(n) sido recibido(s).     ');
  //PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'______________________________________________________');
  PrintIdx:=PrintIdx+8;

  printer.Canvas.Font.Name:='FontA1x1';

  MARGEN_TOP:=PrintIdx*PrintHeight;

  if FACTURADOR_ELECTRONICO = 1 then
    FrmBolElectronica.Button1.Click;

  if FACTURADOR_ELECTRONICO = 2 then
    FrmAcepta.btn_imprime.Click;

  printer.Canvas.Font.Name:='FontA1x1';

  Printer.Canvas.Font.Style:=[];
  Printer.Canvas.Font.Size:=10;
  printer.Canvas.Font.Name:='FontB1x1';

  PrintIdx:=PrintIdx + 30;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                 TIMBRE ELECTRONICO SII         ');
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                  '+RESOLUCION_SII);
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'             Verifique documento www.sii.cl     ');
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                        CEDIBLE');
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                GRACIAS POR SU COMPRA!!!!       ');
  PrintIdx:=PrintIdx + 6;
  Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'                     www.methodo.cl       ');

  Printer.EndDoc;
end;


procedure TfrmFacturaGuias.FormShow(Sender: TObject);
begin
  LimpiaDatos;
 if USA_FACTURA_ELECTRONICA=true then
   begin
     txt_nfactura.enabled:=False;
   end;
  OcultarPanel(pnl_clientes);
  OcultarPanel(pnl_Factura);
  sg_facturar.ColWidths[6]:=0;
  IMPRIMEDATOS:=False;
//  sg_docs.ColWidths[6]:=-1;
end;

procedure TfrmFacturaGuias.LimpiaDatos;
begin
    ID.caption:='';
    txt_nfactura.text:='';
    txt_nombre.text:='';
    txt_apellidos.text:='';
    txt_rut.text:='';
    txt_direccion.text:='';
    txt_comuna.text:='';
    txt_giro.text:='';
    txt_fono.text:='';
    txt_ciudad.text:='';
    btn_accion.Caption:='Facturar Guías Seleccionadas';
    lbl_docs.Caption:='Seleccione Cliente';
    btn_cambio.caption:='Listar Guías';

    txt_busca.text:='';

    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.SQL.add('select '' '',''  '',''   '',''    '',''     '',''      ''');
    ModuloBD.qSS_Q1.open;
    LlenaGrid(sg_docs,ModuloBD.qSS_Q1,[80,80,80,80,80,80],[]);
end;

Procedure TfrmFacturaGuias.OcultarPanel(panel:TPanel);
var i: integer;
begin
  panel.visible:=false;
  pnl_sombra.visible:=false;

  for i:=0 to panel.parent.ControlCount-1 do
    panel.parent.Controls[i].enabled:=true;
end;


Procedure TfrmFacturaGuias.MostrarPanel(panel:TPanel);
var i:integer;
begin

  for i:=0 to panel.parent.ControlCount-1 do
    panel.parent.Controls[i].enabled:=false;

  panel.Enabled:=true;
  //-----------------------------------
  panel.BevelInner:=bvLowered;
  panel.BevelOuter:=bvRaised;
  panel.BevelWidth:=1;
  panel.BorderStyle:=bsNone;
  panel.BorderWidth:=3;

  pnl_sombra.left:=panel.left+6;
  pnl_sombra.top:=panel.top+6;
  pnl_sombra.Width:=panel.width;
  pnl_sombra.Height:=panel.height;

  pnl_sombra.visible:=true;
  panel.visible:=true;

  pnl_sombra.BringToFront;
  panel.BringToFront;
end;

procedure TfrmFacturaGuias.btn_buscaClick(Sender: TObject);
var i:integer;
    filtro_cli:string;
begin
  if trim(txt_busca.text)<>'' then
    filtro_cli:=' and nombre like '''+txt_busca.text+'%'' '
  else
    filtro_cli:='';

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add('SELECT distinct(clientes.id_cliente) as ID, concat(rut,''-'',dv) as RUT, UPPER(nombre) as Nombre, tipo as Tipo, apellidos, telefono_casa, direccion, comuna, actividad, ciudad  '
            +' from docto_cliente, clientes '
            +' where docto_cliente.id_cliente=clientes.id_cliente and (docto_cliente.facturada=0 or docto_cliente.pagada=0)'
            + filtro_cli
            +' order by nombre');
  try
    ModuloBD.qSS_Q1.open;
    LlenaGrid(sg_clientes,ModuloBD.qSS_Q1,[50,80,340,100,-1,-1,-1,-1,-1,-1],[0,1]);
    if (id.caption <> '') then begin  // posicionarse en el cliente actual
      for i:=1 to sg_clientes.rowcount -1 do begin
        If sg_clientes.cells[0,i]=id.caption then
          sg_clientes.row:=i;
      end;
    end;
  except
    showmessage('Problema al abrir listado de clientes.');
  end;

  MostrarPanel(pnl_clientes);
  txt_busca.SetFocus;
  txt_busca.SelStart:=length(txt_busca.text);
end;

procedure TfrmFacturaGuias.btn_muestra_guiasClick(Sender: TObject);
var s:string;
    i:integer;
begin
  If (sg_clientes.cells[0,sg_clientes.Row] <> '') and (sg_clientes.Cells[0,sg_clientes.Row] <> 'ID') then begin
    ID.caption:=sg_clientes.Cells[0,sg_clientes.Row];
    txt_nombre.text:=sg_clientes.Cells[2,sg_clientes.Row];
    txt_apellidos.text:=sg_clientes.Cells[4,sg_clientes.Row];
    txt_rut.text:=sg_clientes.Cells[1,sg_clientes.Row];
    txt_direccion.text:=sg_clientes.Cells[6,sg_clientes.Row];
    txt_comuna.text:=sg_clientes.Cells[7,sg_clientes.Row];
    txt_giro.text:=sg_clientes.Cells[8,sg_clientes.Row];
    txt_fono.text:=sg_clientes.Cells[5,sg_clientes.Row];
    txt_ciudad.text:=sg_clientes.Cells[9,sg_clientes.Row];

    if chk_modo.checked then
      s:=' SELECT DC.ID_MESA as Cuenta, DC.NDOCTO as ''NºGuía'', DC.MONTO as Monto, DC.FECHA as Fecha, '
        +' case DC.FACTURADA when 1 then ''SI'' else ''NO'' end as Facturada, '
        +' case DC.PAGADA when 1 then ''SI'' else ''NO'' end as Pagada, DC.NFACTURA as Factura, DC.id_tipodocto DC.id_tipodocto as tipodocto '
        +' FROM docto_cliente DC, tipo_docto TD '
        +' WHERE DC.id_cliente='+ID.caption+' and DC.id_tipodocto = TD.id_tipodocto and TD.factor = 3 and DC.estado = ''V'''
    else
      s:=' SELECT DC.ID_MESA as Cuenta, DC.NDOCTO as ''NºGuía'', DC.MONTO as Monto, DC.FECHA as Fecha, '
        +' case DC.FACTURADA when 1 then ''SI'' else ''NO'' end as Facturada, '
        +' case DC.PAGADA when 1 then ''SI'' else ''NO'' end as Pagada, DC.NFACTURA as Factura, '
        +' DC.id_tipodocto as tipodocto FROM docto_cliente DC, tipo_docto TD '
        +' WHERE DC.id_cliente='+ID.caption+' and DC.id_tipodocto = TD.id_tipodocto and DC.facturada <> 1 '
        +' and TD.factor = 3 and DC.estado = ''V'''; //Factor 3:Guias; Estado "V":Boletas Validas

    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;
    id_docto_gu:=ModuloBD.qSS_Q1.FieldByName('tipodocto').AsString;
    FrmBolElectronica.Txt_GeneraTxt.Text:='';
    

    LLenaGrid(sg_docs,ModuloBD.qSS_Q1,[70,70,70,70,70,-1,70,-1],[0,1,2]);
    lbl_docs.Caption:='Guías';
    chk_modo.caption:='También mostrar Facturadas';
    btn_accion.Caption:='Facturar Guías Seleccionadas';
    btn_cambio.Caption:='Listar Facturas';


    for i:=1 to sg_docs.rowcount-1 do
      sg_docs.rowcolor[i]:=clwhite;
      sg_docs.Cells[6,i] :='clwhite';
  end;
  gb_guias.Visible:=True;
  OcultarPanel(pnl_clientes);
end;

procedure TfrmFacturaGuias.LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 0 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
   // grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    //grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    //grilla.AlignCol[cols_derecha[i]]:=alRight;
    //grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;
      //grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;
end;

// modificacion de filtro de guias by david rojo 01-04-2016
procedure TfrmFacturaGuias.sg_docsClick(Sender: TObject);
begin
  If lbl_docs.Caption='Guías' then begin
    If (sg_docs.Cells[6,sg_docs.row] ='clwhite') and (sg_docs.cells[4,sg_docs.row]='NO') then begin
      sg_docs.RowColor[sg_docs.Row]:=clYellow;
      sg_docs.Cells[6,sg_docs.row] :='X';
    end else If (sg_docs.Cells[6,sg_docs.row] ='X') and (sg_docs.cells[4,sg_docs.row]='NO') then begin
      sg_docs.RowColor[sg_docs.Row]:=clwhite;
      sg_docs.Cells[6,sg_docs.row] :='';
    end else If (sg_docs.Cells[6,sg_docs.Row] ='') and (sg_docs.cells[4,sg_docs.row]='NO') then begin
      sg_docs.RowColor[sg_docs.Row]:=clYellow;
      sg_docs.Cells[6,sg_docs.row] :='X';
  end;
  end;

  If lbl_docs.Caption='Facturas' then begin
  If (sg_docs.Cells[6,sg_docs.row] ='clwhite') and (sg_docs.cells[4,sg_docs.row]='NO') then begin
      sg_docs.RowColor[sg_docs.Row]:=clYellow;
      sg_docs.Cells[6,sg_docs.row] :='clYellow';
    end else If (sg_docs.Cells[6,sg_docs.row] ='clYellow') and (sg_docs.cells[4,sg_docs.row]='NO') then begin
      sg_docs.RowColor[sg_docs.Row]:=clwhite;
      sg_docs.Cells[6,sg_docs.row] :='clwhite';
    end else If (sg_docs.Cells[6,sg_docs.Row] ='') and (sg_docs.cells[5,sg_docs.row]='NO') then begin
      sg_docs.RowColor[sg_docs.Row]:=clYellow;
      sg_docs.Cells[6,sg_docs.row] :='clYellow';
  end;
  end;
end;
//Proceso para borrar fila de la nueva grilla !
//*******************************************************************
procedure BorraFila(RowNumber: Integer; Grid: TAdvStringGrid);
var
i: Integer;
begin
Grid.Row := RowNumber;
for i := RowNumber to Grid.RowCount - 1 do
Grid.Rows[i] := Grid.Rows[i + 1];
Grid.RowCount := Grid.RowCount - 1;
end;
//*******************************************************************

procedure TfrmFacturaGuias.btn_accionClick(Sender: TObject);
var s:string;
    i,j:integer;
    tneto,total_factura:real;
    sqlOK:boolean;

//  obj:IDteControlDll1;
  pStrTed, pTmstp, pCodigo, pMensaje:widestring;
  pFolio:integer;

  {Facturacion ACEPTA}
  FolioAcepta:Integer;
  {-}
begin
   if (USA_FACTURA_ELECTRONICA) and (UpperCase(Caption)='FACTURA') then begin
        s:='select numero, maximo from doctos_electronicos where upper(nombre)=''FACTURA'' '
              +' and upper(nombre_caja)='''+UpperCase(PC_NAME)+''' ';
        PQueryADO(ModuloBD.qSS,s,'o','');
        if ModuloBD.qSS.FieldByName('numero').AsFloat = ModuloBD.qSS.FieldByName('maximo').AsFloat then begin
              ShowMessage('ERROR: NO QUEDAN FOLIOS DISPONIBLES DE FACTURAS.'+CHR(13)
                         +'POR FAVOR GENERAR UN NUEVO ARCHIVO "ASI".');
              Exit;
        end;
   end;

   if FACTURADOR_ELECTRONICO = 1 then begin
//      obj:=CoDteControlDll1.Create();
      Try
  //      obj.SolicitaFolio_1(33,pFolio,pCodigo,pMensaje);
      Except
        pFolio:=0;
      end;
      Folio:=pFolio;
      FrmBolElectronica.txt_Folio.text:=inttostr(Folio);

      //VALIDO FOLIOS DISPONIBLES
      if Folio = 0 then begin
           ShowMessage('ERROR: No se encuentran folios disponibles. Por favor, comuniquese con su administrador y pida'+CHR(13)
                                 +'nueva asignación de folios (archivo ASI), de forma URGENTE!!!!.'+CHR(13)
                                 +'Se generó documento manual por la venta.');
           Exit;
      end;
      Txt_Nfactura.Text:=IntToStr(Folio);
   end;

  if FACTURADOR_ELECTRONICO = 2 then begin
        s:='select numero+1 as folio from doctos_electronicos where upper(nombre_caja)='''+UpperCase(PC_NAME)+''' '
             +'and upper(nombre)=''FACTURA''';
        PQueryADO(ModuloBD.qSS3,s,'o','');
        FolioAcepta:=ModuloBD.qSS3.FieldByName('folio').AsInteger;
        Txt_Nfactura.Text:=IntToStr(FolioAcepta);
  end;

  If lbl_docs.Caption='Guías' then begin
      sg_facturar.rowcount:=2;
      sg_facturar.fixedrows:=1;

      j:=1;
      for i:=1 to sg_docs.rowcount-1 do begin
          If sg_docs.Cells[6,i] ='X' then begin
              total_factura:= total_factura + StrToFloat(sg_docs.cells[2,i]);
              sg_facturar.Cells[0,j]:=sg_docs.Cells[0,i];
              sg_facturar.Cells[1,j]:=sg_docs.Cells[1,i];
              sg_facturar.Cells[2,j]:='Detalle según Guía '+sg_docs.Cells[1,i];
              tneto:=strtofloat(sg_docs.Cells[2,i])/((gIVA/100)+1);
              sg_facturar.Cells[3,j]:=floattostr(tneto);
              sg_facturar.Cells[4,j]:=Format('%12.2m',[StrToFloat(sg_docs.Cells[2,i]) - StrToFloat(sg_docs.Cells[2,i])/((gIVA/100)+1)]);
              sg_facturar.Cells[5,j]:=Format('%12.2m',[StrToFloat(sg_docs.Cells[2,i])]);
              sg_facturar.Cells[6,j]:=Format('%12.2m',[StrToFloat(sg_docs.Cells[7,i])]);

              sg_facturar.RowCount:=sg_facturar.RowCount+1;
              inc(j);
          end;
      end;

      If total_factura > 0 then begin
          ModuloBD.qSS_Q1.Close;
          ModuloBD.qSS_Q1.SQL.clear;
          ModuloBD.qSS_Q1.SQL.add('select max(cast(ndocto as signed))+1 as proxima from docto_cliente where id_tipodocto=2');
          ModuloBD.qSS_Q1.open;

          if NOT(usa_factura_electronica) then
              txt_nfactura.text:=ModuloBD.qSS_Q1.fieldbyname('proxima').asstring;

          lbl_neto.caption:=Format('%12.2m',[total_factura/((gIVA/100)+1)]);
          lbl_iva.caption:=Format('%12.2m',[total_factura - total_factura/((gIVA/100)+1)]);
          lbl_total.caption:=Format('%12.2m',[total_factura]);

          MostrarPanel(pnl_factura);
          btn_facturar.Enabled:=true;
      end;
  end;

  If lbl_docs.Caption='Facturar Guías Seleccionadas' then begin
        for i:=1 to sg_docs.rowcount-1 do begin
            If (sg_docs.cells[1,i]<> '') and (sg_docs.Cells[6,sg_docs.Row] ='X') then begin
                s:='UPDATE docto_cliente SET pagada=1, facturada=1 WHERE id_cliente='+id.Caption
                      +' and ndocto='+sg_docs.cells[1,i]+' and id_tipodocto='+sg_docs.cells[7,i];
                ModuloBD.qSS_Q1.Close;
                ModuloBD.qSS_Q1.SQL.clear;
                ModuloBD.qSS_Q1.sql.add(s);
                try
                    ModuloBD.qSS_Q1.execsql;
                    sg_docs.RowColor[i]:=clWhite;
                    sg_docs.Cells[6,i] :='clwhite';
                    sg_docs.cells[5,i]:='SI';
                except
                    showmessage('No se pudo pagar la Factura '+sg_docs.cells[1,i]);
                    exit;
                end;
            end;
        end;
  end;
end;

procedure TfrmFacturaGuias.Button4Click(Sender: TObject);
begin
  OcultarPanel(pnl_clientes);
end;

procedure TfrmFacturaGuias.btn_muestra_facturasClick(Sender: TObject);
var s:string;
    i:integer;
begin
  If (sg_clientes.Cells[0,sg_clientes.Row] <> '') and (sg_clientes.Cells[0,sg_clientes.Row] <> 'ID') then begin
    ID.caption:=sg_clientes.Cells[0,sg_clientes.Row];
    txt_nombre.text:=sg_clientes.Cells[2,sg_clientes.Row];
    txt_apellidos.text:=sg_clientes.Cells[4,sg_clientes.Row];
    txt_rut.text:=sg_clientes.Cells[1,sg_clientes.Row];
    txt_direccion.text:=sg_clientes.Cells[6,sg_clientes.Row];
    txt_comuna.text:=sg_clientes.Cells[7,sg_clientes.Row];
    txt_giro.text:=sg_clientes.Cells[8,sg_clientes.Row];
    txt_fono.text:=sg_clientes.Cells[5,sg_clientes.Row];
    txt_ciudad.text:=sg_clientes.Cells[9,sg_clientes.Row];

    if chk_modo.checked then
      s:=' SELECT ID_MESA as Cuenta, NDOCTO as ''NºFactura'', MONTO as Monto, FECHA as Fecha, '
        +' case FACTURADA when 1 then ''SI'' else ''NO'' end as Facturada, case PAGADA when 1 then ''SI'' else ''NO'' end as Pagada, NFACTURA as Factura, id_tipodocto'
        +' FROM docto_cliente'
        +' WHERE id_cliente='+ID.caption+' and ID_TIPODOCTO in (2,5,8,11);'   // documentos tipo factura
    else
      s:=' SELECT ID_MESA as Cuenta, NDOCTO as ''NºFactura'', MONTO as Monto, FECHA as Fecha, '
        +' case FACTURADA when 1 then ''SI'' else ''NO'' end as Facturada, case PAGADA when 1 then ''SI'' else ''NO'' end as Pagada, NFACTURA as Factura, id_tipodocto'
        +' FROM docto_cliente'
        +' WHERE id_cliente='+ID.caption+' and ID_TIPODOCTO in (2,5,8,11) and pagada <> 1;';   // documentos tipo factura

    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;

    LLenaGrid(sg_docs,ModuloBD.qSS_Q1,[-1,70,70,70,-1,80,0,0],[0,1,2]);
    lbl_docs.Caption:='Facturas';
    chk_modo.caption:='También mostrar Pagadas';
    btn_accion.Caption:='Pagar Facturas Seleccionadas';
    btn_cambio.Caption:='Listar Guías';

    for i:=1 to sg_docs.rowcount-1 do
      sg_docs.RowColor[i]:=clwhite;
      sg_docs.Cells[6,i]:='clwhite';
    end;

  gb_guias.Visible:=True;
  OcultarPanel(pnl_clientes);

end;

procedure TfrmFacturaGuias.chk_modoClick(Sender: TObject);
begin
  if lbl_docs.caption='Guías' then
    btn_muestra_guiasClick(sender);

  if lbl_docs.caption='Facturas' then
    btn_muestra_FacturasClick(sender);
end;

procedure TfrmFacturaGuias.btn_cambioClick(Sender: TObject);
begin
  If lbl_docs.Caption='Facturas' then
    btn_muestra_guiasclick(sender)
  else If lbl_docs.Caption='Guías' then
    btn_muestra_facturasClick(sender);
end;

procedure TfrmFacturaGuias.btn_salirClick(Sender: TObject);
begin
  close;
end;

procedure TfrmFacturaGuias.Button2Click(Sender: TObject);
var
 i:integer;
begin

  for I :=1 to sg_facturar.RowCount-1 do
    begin
      sg_facturar.Rows[i].Clear;
    end;


  OcultarPanel(pnl_Factura);
  btn_muestra_guiasClick(sender);

      if chk_modo.checked then
      s:=' SELECT DC.ID_MESA as Cuenta, DC.NDOCTO as ''NºGuía'', DC.MONTO as Monto, DC.FECHA as Fecha, '
        +' case DC.FACTURADA when 1 then ''SI'' else ''NO'' end as Facturada, '
        +' case DC.PAGADA when 1 then ''SI'' else ''NO'' end as Pagada, DC.NFACTURA as Factura, DC.id_tipodocto '
        +' FROM docto_cliente DC, tipo_docto TD '
        +' WHERE DC.id_cliente='+ID.caption+' and DC.id_tipodocto = TD.id_tipodocto and TD.factor = 3 and DC.estado = ''V'''
    else
      s:=' SELECT DC.ID_MESA as Cuenta, DC.NDOCTO as ''NºGuía'', DC.MONTO as Monto, DC.FECHA as Fecha, '
        +' case DC.FACTURADA when 1 then ''SI'' else ''NO'' end as Facturada, '
        +' case DC.PAGADA when 1 then ''SI'' else ''NO'' end as Pagada, DC.NFACTURA as Factura, '
        +' DC.id_tipodocto FROM docto_cliente DC, tipo_docto TD '
        +' WHERE DC.id_cliente='+ID.caption+' and DC.id_tipodocto = TD.id_tipodocto and DC.facturada <> 1 '
        +' and TD.factor = 3 and DC.estado = ''V'''; //Factor 3:Guias; Estado "V":Boletas Validas

    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;

    LLenaGrid(sg_docs,ModuloBD.qSS_Q1,[70,70,70,70,70,-1,70,-1],[0,1,2]);
end;

procedure TfrmFacturaGuias.btn_facturarClick(Sender: TObject);
var i, respuesta, code:integer;
    s,id_operador, id_centroingreso:string;
    rollback:boolean;
    id_turno,productotmp,montotmp:integer;
    nneto:real;
    id_tipodocto,PtrCuenta:integer;

  IdLocal,IdCliente,TipoDocto,PeriodoAtencion:string;
  RutLocal,NombreLocal,TDocto,NombreSucursal,GiroLocal:string;
  RutPrinter,DVPrinter,RutCLPrinter,DvCLPrinter,NombreCLPrinter,docu:string;
  DireccionLocal,ComunaLocal,CiudadLocal,Iva,InfoReceptor,TotalBoletaElectronica,NumeroBoletaElectronica,IdLocalSII:string;

  {Variables Boleta Electronica}
//  obj:IDteControlDll1;
  pStrTed, pTmstp, pCodigo, pMensaje:widestring;
  pFolio:integer;
  {-}

label fin , update_numero;
begin
  FrmBolElectronica.Txt_Total.Text:=lbl_total.Caption;
  if USA_FACTURA_ELECTRONICA then begin
      if trim(txt_nfactura.text) = '' then begin
          showmessage('FALTA NÚMERO DE FACTURA');
          txt_nfactura.setfocus;
          exit;
      end;
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.sql.clear;
      ModuloBD.qSS_Q1.sql.add('select * from docto_cliente where ndocto = ''E-'+txt_nfactura.text+''' and id_tipodocto in (2,5,8)');
      ModuloBD.qSS_Q1.Open;
      If not ModuloBD.qSS_Q1.eof then begin
          showmessage('YA EXISTE UNA FACTURA CON ESE NUMERO');
          txt_nfactura.setfocus;
          exit;
      end;

      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add('begin');
      ModuloBD.qSS_Q1.execsql;
      rollback:=false;
      respuesta:= application.MessageBox(pchar('¿ CONFIRMA IMPRIMIR LA FACTURA Nº '+txt_nfactura.text+' ?'),'',MB_YESNO);
      if respuesta = IDNO then begin
          rollback:=true;
          goto fin;
      end;

      s:='SELECT id_operador, id_centroingreso from operador where login = '''+mainform.login+'''';
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      ModuloBD.qSS_Q1.open;
      If not ModuloBD.qSS_Q1.eof then begin
          id_operador:=ModuloBD.qSS_Q1.fieldbyname('id_operador').asstring;
          id_centroingreso:=ModuloBD.qSS_Q1.fieldbyname('id_centroingreso').asstring;
      end
      else begin
              id_operador:='1';
              id_centroingreso:='1';
      end;

      //--- mesa ------------------
      id_mesa:='';
      s:='SELECT max(id_mesa)+1 as proximo FROM mesa';
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      FrmBolElectronica.Txt_TipoDocto.Text:='33';
      try
         ModuloBD.qSS_Q1.open;
         if not ModuloBD.qSS_Q1.eof then begin
            id_mesa:=ModuloBD.qSS_Q1.fieldbyname('proximo').asstring;
        end;
        if trim(id_mesa)='' then begin
            s:='SELECT max(id_mesa)+1 as proximo FROM mesahist';
            ModuloBD.qSS_Q1.Close;
            ModuloBD.qSS_Q1.SQL.clear;
            ModuloBD.qSS_Q1.sql.add(s);
            try
              ModuloBD.qSS_Q1.open;
              if not ModuloBD.qSS_Q1.eof then begin
                  id_mesa:=ModuloBD.qSS_Q1.fieldbyname('proximo').asstring;
              end;
            except
                showmessage('PROBLEMA AL BUSCAR EL PROXIMO ID DE MESA');
                rollback:=true;
            end;
        end;
        if trim(id_mesa)='' then
            id_mesa:='1';
      except
          showmessage('PROBLEMA AL BUSCAR EL PROXIMO ID DE MESA');
          rollback:=true;
      end;
      FrmBolElectronica.Txt_IdMesa.Text:=id_mesa;

      if rollback then goto fin;

      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(' INSERT INTO mesa (ID_MESA, CREADOR, ABIERTA, CERRADA, NUMERO, INVITADOS, CONSUMO, DESCUENTO, PROPINA, TIPO_DOCTO, NDOC, ESTADO, ID_CLIENTE, ID_TIPOVENTA, TDOCTO, ID_CENTROINGRESO, ctaImpresa) VALUES ('
                    +' '+id_mesa+','
                    +' '+id_operador+','
                    +''''+TimeTostr(now) + ''','
                    +''''+TimeTostr(now) + ''','
                    + '''0'','
                    + '''0'','
                    + '''0'','
                    + '''0'','
                    + '''0'','
                    + '''FACTURA VENTA Nº '+txt_nfactura.text+''','
                    + ''''+txt_nfactura.text+''','
                    + '''A'','
                    + ''''+id.caption+''','
                    + '''1'','
                    + '''' + stringreplace(lbl_total.caption,',','',[rfReplaceall]) + ''','
                    + ''''+id_centroingreso+''','
                    + '''0'')');
      try
        ModuloBD.qSS_Q1.execsql;
      except
          showmessage('PROBLEMA AL GRABAR EL ENCABEZADO DE FACTURA');
          rollback:=true;
      end;

      if rollback then goto fin;

      productotmp:=1;
      for i:=1 to sg_facturar.RowCount-1 do begin
          If (trim(sg_facturar.cells[0,i])<> '') then begin
              //cambio en el calculo del neto para grabar detalle de factura con guis by david rojo 01-04-2016
              ModuloBD.qSS_Q1.Close;
              ModuloBD.qSS_Q1.sql.clear;
              s:='INSERT INTO detalle_docto_cliente (ID_MESA, ID_TIPODOCTO, NDOC, DESC_PROD, PRECIOUNIT, CANTIDAD)VALUES ('
                    +' '+id_mesa+','
                    +' 2,'
                    + txt_nfactura.text + ','
                    + ''''+sg_facturar.Cells[2,i]+''','
                    + ''+sg_facturar.Cells[3,i]+','
                    + '1)';
              ModuloBD.qSS_Q1.sql.add(s);

              ModuloBD.qSS_Q2.Close;
              ModuloBD.qSS_Q2.sql.clear;
              // inserto detalle venta electronica
              s:='INSERT INTO venta_docto_electronico (ID_MESA, descripcion,preciounit,id_producto,cantidad,vuelta)VALUES ('
                     +' '+id_mesa+','
                     + ''''+sg_facturar.Cells[2,i]+''','
                     + ''+sg_facturar.Cells[3,i]+','
                     + ''+inttostr(productotmp)+','
                     + '1,'
                     +''+inttostr(vueltas)+')';
              ModuloBD.qSS_Q2.sql.add(s);
              productotmp:=productotmp+1;

              try
                ModuloBD.qSS_Q1.execsql;
                ModuloBD.qSS_Q2.execsql;
              except
                  showmessage('PROBLEMA AL GRABAR EL DETALLE DE FACTURA');
                  rollback:=true;
              end;
              if rollback then goto fin;
          end;
      end;

      if rollback then goto fin;

      id_turno:=FnSelectTurno;
      LogTransaccion(StrToInt(id_operador),25,'Crea Factura nº '+txt_nfactura.text+' con guías de venta.',StrToInt(id_mesa),0,id_turno);

      update_numero:
      id_cliente:=id.Caption;

      for i:=1 to sg_facturar.rowcount-1 do begin
          If (trim(sg_facturar.cells[0,i])<> '') then begin
              s:='UPDATE docto_cliente SET facturada=1, nfactura='''+txt_nfactura.text+'''  WHERE id_cliente='+id.Caption+' '
                    +' and id_mesa='+sg_facturar.cells[0,i]+' and ndocto='''+sg_facturar.cells[1,i]+''' and id_tipodocto='''+id_docto_gu+'''';
              ModuloBD.qSS_Q1.Close;
              ModuloBD.qSS_Q1.SQL.clear;
              ModuloBD.qSS_Q1.sql.add(s);
              try
                  ModuloBD.qSS_Q1.execsql;
              except
                  showmessage('Problema al facturar. Guía '+sg_facturar.cells[1,i]);
                  rollback:=true;
              end;
              if rollback then goto fin;
          end;
      end;
      if rollback then goto fin;

      s:='UPDATE docto_cliente SET '
            +' ndocto=''E-'+txt_nfactura.text+'''  '
            +' WHERE '
            +' id_mesa='+id_mesa;
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      try
          ModuloBD.qSS_Q1.execsql;
      except
          showmessage('Problema al actualizar encabezado');
          rollback:=true;
      end;

      if rollback then goto fin;

      s:='UPDATE detalle_docto_cliente SET '
            +' ndoc='''+txt_nfactura.text+'''  '
            +' WHERE '
            +' id_mesa='+id_mesa;
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      try
          ModuloBD.qSS_Q1.execsql;
      except
          showmessage('Problema al actualizar detalle de factura.');
          rollback:=true;
      end;
      if rollback then goto fin;

      s:='delete from docto_cliente where id_mesa= ' + id_mesa;
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      try
          ModuloBD.qSS_Q1.execsql;
      except
          showmessage('Problema al limpiar documento.');
          rollback:=true;
      end;
      if rollback then goto fin;

      docu:=lbl_total.Caption;
      if pos('$',docu)<>0 then begin
           docu:=Stringreplace(docu,'$','',[rfReplaceall]);
           docu:=Stringreplace(docu,'.','',[]);
      end
      else begin
             docu:=Stringreplace(lbl_total.caption,',','',[rfReplaceall]);
      end;

      s:='update mesa set tipo_docto=''FACTURA VENTA Nº '+txt_nfactura.text+''',tdocto='''+docu+''', ndoc="'+txt_nfactura.text+''' where id_mesa= ' + id_mesa;
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      try
          ModuloBD.qSS_Q1.execsql;
      except
          showmessage('Problema al limpiar documento.');
          rollback:=true;
      end;
      if rollback then goto fin;

      respuesta:=IDNO;
      While respuesta = IDNO do begin
         // application.ProcessMessages;
          ImprimeDocto(StrToInt(id.caption),2,StrToInt(txt_nfactura.text),30,0,StrToInt(Id_mesa),0,0,'Impresion de factura Venta '+txt_nfactura.text);
          //application.ProcessMessages;
          generoarchivo;
          if FACTURADOR_ELECTRONICO = 1 then
              ImprimeDoctoElectronico(id_mesa,DoctoElectronico,id_cliente,Vueltas,Folio);

          if FACTURADOR_ELECTRONICO = 2 then begin
               s:='UPDATE doctos_electronicos SET numero=numero+1 where upper(nombre_caja)='''+UpperCase(PC_NAME)+''' '
                    +'and upper(nombre)=''FACTURA''';
               PQueryADO(ModuloBD.qSS3,s,'e','');
          end;

          respuesta:= application.MessageBox(pchar('¿SE IMPRIMIÓ BIEN LA FACTURA?'+#13#13+'Presione "NO" para imprimirla denuevo. '+#13+'Presione "CANCEL" para cancelar.'),'',MB_YESNOCANCEL);
          if respuesta=IDNO then begin
              code:=1;
              While code <> 0 do begin
                  s:=inputbox('','INGRESE NUEVO CORRELATIVO DE FACTURA:',txt_nfactura.text);
                  val(s,i,code);

                  if code=0 then begin
                      txt_nfactura.text:=s;
                      ModuloBD.qSS_Q1.Close;
                      ModuloBD.qSS_Q1.sql.clear;
                      ModuloBD.qSS_Q1.sql.add('select * from docto_cliente where ndocto = '''+txt_nfactura.text+''' and id_tipodocto in (2,5,8)');
                      ModuloBD.qSS_Q1.Open;
                      If not ModuloBD.qSS_Q1.eof then begin
                          respuesta:= application.MessageBox(pchar('YA EXISTE ESA FACTURA EN SISTEMA.'+#13#13+'¿ INTENTAR CON OTRO NÚMERO ?'),'',MB_YESNO);
                          if respuesta = IDYES then
                              code:=1;

                          if respuesta = IDNO then begin
                              respuesta:=IDCANCEL;
                              rollback:=true;
                          end;
                      end
                      else
                          goto update_numero;
                  end;
              end;
          end;
      end;
      if respuesta=IDCANCEL then
          rollback:=true;
      fin:
      If rollback then begin
          ModuloBD.qSS_Q1.Close;
          ModuloBD.qSS_Q1.SQL.clear;
          ModuloBD.qSS_Q1.sql.add('rollback');
          ModuloBD.qSS_Q1.execsql;
      end
      else begin
              ModuloBD.qSS_Q1.Close;
              ModuloBD.qSS_Q1.SQL.clear;
              ModuloBD.qSS_Q1.sql.add('commit');
              ModuloBD.qSS_Q1.execsql;
              showmessage('DATOS GUARDADOS');
              btn_facturar.Enabled:=false;
              IMPRIMEDATOS:=False;

              s:='UPDATE docto_cliente SET '
                      +' ndocto=''E-'+txt_nfactura.text+'''  '
                      +' WHERE '
                      +' id_mesa='+id_mesa;
              ModuloBD.qSS_Q1.Close;
              ModuloBD.qSS_Q1.SQL.clear;
              ModuloBD.qSS_Q1.sql.add(s);
              ModuloBD.qSS_Q1.execsql;
      end;
  end  //TERMINO LA FACTURACION ELECTRONICA
  else begin
  {
      codigo desordenado
      pendienete ordenar
      09/12/2016
  }
  if trim(txt_nfactura.text) = '' then begin
    showmessage('FALTA NÚMERO DE FACTURA');
    txt_nfactura.setfocus;
    exit;
  end;

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add('select * from docto_cliente where ndocto = '''+txt_nfactura.text+''' and id_tipodocto in (2,5,8)');
  ModuloBD.qSS_Q1.Open;

  If not ModuloBD.qSS_Q1.eof then begin
    showmessage('YA EXISTE UNA FACTURA CON ESE NUMERO');
    txt_nfactura.setfocus;
    exit;
  end;

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add('begin');
  ModuloBD.qSS_Q1.execsql;
  rollback:=false;
  respuesta:= application.MessageBox(pchar('¿ CONFIRMA IMPRIMIR LA FACTURA Nº '+txt_nfactura.text+' ?'),'',MB_YESNO);
  if respuesta = IDNO then begin
    rollback:=true;
    goto fin;
  end;

  s:='SELECT id_operador, id_centroingreso from operador where login = '''+mainform.login+'''';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;

  If not ModuloBD.qSS_Q1.eof then begin
    id_operador:=ModuloBD.qSS_Q1.fieldbyname('id_operador').asstring;
    id_centroingreso:=ModuloBD.qSS_Q1.fieldbyname('id_centroingreso').asstring;
  end else begin
    id_operador:='1';
    id_centroingreso:='1';
  end;

  //--- mesa ------------------
  id_mesa:='';
  s:='SELECT max(id_mesa)+1 as proximo FROM mesa';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);

  try
    ModuloBD.qSS_Q1.open;
    if not ModuloBD.qSS_Q1.eof then begin
      id_mesa:=ModuloBD.qSS_Q1.fieldbyname('proximo').asstring;
    end;
    if trim(id_mesa)='' then begin
      s:='SELECT max(id_mesa)+1 as proximo FROM mesahist';
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      try
        ModuloBD.qSS_Q1.open;
        if not ModuloBD.qSS_Q1.eof then begin
          id_mesa:=ModuloBD.qSS_Q1.fieldbyname('proximo').asstring;
        end;
      except
        showmessage('PROBLEMA AL BUSCAR EL PROXIMO ID DE MESA');
        rollback:=true;
      end;
    end;
    if trim(id_mesa)='' then
      id_mesa:='1';
  except
    showmessage('PROBLEMA AL BUSCAR EL PROXIMO ID DE MESA');
    rollback:=true;
  end;

  if rollback then goto fin;

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(' INSERT INTO mesa (ID_MESA, CREADOR, ABIERTA, CERRADA, NUMERO, INVITADOS, CONSUMO, DESCUENTO, '
  +'PROPINA, TIPO_DOCTO, NDOC, ESTADO, ID_CLIENTE, ID_TIPOVENTA, TDOCTO, ID_CENTROINGRESO, ctaImpresa) VALUES ('
            +' '+id_mesa+','
            +' '+id_operador+','
            +''''+TimeTostr(now) + ''','
            +''''+TimeTostr(now) + ''','
            + '''0'','
            + '''0'','
            + '''0'','
            + '''0'','
            + '''0'','
            + '''FACTURA VENTA Nº '+txt_nfactura.text+''','
            + ''''+txt_nfactura.text+''','
            + '''A'','
            + ''''+id.caption+''','
            + '''1'','
            + '''' + stringreplace(lbl_total.caption,',','',[rfReplaceall]) + ''','
            + ''''+id_centroingreso+''','
            + '''0'')');
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('PROBLEMA AL GRABAR EL ENCABEZADO DE FACTURA');
    rollback:=true;
  end;


    if rollback then goto fin;

    productotmp:=1;
  for i:=1 to sg_facturar.RowCount-1 do begin

    If (trim(sg_facturar.cells[0,i])<> '') then begin
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.sql.clear;
      s:='INSERT INTO detalle_docto_cliente (ID_MESA, ID_TIPODOCTO, NDOC, DESC_PROD, PRECIOUNIT, CANTIDAD)VALUES ('
        +' '+id_mesa+','
        +' 2,'
        + txt_nfactura.text + ','
        + ''''+sg_facturar.Cells[2,i]+''','
        + ''+sg_facturar.Cells[3,i]+','
        + '1)';
      ModuloBD.qSS_Q1.sql.add(s);

      ModuloBD.qSS_Q2.Close;
      ModuloBD.qSS_Q2.sql.clear;

      try
        ModuloBD.qSS_Q1.execsql;
      except
        showmessage('PROBLEMA AL GRABAR EL DETALLE DE FACTURA');
        rollback:=true;
      end;
      if rollback then goto fin;
    end;
  end;
  if rollback then goto fin;

  id_turno:=FnSelectTurno;
  LogTransaccion(StrToInt(id_operador),25,'Crea Factura nº '+txt_nfactura.text+' con guías de venta.',StrToInt(id_mesa),0,id_turno);

  for i:=1 to sg_facturar.rowcount-1 do begin
    If (trim(sg_facturar.cells[0,i])<> '') then begin
      s:='UPDATE docto_cliente SET facturada=1, nfactura='''+txt_nfactura.text+'''  WHERE id_cliente='+id.Caption+' and id_mesa='+sg_facturar.cells[0,i]+' and ndocto='+sg_facturar.cells[1,i]+' and id_tipodocto='+sg_facturar.cells[6,i];
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      try
        ModuloBD.qSS_Q1.execsql;
      except
        showmessage('Problema al facturar. Guía '+sg_facturar.cells[1,i]);
        rollback:=true;
      end;
      if rollback then goto fin;
    end;
  end;

 if rollback then goto fin;
  s:='UPDATE docto_cliente SET '
  +' ndocto='''+txt_nfactura.text+'''  '
  +' WHERE '
  +' id_mesa='+id_mesa;

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('Problema al actualizar encabezado');
    rollback:=true;
  end;

  if rollback then goto fin;

  s:='UPDATE detalle_docto_cliente SET '
  +' ndoc='''+txt_nfactura.text+'''  '
  +' WHERE '
  +' id_mesa='+id_mesa;

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('Problema al actualizar detalle de factura.');
    rollback:=true;
  end;

  if rollback then goto fin;

  s:='delete from docto_cliente where id_mesa= ' + id_mesa;
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('Problema al limpiar documento.');
    rollback:=true;
  end;

  if rollback then goto fin;

  s:='update mesa set tipo_docto=''FACTURA VENTA Nº '+txt_nfactura.text+''', ndoc='''+txt_nfactura.text+''' where id_mesa= ' + id_mesa;
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('Problema al limpiar documento.');
    rollback:=true;
  end;

  if rollback then goto fin;

  respuesta:=IDNO;

  While respuesta = IDNO do begin
    //application.ProcessMessages;
    ImprimeDocto(StrToInt(id.caption),2,StrToInt(txt_nfactura.text),30,0,StrToInt(Id_mesa),0,0,'Impresion de factura Venta '+txt_nfactura.text);
   // application.ProcessMessages;

    respuesta:= application.MessageBox(pchar('¿SE IMPRIMIÓ BIEN LA FACTURA?'+#13#13+'Presione "NO" para imprimirla denuevo. '+#13+'Presione "CANCEL" para cancelar.'),'',MB_YESNOCANCEL);
    if respuesta=IDNO then begin
      code:=1;
      While code <> 0 do begin
        s:=inputbox('','INGRESE NUEVO CORRELATIVO DE FACTURA:',txt_nfactura.text);
        val(s,i,code);

        if code=0 then begin
          txt_nfactura.text:=s;

          ModuloBD.qSS_Q1.Close;
          ModuloBD.qSS_Q1.sql.clear;
          ModuloBD.qSS_Q1.sql.add('select * from docto_cliente where ndocto = '''+txt_nfactura.text+''' and id_tipodocto in (2,5,8)');
          ModuloBD.qSS_Q1.Open;

          If not ModuloBD.qSS_Q1.eof then begin
            respuesta:= application.MessageBox(pchar('YA EXISTE ESA FACTURA EN SISTEMA.'+#13#13+'¿ INTENTAR CON OTRO NÚMERO ?'),'',MB_YESNO);
            if respuesta = IDYES then
              code:=1;
            if respuesta = IDNO then begin
              respuesta:=IDCANCEL;
              rollback:=true;
            end;
          end else
            goto update_numero;
        end;
      end;

    end;
  end;

  if respuesta=IDCANCEL then
    rollback:=true;

  If rollback then begin
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add('rollback');
    ModuloBD.qSS_Q1.execsql;
  end else begin

    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add('commit');
    ModuloBD.qSS_Q1.execsql;
    showmessage('DATOS GUARDADOS');
    btn_facturar.Enabled:=false;
    IMPRIMEDATOS:=False;
  end;
 end;
end;

procedure TfrmFacturaGuias.txt_buscaChange(Sender: TObject);
begin
  btn_buscaClick(Sender);
end;
end.

