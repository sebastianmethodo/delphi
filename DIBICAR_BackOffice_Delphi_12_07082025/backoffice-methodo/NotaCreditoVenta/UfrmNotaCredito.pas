unit UfrmNotaCredito;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, DB, DBTables, Shared, Printers,
  UFrmBolElectronica, IdSSLOpenSSL, IdHTTP, StrUtils,
  jpeg;

type
  TFrmNotaCredito = class(TForm)
    pnl_NC_Docto: TPanel;
    Label11: TLabel;
    Label1: TLabel;
    Txt_Fecha: TEdit;
    Label10: TLabel;
    txtcuenta: TEdit;
    Label2: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    txtnombre: TEdit;
    txtdireccion: TEdit;
    txtcomuna: TEdit;
    txtciudad: TEdit;
    txtgiro: TEdit;
    txtfpago: TEdit;
    txtmotivo: TEdit;
    Label3: TLabel;
    txtrut: TEdit;
    txtdv: TEdit;
    btnaceptar: TButton;
    btncancelar: TButton;
    Label12: TLabel;
    Txt_NDocto: TEdit;
    Label13: TLabel;
    Txt_TipoDocto: TEdit;
    qAnulaDoctoElectronico: TQuery;
    Txt_EsDoctoElectronico: TEdit;
    Txt_IdTipoDocto: TEdit;
    Txt_NMesa: TEdit;
    Label14: TLabel;
    Txt_NombreOperador: TEdit;
    Txt_IdOperador: TEdit;
    Txt_TotalDocto: TEdit;
    qAnulaDoctoElectronico2: TQuery;
    Txt_Creador: TEdit;
    Txt_IdCentroIngreso: TEdit;
    Txt_Abierta: TEdit;
    Txt_Invitados: TEdit;
    Txt_IdCliente: TEdit;
    Txt_FolioNC: TEdit;
    Txt_IdTipoPago: TEdit;
    Txt_NumVuelta: TEdit;
    Image1: TImage;
    Txt_EsDely: TEdit;
    Txt_CIngresoPos: TEdit;
    Q1_CLUB_NAVAL: TQuery;

    procedure txtrutExit(Sender: TObject);
    procedure txtcuentaKeyPress(Sender: TObject; var Key: Char);
    procedure btncancelarClick(Sender: TObject);
    procedure txtcuentaExit(Sender: TObject);
    procedure btnaceptarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GeneraNotaCreditoElectronica(Folio, Id_Mesa, Vuelta: integer);
    procedure ImprimeNCElectronica(Id_Mesa, TipoAnulacion: string;
      Folio, Vuelta: integer);
    procedure ImprimeHeadNC(Folio: integer; Anulacion: string);
  private
    { Private declarations }
    rut: string;
  public
    { Public declarations }
  end;

var
  FrmNotaCredito: TFrmNotaCredito;

implementation

uses DmBD, UFrmRegistra, DecGral, UFrmAcepta, MAIN;

{$R *.dfm}

var
  SubTotal: real;
  DiaFiscal: String;
  FOLIO_AUTOMATICO: integer;
  PrintType, Printidx, PrintHeight: integer;

Const
  // TIPO DE IMPRESORA
  TMT88II = 1;
  TMU200D = 2;
  IBM4610 = 3;
  PTRSTD = 4;
  SAMSUMG = 5;
  SAMSUNG = 6;
  SRP270 = 7;
  SRP270C = 8;
  SRP270C2 = 9;
  SAMSUNG_ESP = 10;
  EPSON_SRP = 12;

function CenterString(aStr: String; Len: integer): String;
var
  posStr: integer;
begin
  if Length(aStr) > Len then
    Result := Copy(aStr, 1, Len)
  else
  begin
    posStr := (Len - Length(aStr)) div 2;
    Result := Format('%*s', [Len, aStr + Format('%-*s', [posStr, ''])]);
  end;
end;

function Devuelve(rut: string): string;
var
  largo_rut, cantidad_ceros: integer;
  rut_c_ceros, rut_x: string;
begin
  largo_rut := Length(trim(rut));
  rut_x := rut;
  cantidad_ceros := 9 - largo_rut;
  Case cantidad_ceros of
    9:
      rut_x := '000000000';
    8:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00000000' + rut_c_ceros;
      end;
    7:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0000000' + rut_c_ceros;
      end;
    6:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '000000' + rut_c_ceros;
      end;
    5:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00000' + rut_c_ceros;
      end;
    4:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0000' + rut_c_ceros;
      end;
    3:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '000' + rut_c_ceros;
      end;
    2:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00' + rut_c_ceros;
      end;
    1:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0' + rut_c_ceros;
      end;
  end;
  Devuelve := trim(rut_x);
end;

function Calcula_digito(rut: string): string;
var
  suma, c, resto, digito, i: integer;
  caracter, valor_digito: string;

begin
  suma := 0;
  c := 4;
  for i := 1 to 9 do
  begin
    caracter := Copy(trim(rut), i, 1);
    suma := (strtoint(caracter) * c) + suma;
    if c = 2 then
      c := 8;
    c := c - 1;
  end;
  resto := suma mod 11;
  digito := 11 - resto;
  if digito = 10 then
    Calcula_digito := 'K'
  else if digito = 11 then
    Calcula_digito := '0'
  else
    Calcula_digito := inttostr(digito);

end;

procedure TFrmNotaCredito.ImprimeHeadNC(Folio: integer; Anulacion: string);
var
  s: string;
  RutLocal, NombreLocal, DireccionLocal, ComunaLocal, CiudadLocal,
    IdLocalSII: string;
  tmp_sizeFE: integer;
  tmp_fontFE: string;
  RUTCliente, NombreCliente, DireccionCliente, ComunaCliente, CiudadCliente,
    ActividadCliente: string;
  NombreSucursal, GiroLocal, OficinaSII: string;
  CasaMatriz, CalleCasaMatriz, CiudadCasaMatriz: string;
  ComunaCasaMatriz: string;
  Giro1, Giro2, Giro3: string;
  Cliente1, Cliente2: string;
  NameLocal1, NameLocal2: string;
  Direccion1, Direccion2: string;
  CasaMatriz1, CasaMatriz2: string;
  Vueltas: integer;
begin
  s := 'select rut,nombre,direccion,comuna,ciudad,iva,id_local_sii,actividad_economica,'
    + 'rut_docto_electronico,dv_docto_electronico,nombre_docto_electronico,' +
    'giro_docto_electronico,oficina_sii_docto_electronico,' +
    'casa_matriz_dte,calle_casa_matriz_dte,comuna_casa_matriz_dte,ciudad_casa_matriz_dte '
    + 'from conf_sistema';
  PQuery(ModuloBD.qVacia3, s, 'o', '');
  RutLocal := ModuloBD.qVacia3.FieldByName('rut').AsString;
  NombreLocal := ModuloBD.qVacia3.FieldByName
    ('nombre_docto_electronico').AsString;
  DireccionLocal := ModuloBD.qVacia3.FieldByName('direccion').AsString;
  ComunaLocal := ModuloBD.qVacia3.FieldByName('comuna').AsString;
  CiudadLocal := ModuloBD.qVacia3.FieldByName('ciudad').AsString;
  IdLocalSII := ModuloBD.qVacia3.FieldByName('id_local_sii').AsString;
  NombreSucursal := ModuloBD.qVacia3.FieldByName('nombre').AsString;
  GiroLocal := ModuloBD.qVacia3.FieldByName('giro_docto_electronico').AsString;
  OficinaSII := ModuloBD.qVacia3.FieldByName
    ('oficina_sii_docto_electronico').AsString;
  CasaMatriz := ModuloBD.qVacia3.FieldByName('casa_matriz_dte').AsString;
  CalleCasaMatriz := ModuloBD.qVacia3.FieldByName
    ('calle_casa_matriz_dte').AsString;
  CiudadCasaMatriz := ModuloBD.qVacia3.FieldByName
    ('ciudad_casa_matriz_dte').AsString;
  ComunaCasaMatriz := ModuloBD.qVacia3.FieldByName
    ('comuna_casa_matriz_dte').AsString;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [fsBold];
  Printer.Canvas.Font.Name := 'FontH1x1';

  { Dibuja rectangulo para encabezado }
  Printer.Canvas.Pen.style := psSolid;
  Printer.Canvas.Pen.Width := 3;
  Printer.Canvas.Rectangle(0, 0, 500, 150);

  Printer.Canvas.TextOut(1, 20,
    CenterString('NOTA DE CREDITO ELECTRONICA', 35));

  Printer.Canvas.TextOut(1, 50, CenterString('R.U.T.: ' + RutLocal, 50));

  Printer.Canvas.TextOut(1, 80, CenterString('Nº ' + inttostr(Folio), 60));

  Printidx := Printidx + 12;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    CenterString(OficinaSII, 60));
  Printidx := Printidx + 8;

  // Printer.canvas.font.name:=Printer.fonts[1]; {Agrando el Nombre del Local}

  Printer.Canvas.Font.Size := 12;
  Printer.Canvas.Font.style := [fsBold];
  Printer.Canvas.Font.Name := 'Calibri';

  if Length(NombreLocal) > 31 then
  begin
    NameLocal1 := Copy(NombreLocal, 1, 31);
    NameLocal2 := Copy(NombreLocal, 32, 31);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, NameLocal1);
    Printidx := Printidx + 3;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, NameLocal2);
    Printidx := Printidx + 5;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, NombreLocal);
    Printidx := Printidx + 5;
  end;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  CasaMatriz := 'Casa Matriz:' + CasaMatriz;
  if Length(CasaMatriz) > 54 then
  begin
    CasaMatriz1 := Copy(CasaMatriz, 1, 54);
    CasaMatriz2 := Copy(CasaMatriz, 55, 54);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, CasaMatriz1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, CasaMatriz2);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, CasaMatriz);
    Printidx := Printidx + 6;
  end;

  Direccion1 := CalleCasaMatriz + ', ' + ComunaCasaMatriz;
  if Length(Direccion1) > 40 then
  begin
    Direccion1 := Copy(CalleCasaMatriz + ', ' + ComunaCasaMatriz, 1, 40);
    Direccion2 := Copy(CalleCasaMatriz + ', ' + ComunaCasaMatriz, 41, 40);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Direccion1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Direccion2);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, CalleCasaMatriz + ', ' +
      ComunaCasaMatriz);
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, CiudadCasaMatriz);
  Printidx := Printidx + 6;

  if Length(GiroLocal) > 45 then
  begin
    Giro1 := Copy(GiroLocal, 1, 45);
    Giro2 := Copy(GiroLocal, 46, 45);
    Giro3 := Copy(GiroLocal, 91, 45);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Giro: ' + Giro1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Giro2);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Giro3);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Giro: ' + GiroLocal);
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Sucursal: ' + NombreSucursal);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, DireccionLocal);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, ComunaLocal);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, CiudadLocal);
  Printidx := Printidx + 8;

  if Length(NombreCliente) > 37 then
  begin
    Cliente1 := Copy(txtnombre.Text, 1, 37);
    Cliente2 := Copy(txtnombre.Text, 38, Length(NombreCliente) - 37);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight,
      'Sr(es)      : ' + Cliente1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Cliente2);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight,
      'Sr(es)      : ' + txtnombre.Text);
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'R.U.T.      : ' + txtrut.Text + '-' + txtdv.Text);
  Printidx := Printidx + 6;

  if Length(ActividadCliente) > 37 then
  begin
    Giro1 := Copy(txtgiro.Text, 1, 37);
    Giro2 := Copy(txtgiro.Text, 38, 37);
    Giro3 := Copy(txtgiro.Text, 75, 37);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Giro        : ' + Giro1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Giro2);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Giro3);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight,
      'Giro        : ' + txtgiro.Text);
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Dirección   : ' + txtdireccion.Text);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Comuna      : ' + txtcomuna.Text);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Ciudad      : ' + txtciudad.Text);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Referencia Tipo Doc.:' +
    Anulacion);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Folio       :' + Txt_NDocto.Text);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Fecha       :' + Txt_Fecha.Text);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Razón       :' + txtmotivo.Text);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'Fecha       : '+DiaFiscalBD+' Hora        : '+TimeToStr(time));
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '___________________________________________________');
  Printidx := Printidx + 6;
end;

Procedure TFrmNotaCredito.ImprimeNCElectronica(Id_Mesa, TipoAnulacion: string;
  Folio, Vuelta: integer);
var
  s: string;
  PtrCuenta: integer;
  FactorIva, PrecioNeto, PrecioBruto, TotalIva, TotalNeto, TotalDocto: real;
  SumaCantidades, TotalSinDescto: real;
  vfmtstr, vfmtdsc, vfmtstotal, gnombre, vfmtstrSinPrecio, vfmCstr: string;
  Prod_Entra, Prod_Sale, LineaPrintCambio, vfmtstrCambio: string;
  DiferenciaMenuChino, TotalBoleta, SumaDif, SubTotalBoleta: real;
  tmp_size: integer;
  tmp_font, vfmtpago, vfmCstr1, vfmCstr2, vfmtstr1, vfmtstr2, vfmCstr3,
    vfmtstr3: string;
  Cantidad, Precio, Consumo, Descto, ValorPagado, Vuelto, DesctoReal,
    DesctoNeto: real;
  Descripcion, CaptionDescto, vfmtsbt, vfmttotal: String;
  EnPalabra, Blancos, desc: string;
  EnPalabra1, EnPalabra2, EnPalabra3: string;
  HayExentos: Boolean;
  TotalExentos: real;
  Vueltas: integer;
  PCTADEFAULT: Boolean;
  ADevice, ADriver, APort: array [0 .. 255] of Char;
  DevMode: THandle;
  PtrDevMode: PDevMode;
  PaperWidth, PaperLength, PaperSize: integer;
begin
  FormatSettings.CurrencyString := '$';
  FormatSettings.THOUSANDSEPARATOR := '.';
  FormatSettings.CurrencyFormat := 2;
  FormatSettings.CurrencyDecimals := 0;
  FormatSettings.NegCurrFormat := 12;

  Printidx := 0;
  PrintHeight := 10;

  if (Printer.printing) then
    exit;

  PtrCuenta := LocalPrintIdx('FACTURACION');

  if (PtrCuenta <> -100) then
    Printer.printerindex := PtrCuenta
  else If PCTADEFAULT then
    Printer.printerindex := -1
  else
    exit;

  {
    Rutina Para Imprimir los documentos electrónicos
    ocupando una impresora que no este predertminada
    26/04/2017
    By A.N.
  }
  PaperWidth := 90000;
  PaperLength := 90000;
  PaperSize := 90000;

  Printer.GetPrinter(ADevice, ADriver, APort, DevMode);
  if DevMode <> 0 then
  begin
    PtrDevMode := GlobalLock(DevMode);
    with PtrDevMode^ do
    begin
      strcopy(dmDevicename, ADevice);
      dmFields := dmFields or DM_PAPERWIDTH or DM_PAPERLENGTH or DM_PAPERSIZE;
      dmPaperWidth := PaperWidth;
      dmPaperLength := PaperLength;
      dmPaperSize := PaperSize;
    end;
    GlobalUnlock(DevMode);
    Printer.printerindex := PtrCuenta;
  end;

  s := 'select tipo from Impresora where UPPER(nombre)="FACTURACION"';
  PQuery(ModuloBD.qVacia, s, 'o', '');
  PrintType := ModuloBD.qVacia.FieldByName('Tipo').asInteger;

  Case PrintType of
    TMT88II:
      begin
        vfmtstr := '%3.2f %-23.23s%12m';
        vfmtdsc := '     %-23.23s%12m';
        vfmtstotal := '     %-23.23s%12m';
        vfmtstrCambio := '%3.2f %-23.23s';
        vfmtstrSinPrecio := '%3.2f %-23.23s';
      end;
    TMU200D:
      begin
        PrintHeight := 10;
        vfmtstr := '%3.2f %-13.13s%12m';
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrCambio := '%3.2f %-13.13s';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
      end;
    PTRSTD:
      begin
        PrintHeight := 20;
        vfmtstr := '%3.2f %-13.13s%12m';
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrCambio := '%3.2f %-13.13s';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
      end;
    SAMSUMG:
      begin
        PrintHeight := 20;
        Printer.Canvas.Font.Name := '13.3 cpi';
        vfmtstr := '%3.2f %-13.13s%12m';
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrCambio := '%3.2f %-13.13s';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
      end;
    SAMSUNG:
      begin
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-28s%7m';
        vfmtdsc := '     %-28s%7m';
        vfmtstotal := '     %-7.7s%7m';
        vfmtstrCambio := '%3.2f %-28s';
        vfmtstrSinPrecio := '%3.2f %-28s';
      end;
    SRP270:
      begin
        PrintHeight := 12;
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-23.23s%10m';
        vfmtstr1 := '           %3.2f   x%10m';
        vfmtstr2 := '%-28s %10m';
        vfmtstr3 := '%-20s %3.2f x%9m %15m';
        vfmCstr := '%-5s %-24s %-10s';
        vfmCstr1 := '           %-10s %-15s';
        vfmCstr2 := '%-30s %-15s';
        vfmCstr3 := '%-18s %-9s %-9s %-10s';
        vfmtpago := '%-29s%-10m';
        vfmtstrCambio := '%3.2f %-23.23s';
        vfmtstrSinPrecio := '%3.2f %-23.23s';
        // vfmtsbt:='%-15s%10m';
        vfmtsbt := '%-40s%10m';
        vfmttotal := '%-15s%10m';
      end;
    SRP270C2:
      begin
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-16.13s%10m';
        vfmtdsc := '     %-16.13s%10m';
        vfmtstotal := '     %-16.13s%10m';
        vfmtstrCambio := '%3.2f %-16.13s';
        vfmtstrSinPrecio := '%3.2f %-16.13s';
      end;
    SAMSUNG_ESP:
      begin
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-21s%7m'; // estaba en 21
        vfmtdsc := '     %-21s%7m'; // estaba en 21
        vfmtstotal := '     %-7.7s%7m';
        vfmtstrCambio := '%3.2f %-21s';
        vfmtstrSinPrecio := '%3.2f %-21s';
      end;
    EPSON_SRP:
      begin
        PrintHeight := 10;
        vfmtstr := '%3.2f %-13.13s%12m';
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrCambio := '%3.2f %-13.13s';
        vfmtstrSinPrecio := '%3.2f %13.13s';
      end;
  else
    begin
      PrintHeight := PrintType;
      vfmtstr := '%3.2f %-23.23s%10m';
      vfmtdsc := '     %-23.23s%10m';
      vfmtstotal := '     %-23.23s%10m';
      vfmtstrCambio := '%3.2f %-23.23s';
      vfmtstrSinPrecio := '%3.2f %-23.23s';
    end;
  end;

  Printer.BeginDoc;
  Printidx := Printidx + 1;

  ImprimeHeadNC(Folio, TipoAnulacion);

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    Format(vfmCstr3, ['Descripción', 'Cant.', 'Precio Unit.', 'Sub Total']));
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '___________________________________________________');
  Printidx := Printidx + 8;

  FactorIva := (gIVA / 100) + 1;

  s := 'select id_producto, preciounit, cantidad, descripcion from venta_docto_electronico_hist '
    + 'where id_mesa=' + Id_Mesa + ' and vuelta=' + inttostr(Vuelta);
  PQuery(ModuloBD.qVacia3, s, 'o', '');
  HayExentos := False;
  TotalBoleta := 0;
  TotalIva := 0;
  TotalNeto := 0;
  TotalExentos := 0;
  SumaCantidades := 0;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  while NOT(ModuloBD.qVacia3.Eof) do
  begin
    Cantidad := ModuloBD.qVacia3.FieldByName('cantidad').AsFloat;
    PrecioNeto := RoundN(ModuloBD.qVacia3.FieldByName('preciounit').AsFloat /
      FactorIva);
    PrecioBruto := ModuloBD.qVacia3.FieldByName('preciounit').AsFloat;
    Descripcion := ModuloBD.qVacia3.FieldByName('descripcion').AsString;

    s := 'select f.exenta from producto p, familia f ' +
      'where p.id_familia=f.id_familia and p.id_producto=' +
      ModuloBD.qVacia3.FieldByName('id_producto').AsString;
    PQuery(ModuloBD.qVacia4, s, 'o', '');
    if ModuloBD.qVacia4.FieldByName('exenta').AsString <> '1' then
    begin
      TotalBoleta := (Cantidad * PrecioBruto) + TotalBoleta;
      TotalNeto := (Cantidad * (ModuloBD.qVacia3.FieldByName('preciounit')
        .AsFloat / FactorIva)) + TotalNeto;
      SumaCantidades := Cantidad + SumaCantidades;
      desc := Copy(Descripcion, 1, 17);
      if PrecioNeto > 0 then
      begin
        // Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmtstr1,[Cantidad,PrecioNeto]));
        Printer.Canvas.TextOut(1, Printidx * PrintHeight,
          Format(vfmtstr3, [desc, Cantidad, PrecioNeto,
          (PrecioNeto * Cantidad)]));
        Printidx := Printidx + 6;
        // Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmtstr2,[Descripcion,(PrecioNeto*Cantidad)]));
      end;
    end
    else
    begin
      HayExentos := True;
      TotalExentos := TotalExentos + (Cantidad * PrecioBruto);
    end;

    Printidx := Printidx + 1;
    ModuloBD.qVacia3.Next;
  end;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '____________________________________________________');
  Printidx := Printidx + 8;

  { CALCULOS }
  SubTotal := TotalNeto;

  // Enviar Descuentos si es que hay
  s := 'select sum( monto ) as monto, tipo_pago from fpago_mesahist where ' +
    'id_mesa = ' + Id_Mesa + ' and monto < 0 GROUP BY tipo_pago';
  PQuery(ModuloBD.qVacia3, s, 'o', '');
  DesctoReal := 0;
  DesctoNeto := 0;
  if ModuloBD.qVacia3.FieldByName('monto').AsString <> '' then
  begin
    DesctoReal := ModuloBD.qVacia3.FieldByName('monto').AsFloat;
    DesctoNeto := ModuloBD.qVacia3.FieldByName('monto').AsFloat / FactorIva;
    CaptionDescto := ModuloBD.qVacia3.FieldByName('tipo_pago').AsString;
  end;

  TotalBoleta := TotalBoleta + DesctoReal + TotalExentos;

  TotalNeto := RoundN(SubTotal + DesctoNeto);
  TotalIva := TotalBoleta - TotalNeto;

  { Imprime Neto }
  Printer.Canvas.Font.Size := 11;
  Printer.Canvas.Font.Name := 'FontB1x1';

  SubTotal := RoundN(SubTotal);
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    Format(vfmtsbt, ['Sub-Total', SubTotal]));
  Printidx := Printidx + 6;

  if DesctoReal < 0 then
  begin
    DesctoNeto := RoundN(DesctoNeto);
    Printer.Canvas.TextOut(0, Printidx * PrintHeight,
      Format(vfmtsbt, [CaptionDescto, DesctoNeto]));
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    Format(vfmtsbt, ['NETO', TotalNeto]));
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    Format(vfmtsbt, ['EXENTO', TotalExentos]));
  Printidx := Printidx + 6;

  { Imprime IVA }
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    Format(vfmtsbt, ['IVA ' + FloatToStr(gIVA) + '%', TotalIva]));
  Printidx := Printidx + 6;

  Printer.Canvas.Font.Size := 11;
  Printer.Canvas.Font.Name := 'FontB2x1';

  TotalBoleta := TotalBoleta;

  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    Format(vfmttotal, ['TOTAL', TotalBoleta]));

  { Printer.canvas.font.Size:=tmp_size;
    Printer.canvas.font.name:=tmp_font;
    Printer.canvas.font.style:=[]; }

  Printer.Canvas.Font.Size := 9;
  Printer.Canvas.Font.Name := 'FontB1x1';
  Printer.Canvas.Font.style := [];

  Printidx := Printidx + 8;

  Blancos :=
    '                                                                                            ';
  EnPalabra := MontoPalabras(TotalBoleta) + Blancos;
  EnPalabra1 := Copy(EnPalabra, 1, 50);
  EnPalabra2 := Copy(EnPalabra, 51, 50);
  EnPalabra3 := Copy(EnPalabra, 69, 50);

  Printer.Canvas.TextOut(0, Printidx * PrintHeight, 'Son: ' + EnPalabra1);
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight, EnPalabra2);
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight, EnPalabra3);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'CANT. PRODUCTOS:' + FloatToStr(SumaCantidades));
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'OPERADOR       :' + LOGIN_USUARIO);
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'NUMERO CUENTA  :' + Id_Mesa);
  Printidx := Printidx + 6;

  Printer.Canvas.Font.Name := 'FontA1x1';

  MARGEN_TOP := Printidx * PrintHeight;
if Folio>0 then
begin
  if FACTURADOR_ELECTRONICO = 1 then
    FrmBolElectronica.Button1.Click;

  if FACTURADOR_ELECTRONICO = 2 then
    FrmAcepta.btn_imprime.Click;

  Printer.Canvas.Font.Name := 'FontA1x1';

  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printidx := Printidx + 20;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                TIMBRE ELECTRONICO SII         ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                ' + RESOLUCION_SII);
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '             Verifique documento www.sii.cl     ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                GRACIAS POR SU COMPRA!!!!       ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                     www.methodo.cl       ');
  Printer.EndDoc;
end
Else
exit;

end;

procedure TFrmNotaCredito.GeneraNotaCreditoElectronica(Folio, Id_Mesa,
  Vuelta: integer);
var
  s: String;
  LineaCeroNC, HeadNC, DiaFiscalNC: string;
  Contador: integer;
  arch: textfile;
  DoctoElectronico, NumeroNC, TipoPago: string;
  FechaVcmtoNC, LoginOpNC, InfoEmisorNC: string;
  Id_Docto, CiudadLocal, RutPrinter, DVPrinter, IvaSTR,
    ActividadEconomica: string;
  RutLocal, NombreLocal, GiroLocal, DireccionLocal, ComunaLocal,
    InfoReceptor: string;
  RutCLPrinter, DvCLPrinter, NombreCLPrinter, RutReceptor,
    NombreReceptor: string;
  GiroReceptor, TelefonoReceptor, DireccionReceptor, ComunaReceptor,
    CiudadReceptor: string;
  LineaDespuesTotal, LineaNC, LineaDetalle, NombreArchivo, LineaFinalNC: string;
  TipoDocumento, DoctoAnulado, LineaDescuento: string;

  TotalNetoNC, TotalIVANC, TotalNC, TotalDocto, IvaNC, PrecioUnitNeto,
    DesctoNotaCredito: real;
  TotalSinDescto, DesctoNetoNC, SubTotalNC: real;
  IdTipoPago: integer;

  { Facturacion ACEPTA }
  FolioAcepta: integer;
  EMailReceptor: string;
  LineaCero, LineaEmisor, LineaReceptor: string;
  LineaTransporte, LineaTotales: string;
  SeparadorItem: string;
  LineaReferencia, LineaObservacion: string;
  FinDocto, LineaAEnviar: string;
  SiteInfo: TStringList;
  httpfacturaPost, httpboleta: TIdHTTP;
  PrecioUnitSTR: string;
  IntentosEnvio: integer;
  EstaOK: Boolean;
  Ceros, TotalBoletaAcepta: string;
  LineaAdjuntosBoleta: string;
  ArchLog: textfile;
  NombreLog: String;
  html: string;
  MontoEscrito: string;
  { - }
begin

  if FACTURADOR_ELECTRONICO = 1 then
  begin
    {
      SE ELIMINA ESTE CODIGO PORQUE YA NO SE TRABAJA CON DBNET
      25/06/2019
    }
  end;

  if FACTURADOR_ELECTRONICO = 2 then
  begin
    TipoPago := '1';
    if USA_FOLIADOR_AUTOMATICO then
      LineaCero := '61||' + DiaFiscalBD + '|0|2|0|' + TipoPago + '|' +
        DiaFiscalBD + '}'
    else
      LineaCero := '61|' + inttostr(Folio) + '|' + DiaFiscalBD + '|0|2|0|' +
        TipoPago + '|' + DiaFiscalBD + '}';

    s := 'select login from operador where id_operador=' + Txt_IdOperador.Text;
    PQuery(ModuloBD.qVacia3, s, 'o', '');
    LoginOpNC := ModuloBD.qVacia3.FieldByName('login').AsString;

    s := 'select rut,nombre,direccion,comuna,ciudad,iva,id_local_sii,actividad_economica,'
      + 'rut_docto_electronico,dv_docto_electronico,nombre_docto_electronico,giro_docto_electronico from conf_sistema';
    PQuery(ModuloBD.qVacia3, s, 'o', '');
    RutLocal := ModuloBD.qVacia3.FieldByName('rut').AsString;
    RutLocal := StringReplace(RutLocal, '.', '', [rfReplaceAll]);

    { Se modifica el simbolo & por una y }
    NombreLocal := StringReplace
      (ModuloBD.qVacia3.FieldByName('nombre_docto_electronico').AsString, '&',
      'y', [rfReplaceAll, rfIgnoreCase]);
    GiroLocal := StringReplace
      (ModuloBD.qVacia3.FieldByName('giro_docto_electronico').AsString, '&',
      'y', [rfReplaceAll, rfIgnoreCase]);
    { - }

    DireccionLocal := ModuloBD.qVacia3.FieldByName('direccion').AsString;
    ComunaLocal := ModuloBD.qVacia3.FieldByName('comuna').AsString;
    CiudadLocal := ModuloBD.qVacia3.FieldByName('ciudad').AsString;
    RutPrinter := ModuloBD.qVacia3.FieldByName('rut_docto_electronico')
      .AsString;
    DVPrinter := ModuloBD.qVacia3.FieldByName('dv_docto_electronico').AsString;
    IvaSTR := Format('%12.2f', [ModuloBD.qVacia3.FieldByName('iva').AsFloat]);
    IvaNC := (ModuloBD.qVacia3.FieldByName('iva').AsFloat / 100) + 1;
    ActividadEconomica := ModuloBD.qVacia3.FieldByName
      ('actividad_economica').AsString;
    LineaEmisor := RutLocal + '|' + NombreLocal + '|' + GiroLocal + '|' +
      ActividadEconomica + '|||' + DireccionLocal + '|' + ComunaLocal + '|' +
      CiudadLocal + '||}';

    if Txt_IdCliente.Text <> '' then
    begin
      s := 'select rut, dv, nombre, actividad, telefono_casa, direccion, comuna, ciudad, '
        + 'email from clientes where id_cliente=' + Txt_IdCliente.Text;
      PQuery(ModuloBD.qVacia3, s, 'o', '');
      RutCLPrinter := ModuloBD.qVacia3.FieldByName('rut').AsString;
      DvCLPrinter := ModuloBD.qVacia3.FieldByName('dv').AsString;

      { Se modifica el simbolo & por una y }
      NombreCLPrinter := StringReplace(ModuloBD.qVacia3.FieldByName('nombre')
        .AsString, '&', 'y', [rfReplaceAll, rfIgnoreCase]);
      NombreReceptor := StringReplace(ModuloBD.qVacia3.FieldByName('nombre')
        .AsString, '&', 'y', [rfReplaceAll, rfIgnoreCase]);
      GiroReceptor := StringReplace(ModuloBD.qVacia3.FieldByName('actividad')
        .AsString, '&', 'y', [rfReplaceAll, rfIgnoreCase]);
      { - }

      RutReceptor := ModuloBD.qVacia3.FieldByName('rut').AsString + '-' +
        ModuloBD.qVacia3.FieldByName('dv').AsString;
      TelefonoReceptor := ModuloBD.qVacia3.FieldByName('telefono_casa')
        .AsString;
      DireccionReceptor := ModuloBD.qVacia3.FieldByName('direccion').AsString;
      ComunaReceptor := ModuloBD.qVacia3.FieldByName('comuna').AsString;
      CiudadReceptor := ModuloBD.qVacia3.FieldByName('ciudad').AsString;
      EMailReceptor := ModuloBD.qVacia3.FieldByName('email').AsString;
    end
    else
    begin
      RutCLPrinter := txtrut.Text;
      DvCLPrinter := txtdv.Text;
      NombreCLPrinter := txtnombre.Text;
      RutReceptor := txtrut.Text + '-' + txtdv.Text;
      NombreReceptor := txtnombre.Text;
      GiroReceptor := txtgiro.Text;
      TelefonoReceptor := '';
      DireccionReceptor := txtdireccion.Text;
      ComunaReceptor := txtcomuna.Text;
      CiudadReceptor := txtciudad.Text;
      EMailReceptor := '';
    end;

    LineaReceptor := RutCLPrinter + '-' + DvCLPrinter + '||' + NombreCLPrinter +
      '|' + GiroReceptor + '|' + EMailReceptor + '|' + DireccionReceptor + '|' +
      ComunaReceptor + '|' + CiudadReceptor + '||}';

    s := 'select id_producto, preciounit, cantidad, descripcion from venta_docto_electronico '
      + 'where id_mesa=' + inttostr(Id_Mesa) + ' and vuelta=' +
      inttostr(Vuelta);
    PQuery(ModuloBD.qVacia3, s, 'o', '');
    Contador := 1;
    LineaDetalle := '';
    TotalNetoNC := 0;
    TotalNC := 0;
    while NOT(ModuloBD.qVacia3.Eof) do
    begin
      PrecioUnitNeto := ModuloBD.qVacia3.FieldByName('preciounit')
        .AsFloat / IvaNC;
      PrecioUnitSTR := Format('%12.3f', [PrecioUnitNeto]);
      PrecioUnitNeto := StrToFloat(PrecioUnitSTR);
      if PrecioUnitNeto > 0 then
      begin
        LineaDetalle := LineaDetalle + '|' + ModuloBD.qVacia3.FieldByName
          ('descripcion').AsString + '|' + '|' + ModuloBD.qVacia3.FieldByName
          ('cantidad').AsString + '|' + '|' + FloatToStr(PrecioUnitNeto) + '|' +
          '||' + FloatToStr
          (RoundN(PrecioUnitNeto * ModuloBD.qVacia3.FieldByName('cantidad')
          .AsFloat)) + '|' + ModuloBD.qVacia3.FieldByName('id_producto')
          .AsString + '|}';

        Contador := Contador + 1;
      end;

      TotalNC := RoundN(ModuloBD.qVacia3.FieldByName('preciounit').AsFloat *
        ModuloBD.qVacia3.FieldByName('cantidad').AsFloat) + TotalNC;
      TotalNetoNC := ((ModuloBD.qVacia3.FieldByName('preciounit').AsFloat /
        IvaNC) * ModuloBD.qVacia3.FieldByName('cantidad').AsFloat) +
        TotalNetoNC;

      Contador := Contador + 1;
      ModuloBD.qVacia3.Next;
    end;

    {
      Calculos para obtener el total bruto, total neto e iva.
      ya que esta causando errores por decimales.
    }
    s := 'select monto, descuento from nota_credito_docto_electronico where id_mesa='
      + inttostr(Id_Mesa);
    PQuery(ModuloBD.qVacia3, s, 'o', '');
    DesctoNotaCredito := ModuloBD.qVacia3.FieldByName('descuento').AsFloat;
    DesctoNetoNC := 0;
    if DesctoNotaCredito < 0 then
    begin { Tiene Descuento el documento, se otiene el total completo }
      DesctoNetoNC := RoundN(DesctoNotaCredito / IvaNC);
      LineaDescuento := 'D|Descuento|$|' +
        FloatToStr(DesctoNetoNC * -1) + '|2|}';
    end
    else
      LineaDescuento := '|||||}';

    SubTotalNC := TotalNetoNC;
    TotalNC := TotalNC + DesctoNotaCredito;
    TotalNetoNC := RoundN(SubTotalNC + (DesctoNotaCredito / IvaNC));
    TotalIVANC := TotalNC - TotalNetoNC;
    MontoEscrito := MontoPalabras(TotalNC);

    LineaTotales := FloatToStr(TotalNetoNC) + '|0|' + IvaSTR + '|' +
      FloatToStr(TotalIVANC) + '|' + FloatToStr(TotalNC) + '|||||||||||||}';

    LineaTransporte := '|||||}';
    SeparadorItem := '~';

    if UpperCase(Copy(Txt_TipoDocto.Text, 1, 1)) = 'F' then
    begin
      TipoDocumento := '33';
      DoctoAnulado := 'FACTURA ELECTRONICA';
    end
    else if UpperCase(Copy(Txt_TipoDocto.Text, 1, 1)) = 'G' then
    begin
      TipoDocumento := '52';
      DoctoAnulado := 'GUIA DE DESPACHO ELECTRONICA';
    end
    else if UpperCase(Copy(Txt_TipoDocto.Text, 1, 1)) = 'B' then
    begin
      TipoDocumento := '39';
      DoctoAnulado := 'BOLETA ELECTRONICA';
    end;

    LineaReferencia := TipoDocumento + '||' + Txt_NDocto.Text + '|' +
      DiaFiscalBD + '|1|' + DoctoAnulado + '||}';
    LineaObservacion := '||||||||' + MontoEscrito + '||||}';
    FinDocto := '\';

    LineaAEnviar := LineaCero + LineaEmisor + LineaReceptor + LineaTransporte +
      LineaTotales + SeparadorItem + LineaDetalle + SeparadorItem +
      LineaDescuento + SeparadorItem + LineaReferencia + SeparadorItem +
      LineaObservacion + SeparadorItem + FinDocto;

    Ceros := '000000000';
    SiteInfo := TStringList.Create;
    if USA_FOLIADOR_AUTOMATICO then
      SiteInfo.Add('docid=T61-Cta:' + inttostr(Id_Mesa))
    else
      SiteInfo.Add('docid=T61F' + AnsiRightStr(Ceros + inttostr(Folio), 9));

    SiteInfo.Add('comando=emitir');
    SiteInfo.Add('datos=' + LineaAEnviar);

    if USA_FOLIADOR_AUTOMATICO then
      NombreArchivo := NombreDoctoElectronico(RutPrinter, '61',
        inttostr(Id_Mesa)) + '.txt'
    else
      NombreArchivo := NombreDoctoElectronico(RutPrinter, '61', inttostr(Folio)
        ) + '.txt';

    NombreArchivo := CARPETA_DOCTO_ELECTRONICO + NombreArchivo;
    AssignFile(arch, NombreArchivo);
{$I-}
    append(arch);
{$I+}
    if IOResult <> 0 then
      Rewrite(arch);

    Writeln(arch, 'url=' + URL_FACTURADOR_ACEPTA);
    Writeln(arch, 'id_mesa=' + inttostr(Id_Mesa));

    if USA_FOLIADOR_AUTOMATICO then
      Writeln(arch, 'docid=T61-Cta' + inttostr(Id_Mesa))
    else
      Writeln(arch, 'docid=T61F' + AnsiRightStr(Ceros + inttostr(Folio), 9));

    Writeln(arch, 'comando=emitir');
    Writeln(arch, 'datos=' + LineaAEnviar);
    CloseFile(arch);

    NombreLog := ExtractFilePath(ParamStr(0)) + 'LogACEPTA.txt';
    AssignFile(ArchLog, NombreLog);
{$I-}
    append(ArchLog);
{$I+}
    if IOResult <> 0 then
      Rewrite(ArchLog);

    Writeln(ArchLog, DateToStr(Date) + ' - ' + TimeToStr(Time));
    httpfacturaPost := TIdHTTP.Create(self);
    IntentosEnvio := 0;
    Repeat
      EstaOK := False;
      Try
        html := httpfacturaPost.Post(URL_FACTURADOR_ACEPTA, SiteInfo);
        Writeln(ArchLog, 'Nota Crédito Electrónica Acepta... OK');
        EstaOK := True;
      Except
        on E: Exception do
        begin
          IntentosEnvio := IntentosEnvio + 1;
          Writeln(ArchLog, 'Cantidad de Intentos: ' + inttostr(IntentosEnvio));
          Writeln(ArchLog, E.ClassName);
          Writeln(ArchLog, E.Message);

          RemoveComponent(httpfacturaPost);
          httpfacturaPost.Free;
          httpfacturaPost := Nil;
          httpfacturaPost := TIdHTTP.Create(self);
        end;
      End;
    Until (IntentosEnvio > 4) Or EstaOK;
    Writeln(ArchLog, html);
    CloseFile(ArchLog);

    if Not(EstaOK) then
    begin
      ShowMessage('ERROR: No se logro generar la Factura Electrónica');
      exit;
    end;

    FrmAcepta.Memo1.Lines.Clear;
    FrmAcepta.Memo1.Lines.Add(html);
    FrmAcepta.Txt_IdMesa.Text := inttostr(Id_Mesa);
    FrmAcepta.Txt_TipoDocto.Text := 'NOTA CREDITO';

    if USA_FOLIADOR_AUTOMATICO then
      FrmAcepta.Txt_Folio.Text := ''
    else
      FrmAcepta.Txt_Folio.Text := inttostr(Folio);

    FrmAcepta.Txt_Vuelta.Text := inttostr(Vuelta);
    FrmAcepta.Txt_RutPrinter.Text := RutPrinter;
    FrmAcepta.btn_separar.Click;

    httpfacturaPost.Free;
    SiteInfo.Free;

    if USA_FOLIADOR_AUTOMATICO then
      ImprimeNCElectronica(txtcuenta.Text, DoctoAnulado,
        FOLIO_AUTOMATICO, Vuelta)
    else
      ImprimeNCElectronica(txtcuenta.Text, DoctoAnulado, Folio, Vuelta);

    s := 'update doctos_electronicos set numero=numero+1 where upper(nombre)="NOTA CREDITO" '
      + ' and nombre_caja="' + UpperCase(PC_NAME) + '"';
    PQuery(ModuloBD.qVacia3, s, 'e', '');
  end;

end;

procedure TFrmNotaCredito.txtrutExit(Sender: TObject);
var
  auxrut: string;
begin
  rut := txtrut.Text;
  rut := Devuelve(rut);
  auxrut := Calcula_digito(rut);
  txtdv.Text := auxrut;
end;

procedure TFrmNotaCredito.txtcuentaKeyPress(Sender: TObject; var Key: Char);
begin
  if not(Key in ['0' .. '9', #32, #8, #13]) then
    Key := #0;
  begin
    if Key = #13 then

  end;
end;

procedure TFrmNotaCredito.btncancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmNotaCredito.txtcuentaExit(Sender: TObject);
var
  s: string;
  Nombre, IdCliente: string;
begin
  if txtcuenta.Text <> '' then
  begin
    s := 'select a.id_operador, b.nombre ' + 'from doctos_anul a, ' +
      'operador b ' + 'where a.id_mesa = ' + txtcuenta.Text +
      ' and a.id_operador = b.id_operador';
    PQuery(ModuloBD.qVacia, s, 'o', '');
    if not ModuloBD.qVacia.Eof then
    begin
      Nombre := ModuloBD.qVacia.FieldByName('nombre').AsString;
      ShowMessage('Este número de cuenta ya fué anulada por "' + Nombre + '"' +
        chr(13) + 'Imposible anular el documento.');
      exit;
    end;

    s := 'select creador,numero,id_centroingreso,invitados,abierta,tipo_docto,ndoc,consumo,descuento,id_cliente,tdocto, cingreso_pos '
      + 'from Mesahist where id_mesa=' + txtcuenta.Text;
    PQuery(ModuloBD.qVacia, s, 'o', '');
    if ModuloBD.qVacia.FieldByName('creador').AsString <> '' then
    begin
      Txt_NDocto.Text := ModuloBD.qVacia.FieldByName('ndoc').AsString;
      IdCliente := ModuloBD.qVacia.FieldByName('id_cliente').AsString;
      Txt_IdCliente.Text := ModuloBD.qVacia.FieldByName('id_cliente').AsString;
      Txt_NMesa.Text := ModuloBD.qVacia.FieldByName('numero').AsString;
      Txt_TotalDocto.Text := ModuloBD.qVacia.FieldByName('tdocto').AsString;
      Txt_Creador.Text := ModuloBD.qVacia.FieldByName('creador').AsString;
      Txt_IdCentroIngreso.Text := ModuloBD.qVacia.FieldByName
        ('id_centroingreso').AsString;
      Txt_Abierta.Text := ModuloBD.qVacia.FieldByName('abierta').AsString;
      Txt_Invitados.Text := ModuloBD.qVacia.FieldByName('invitados').AsString;
      Txt_CIngresoPos.Text := ModuloBD.qVacia.FieldByName
        ('cingreso_pos').AsString;

      s := 'select d.id_tipodocto, d.ndocto, t.documento ' +
        'from docto_cliente d, tipo_docto t ' + 'where d.id_mesa=' +
        txtcuenta.Text + ' and d.id_tipodocto=t.id_tipodocto';
      PQuery(ModuloBD.qVacia, s, 'o', '');
      Txt_TipoDocto.Text := ModuloBD.qVacia.FieldByName('documento').AsString;
      Txt_IdTipoDocto.Text := ModuloBD.qVacia.FieldByName
        ('id_tipodocto').AsString;

      if Copy(ModuloBD.qVacia.FieldByName('ndocto').AsString, 1, 1) <> 'E' then
      begin
        ShowMessage('Este Documento No es Electrónico');
        Txt_EsDoctoElectronico.Text := 'NO';
        exit;
      end;

      Txt_EsDoctoElectronico.Text := 'SI';
      if IdCliente <> '' then
      begin
        s := 'select rut,dv,nombre,actividad,direccion,comuna,ciudad from clientes where id_cliente='
          + IdCliente;
        PQuery(ModuloBD.qVacia, s, 'o', '');
        txtnombre.Text := ModuloBD.qVacia.FieldByName('nombre').AsString;
        txtrut.Text := ModuloBD.qVacia.FieldByName('rut').AsString;
        txtdv.Text := ModuloBD.qVacia.FieldByName('dv').AsString;
        txtdireccion.Text := ModuloBD.qVacia.FieldByName('direccion').AsString;
        txtcomuna.Text := ModuloBD.qVacia.FieldByName('comuna').AsString;
        txtciudad.Text := ModuloBD.qVacia.FieldByName('ciudad').AsString;
        txtgiro.Text := ModuloBD.qVacia.FieldByName('actividad').AsString;
      end
      else
      begin
        txtnombre.Text := '';
        txtrut.Text := '';
        txtdv.Text := '';
        txtdireccion.Text := '';
        txtcomuna.Text := '';
        txtciudad.Text := '';
        txtgiro.Text := '';
      end;

      s := 'select tipo_pago,id_tipopago from fpago_mesahist where id_mesa=' +
        txtcuenta.Text + ' and monto>0';
      PQuery(ModuloBD.qVacia, s, 'o', '');
      txtfpago.Text := ModuloBD.qVacia.FieldByName('tipo_pago').AsString;
      Txt_IdTipoPago.Text := ModuloBD.qVacia.FieldByName('id_tipopago')
        .AsString;

      s := 'select max(vuelta) as vueltas from venta_docto_electronico_hist where id_mesa='
        + txtcuenta.Text;
      PQuery(ModuloBD.qVacia, s, 'o', '');
      Txt_NumVuelta.Text := ModuloBD.qVacia.FieldByName('vueltas').AsString;
    end;
  end;
end;

procedure TFrmNotaCredito.btnaceptarClick(Sender: TObject);
var
  s, TipoDocumento: string;
  id_turno, IdDoctoAnul, IdNCDocto: integer;
  IdLocal, NombreLocal, RutLocal: string;
  KeyLocal, Folio: integer;
  numsql, Vueltas, NumFolioOriginal: integer;
  IdCliente, Nombre, Id_Docto: string;
  Descuento: real;

  { Facturacion ACEPTA }
  FolioAcepta: integer;
  IdDocto, PorcentajeAviso, CantidadAviso: string;
  InetervaloAlerta, CuentaAlerta: integer;
  MuestraAlerta: Boolean;
  { - }

  { Puntos Club Establo }
  IdDescuento: string;
  PuntosAReIntegrar, PuntosADescontar, UltimosPuntos: integer;
  DiasVcmtoClub: integer;
  F1, F2: TDateTime;
  httpclub: TIdHTTP;
  ParametrosClub: TStringList;
  RutClienteClub: string;
  PuntajeAcumuladoClub: string;
  Resultado: string;
  ArchLog: textfile;
  NombreLog: string;
  LlevoDesctoClub: Boolean;

  { Integración Club Naval }
  TipoDocto_CN, Numero_CN, Caja_CN: string;
  { - }

begin

HABILITADO_FOLIADOR:=False;

  if txtcuenta.Text = '' then
  begin
    ShowMessage
      ('Debe ingresar el Número de Cuenta, para generar la Nota de Crédito.');
    exit;
  end;

  If Txt_EsDoctoElectronico.Text <> 'SI' then
  begin
    ShowMessage('Documento NO ELECTRONICO!!!');
    exit;
  end;

  if txtnombre.Text = '' then
  begin
    ShowMessage
      ('Debe especificar el Nombre del Cliente, que esta realizando la Nota de Crédito');
    exit;
  end;

  if txtrut.Text = '' then
  begin
    ShowMessage
      ('Debe especificar el R.U.T. del Cliente, que esta realizando la Nota de Crédito');
    exit;
  end;

  if txtdireccion.Text = '' then
  begin
    ShowMessage
      ('Debe especificar la Dirección del Cliente, que esta realizando la Nota de Crédito');
    exit;
  end;

  if txtcomuna.Text = '' then
  begin
    ShowMessage
      ('Debe especificar la Comuna del Cliente, que esta realizando la Nota de Crédito');
    exit;
  end;

  if txtdireccion.Text = '' then
  begin
    ShowMessage
      ('Debe especificar la Dirección del Cliente, que esta realizando la Nota de Crédito');
    exit;
  end;

  if txtciudad.Text = '' then
  begin
    ShowMessage
      ('Debe especificar la Ciudad del Cliente, que esta realizando la Nota de Crédito');
    exit;
  end;

  if txtgiro.Text = '' then
  begin
    ShowMessage('Debe especificar el Giro, de la Nota de Crédito');
    exit;
  end;

  if txtmotivo.Text = '' then
  begin
    ShowMessage('Debe especificar el motivo, de la Nota de Crédito');
    exit;
  end;
 if USA_FOLIADOR_AUTOMATICO then
  begin
   FrmAcepta.Txt_TipoDocto.text:='61';
   FrmAcepta.Validar.click;

   if HABILITADO_FOLIADOR=False then
    begin
     Close;
     Exit;
    end;
  end;

  s := 'select a.id_operador, b.nombre ' + 'from doctos_anul a, operador b ' +
    'where a.id_mesa = ' + txtcuenta.Text +
    ' and a.id_operador = b.id_operador';
  PQuery(ModuloBD.qVacia, s, 'o', '');
  if not ModuloBD.qVacia.Eof then
  begin
    Nombre := ModuloBD.qVacia.FieldByName('nombre').AsString;
    ShowMessage('Este número de cuenta ya fué anulada por "' + Nombre + '"' +
      chr(13) + 'Imposible anular el documento.');
    exit;
  end;

  if FACTURADOR_ELECTRONICO = 1 then
  begin
    {
      SE ELIMINA ESTE CODIGO PORQUE YA NO SE TRABAJA CON DBNET
      25/06/2019
    }
  end;

  if FACTURADOR_ELECTRONICO = 2 then
  begin
    if USA_FOLIADOR_AUTOMATICO then
    begin
      s := 'select numero, maximo from doctos_electronicos where upper(nombre)="NOTA CREDITO" '
        + ' and upper(nombre_caja)="' + UpperCase(PC_NAME) + '" ';
      PQuery(ModuloBD.qVacia, s, 'o', '');

      if ModuloBD.qVacia.FieldByName('numero')
        .AsFloat = ModuloBD.qVacia.FieldByName('maximo').AsFloat then
      begin
        ShowMessage('ERROR: NO QUEDAN FOLIOS DISPONIBLES DE NOTAS DE CREDITO.');
        exit;
      end;

      s := 'select id_docto, numero+1 as folio from doctos_electronicos where upper(nombre_caja)="'
        + UpperCase(PC_NAME) + '" ' + 'and upper(nombre)="NOTA CREDITO"';
      PQuery(ModuloBD.qVacia3, s, 'o', '');
      FolioAcepta := ModuloBD.qVacia3.FieldByName('folio').asInteger;
      IdDocto := ModuloBD.qVacia3.FieldByName('id_docto').AsString;

      if RevisaFoliosOK(FolioAcepta, 61, PC_NAME) = 0 then
      begin
        s := 'select porcentaje_aviso, cantidad_aviso, envio_alerta from alertas_x_tipodocto where id_tipodocto='
          + IdDocto;
        PQuery(ModuloBD.qVacia3, s, 'o', '');
        PorcentajeAviso := ModuloBD.qVacia3.FieldByName
          ('porcentaje_aviso').AsString;
        CantidadAviso := ModuloBD.qVacia3.FieldByName('cantidad_aviso')
          .AsString;
        InetervaloAlerta := ModuloBD.qVacia3.FieldByName('envio_alerta')
          .asInteger;

        s := 'select contador from envia_aviso_folio where id_tipodocto='
          + IdDocto;
        PQuery(ModuloBD.qVacia3, s, 'o', '');
        if ModuloBD.qVacia3.FieldByName('contador').AsString = '' then
        begin
          s := 'insert into envia_aviso_folio (id_tipodocto,contador) values ('
            + IdDocto + ',' + '1)';
          PQuery(ModuloBD.qVacia3, s, 'e', '');
          MuestraAlerta := True;
        end
        else
        begin
          CuentaAlerta := ModuloBD.qVacia3.FieldByName('contador').asInteger + 1;
          MuestraAlerta := False;
        end;

        if (MuestraAlerta) then
        begin
          if (strtoint(PorcentajeAviso) > 0) then
          begin
            ShowMessage('ADVERTENCIA: Queda menos del ' + PorcentajeAviso +
              '% de folios disponibles para notas de crédito electronicas' +
              chr(13) + 'Contactese con el administrador de FOLIOS');
          end
          else
          begin
            ShowMessage('ADVERTENCIA: Quedan menos de ' + CantidadAviso +
              ' folios disponibles para notas de crédito electronicas' + chr(13)
              + 'Contactese con el administrador de FOLIOS.');
          end;
        end;

        if CuentaAlerta <= InetervaloAlerta then
        begin
          s := 'UPDATE envia_aviso_folio set contador=' + inttostr(CuentaAlerta)
            + ' where id_tipodocto=' + IdDocto;
          PQuery(ModuloBD.qVacia3, s, 'e', '');
        end
        else
        begin
          s := 'DELETE from envia_aviso_folio where id_tipodocto=' + IdDocto;
          PQuery(ModuloBD.qVacia3, s, 'e', '');
        end;
      end;
      Txt_FolioNC.Text := inttostr(FolioAcepta);
    end
    else
      Txt_FolioNC.Text := '0';
  end;

if Txt_NDocto.Text='0' then
 Begin
   showmessage ('No fue posible emitir la NOTA DE CREDITO');
   Exit;
 End;
  // Aqui actualizar la tabla Docto_cliente con ESTADO = A
  s := 'update docto_cliente set estado = "A" where id_mesa=' + txtcuenta.Text;
  PQuery(qAnulaDoctoElectronico, s, 'e', '');

{  s := 'delete from detalle_docto_cliente where id_mesa=' + txtcuenta.Text;
  PQuery(qAnulaDoctoElectronico, s, 'e', '');
  // -------------}

  if UpperCase(Copy(Txt_TipoDocto.Text, 1, 1)) = 'F' then
    TipoDocumento := 'FACTURA ELECTRONICA'
  else if UpperCase(Copy(Txt_TipoDocto.Text, 1, 1)) = 'G' then
    TipoDocumento := 'GUIA ELECTRONICA'
  else if UpperCase(Copy(Txt_TipoDocto.Text, 1, 1)) = 'B' then
    TipoDocumento := 'BOLETA ELECTRONICA';

  id_turno := FnSelectTurno;
  s := 'insert into Doctos_Anul (id_tipoDocto,numero,fecha,nmesa,id_mesa,' +
    'id_operador,monto,tipo_documento,id_turno,nombre_caja) values (' +
    Txt_IdTipoDocto.Text + ',' + Txt_NDocto.Text + ',' + '"' + DiaFiscalBD +
    '",' + Txt_NMesa.Text + ',' + txtcuenta.Text + ',' + Txt_IdOperador.Text +
    ',' + Txt_TotalDocto.Text + ',' + '"' + TipoDocumento + '",' +
    inttostr(id_turno) + ','
    +'"'+PC_name+'")';

  PQuery(qAnulaDoctoElectronico, s, 'e', '');

  s := 'select last_insert_id() as ultimo';
  PQuery(qAnulaDoctoElectronico, s, 'o', '');
  IdDoctoAnul := qAnulaDoctoElectronico.FieldByName('ultimo').asInteger;

  // Operador Transacción Doctos_Anul
  s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,' +
    'N_REGISTRO,FECHA,OBSERVACION,HORA,TURNO,ID_MESA) VALUES (' +
    Txt_IdOperador.Text + ',' + '"' + Txt_NombreOperador.Text + '",' + '49,' +
    '"' + Txt_NDocto.Text + '",' + '"' + DiaFiscalBD + '",' + '"Anulo ' +
    TipoDocumento + ' Nº ' + Txt_NDocto.Text + '. Por un total de $ ' +
    Txt_TotalDocto.Text + '",' + '"' + TimeToStr(Time) + '",' +
    inttostr(id_turno) + ',' + txtcuenta.Text + ')';
  PQuery(qAnulaDoctoElectronico2, s, 'e', '');

  { Grabo en NOTA_CREDITO_DOCTO_ELECTRONICO }
  if trim(Txt_IdCliente.Text) = '' then
    IdCliente := '0'
  else
    IdCliente := Txt_IdCliente.Text;

  s := 'select descuento from mesa where id_mesa = ' + txtcuenta.Text;
  PQuery(qAnulaDoctoElectronico, s, 'o', '');
  if qAnulaDoctoElectronico.FieldByName('descuento').AsFloat < 0 then
    Descuento := qAnulaDoctoElectronico.FieldByName('descuento').AsFloat
  else
    Descuento := 0;

  s := 'insert into nota_credito_docto_electronico (numero_folio_docto,fecha,hora,id_mesa,monto,nmesa,'
    + 'tipo_documento,id_turno,id_cliente,id_operador,tipo_pago,motivo,descuento) VALUES ('
    + Txt_NDocto.Text + ',' + '"' + DiaFiscalBD + '",' + '"' + TimeToStr(Time) +
    '",' + txtcuenta.Text + ',' + Txt_TotalDocto.Text + ',' + Txt_NMesa.Text +
    ',' + '"' + TipoDocumento + '",' + inttostr(id_turno) + ',' + IdCliente +
    ',' + Txt_IdOperador.Text + ',' + '"' + txtfpago.Text + '",' + '"' +
    txtmotivo.Text + '",' + FloatToStr(Descuento) + ')';
  PQuery(qAnulaDoctoElectronico, s, 'e', '');

  s := 'select last_insert_id() as ultimo';
  PQuery(qAnulaDoctoElectronico, s, 'o', '');
  IdNCDocto := qAnulaDoctoElectronico.FieldByName('ultimo').asInteger;

  s := 'select id_producto, descripcion, cantidad, preciounit from venta_docto_electronico where id_mesa='
    + txtcuenta.Text;
  PQuery(qAnulaDoctoElectronico, s, 'o', '');
  while NOT(qAnulaDoctoElectronico.Eof) do
  begin
    s := 'INSERT into detalle_nc_doctoe (id_ncdoctoelectronico,id_producto,nombre,cantidad,preciounit) '
      + 'VALUES (' + inttostr(IdNCDocto) + ',' +
      qAnulaDoctoElectronico.FieldByName('id_producto').AsString + ',' + '"' +
      qAnulaDoctoElectronico.FieldByName('descripcion').AsString + '",' +
      qAnulaDoctoElectronico.FieldByName('cantidad').AsString + ',' +
      qAnulaDoctoElectronico.FieldByName('preciounit').AsString + ')';
    PQuery(qAnulaDoctoElectronico2, s, 'e', '');

    qAnulaDoctoElectronico.Next;
  end;

  { CAMBIANDO ESTADO A VENTA_FUTURA }
  s := 'update venta_futura set estado=2 where id_mesa=' + txtcuenta.Text;
  PQuery(ModuloBD.qVacia3, s, 'e', '');

  { ANULANDO POR NOTA DE CREDITO DESDE LA VENTANA DE DELIVERY }
  if Txt_EsDely.Text = 'SI' then
  begin
      GeneraNotaCreditoElectronica(strtoint(Txt_FolioNC.Text),
      strtoint(txtcuenta.Text), 1);
    if USA_FOLIADOR_AUTOMATICO then
      Txt_FolioNC.Text := inttostr(FOLIO_AUTOMATICO);

    if strtoint(Txt_NumVuelta.Text) > 1 then
    begin
      Vueltas := 2;
      NumFolioOriginal := strtoint(Txt_NDocto.Text);
      While Vueltas <= strtoint(Txt_NumVuelta.Text) do
      begin
        IF FACTURADOR_ELECTRONICO = 1 then
        begin
          {
            SE ELIMINA ESTE CODIGO PORQUE YA NO SE TRABAJA CON DBNET
            25/06/2019
          }
        end;

        IF FACTURADOR_ELECTRONICO = 2 then
        begin
          if Not(USA_FOLIADOR_AUTOMATICO) then
          begin
            s := 'select id_docto, numero+1 as folio from doctos_electronicos where upper(nombre_caja)="'
              + UpperCase(COMPUTERNAME) + '" ' +
              'and upper(nombre)="NOTA CREDITO"';
            PQuery(ModuloBD.qVacia3, s, 'o', '');
            FolioAcepta := ModuloBD.qVacia3.FieldByName('folio').asInteger;
            IdDocto := ModuloBD.qVacia3.FieldByName('id_docto').AsString;

            if RevisaFoliosOK(FolioAcepta, 61, COMPUTERNAME) = 0 then
            begin
              s := 'select porcentaje_aviso, cantidad_aviso, envio_alerta from alertas_x_tipodocto where id_tipodocto='
                + IdDocto;
              PQuery(ModuloBD.qVacia3, s, 'o', '');
              PorcentajeAviso := ModuloBD.qVacia3.FieldByName
                ('porcentaje_aviso').AsString;
              CantidadAviso := ModuloBD.qVacia3.FieldByName
                ('cantidad_aviso').AsString;
              InetervaloAlerta := ModuloBD.qVacia3.FieldByName('envio_alerta')
                .asInteger;

              s := 'select contador from envia_aviso_folio where id_tipodocto='
                + IdDocto;
              PQuery(ModuloBD.qVacia3, s, 'o', '');
              if ModuloBD.qVacia3.FieldByName('contador').AsString = '' then
              begin
                s := 'insert into envia_aviso_folio (id_tipodocto,contador) values ('
                  + IdDocto + ',' + '1)';
                PQuery(ModuloBD.qVacia3, s, 'e', '');
                MuestraAlerta := True;
              end
              else
              begin
                CuentaAlerta := ModuloBD.qVacia3.FieldByName('contador')
                  .asInteger + 1;
                MuestraAlerta := False;
              end;

              if (MuestraAlerta) then
              begin
                if (strtoint(PorcentajeAviso) > 0) then
                begin
                  ShowMessage('ADVERTENCIA: Queda menos del ' + PorcentajeAviso
                    + '% de folios disponibles para notas de crédito electronicas'
                    + chr(13) +
                    'Contactese con el administrador de FOLIOS');
                end
                else
                begin
                  ShowMessage('ADVERTENCIA: Quedan menos de ' + CantidadAviso +
                    ' folios disponibles para notas de crédito electronicas' +
                    chr(13) + 'Contactese con el administrador de FOLIOS');
                end;
              end;

              if CuentaAlerta <= InetervaloAlerta then
              begin
                s := 'UPDATE envia_aviso_folio set contador=' +
                  inttostr(CuentaAlerta) + ' where id_tipodocto=' + IdDocto;
                PQuery(ModuloBD.qVacia3, s, 'e', '');
              end
              else
              begin
                s := 'DELETE from envia_aviso_folio where id_tipodocto='
                  + IdDocto;
                PQuery(ModuloBD.qVacia3, s, 'e', '');
              end;
            end;

            Txt_FolioNC.Text := inttostr(FolioAcepta);
            Txt_NDocto.Text := inttostr(NumFolioOriginal + 1);
          end
          else
          begin
            Txt_FolioNC.Text := '0';
            Txt_NDocto.Text := inttostr(NumFolioOriginal + 1);
          end;

          GeneraNotaCreditoElectronica(strtoint(Txt_FolioNC.Text),
            strtoint(txtcuenta.Text), Vueltas);
       if USA_FOLIADOR_AUTOMATICO then
            Txt_FolioNC.Text := inttostr(FOLIO_AUTOMATICO);
        end;

        { ACTUALIZAR LOS FOLIOS }
        if Not(USA_FOLIADOR_AUTOMATICO) then
          ActualizaFoliosAsi;

        Vueltas := Vueltas + 1;
      end;

    end;

    NOTA_CREDITO_DELIVERY := True;

    // Actualizo el Folio Electronico de la NC
    s := 'update nota_credito_docto_electronico set numero_folio_nc=' +
      Txt_FolioNC.Text + ' where id_ncdoctoelectronico=' + inttostr(IdNCDocto);
    PQuery(qAnulaDoctoElectronico, s, 'e', '');


  end
  else
  begin

    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

    GeneraNotaCreditoElectronica(strtoint(Txt_FolioNC.Text),
      strtoint(txtcuenta.Text), 1);
    if USA_FOLIADOR_AUTOMATICO then
      Txt_FolioNC.Text := inttostr(FOLIO_AUTOMATICO);
    if strtoint(Txt_NumVuelta.Text) > 1 then
    begin
      Vueltas := 2;
      NumFolioOriginal := strtoint(Txt_NDocto.Text);
      While Vueltas <= strtoint(Txt_NumVuelta.Text) do
      begin
        IF FACTURADOR_ELECTRONICO = 1 then
        begin
          {
            SE ELIMINA ESTE CODIGO PORQUE YA NO SE TRABAJA CON DBNET
            25/06/2019
          }
        end;

        IF FACTURADOR_ELECTRONICO = 2 then
        begin
          if Not(USA_FOLIADOR_AUTOMATICO) then
          begin
            s := 'select id_docto, numero+1 as folio from doctos_electronicos where upper(nombre_caja)="'
              + UpperCase(COMPUTERNAME) + '" ' +
              'and upper(nombre)="NOTA CREDITO"';
            PQuery(ModuloBD.qVacia3, s, 'o', '');
            FolioAcepta := ModuloBD.qVacia3.FieldByName('folio').asInteger;
            IdDocto := ModuloBD.qVacia3.FieldByName('id_docto').AsString;

            if RevisaFoliosOK(FolioAcepta, 61, COMPUTERNAME) = 0 then
            begin
              s := 'select porcentaje_aviso, cantidad_aviso, envio_alerta from alertas_x_tipodocto where id_tipodocto='
                + IdDocto;
              PQuery(ModuloBD.qVacia3, s, 'o', '');
              PorcentajeAviso := ModuloBD.qVacia3.FieldByName
                ('porcentaje_aviso').AsString;
              CantidadAviso := ModuloBD.qVacia3.FieldByName
                ('cantidad_aviso').AsString;
              InetervaloAlerta := ModuloBD.qVacia3.FieldByName('envio_alerta')
                .asInteger;

              s := 'select contador from envia_aviso_folio where id_tipodocto='
                + IdDocto;
              PQuery(ModuloBD.qVacia3, s, 'o', '');
              if ModuloBD.qVacia3.FieldByName('contador').AsString = '' then
              begin
                s := 'insert into envia_aviso_folio (id_tipodocto,contador) values ('
                  + IdDocto + ',' + '1)';
                PQuery(ModuloBD.qVacia3, s, 'e', '');
                MuestraAlerta := True;
              end
              else
              begin
                CuentaAlerta := ModuloBD.qVacia3.FieldByName('contador')
                  .asInteger + 1;
                MuestraAlerta := False;
              end;

              if (MuestraAlerta) then
              begin
                if (strtoint(PorcentajeAviso) > 0) then
                begin
                  ShowMessage('ADVERTENCIA: Queda menos del ' + PorcentajeAviso
                    + '% de folios disponibles para notas de crédito electronicas'
                    + chr(13) +
                    'Contactese con el administrador de FOLIOS, para nueva asignacion de archivos ASI');
                end
                else
                begin
                  ShowMessage('ADVERTENCIA: Quedan menos de ' + CantidadAviso +
                    ' folios disponibles para notas de crédito electronicas' +
                    chr(13) + 'Contactese con el administrador de FOLIOS');
                end;
              end;

              if CuentaAlerta <= InetervaloAlerta then
              begin
                s := 'UPDATE envia_aviso_folio set contador=' +
                  inttostr(CuentaAlerta) + ' where id_tipodocto=' + IdDocto;
                PQuery(ModuloBD.qVacia3, s, 'e', '');
              end
              else
              begin
                s := 'DELETE from envia_aviso_folio where id_tipodocto='
                  + IdDocto;
                PQuery(ModuloBD.qVacia3, s, 'e', '');
              end;
            end;

            Txt_FolioNC.Text := inttostr(FolioAcepta);
            Txt_NDocto.Text := inttostr(NumFolioOriginal + 1);
          end
          else
          begin
            Txt_FolioNC.Text := '0';
            Txt_NDocto.Text := inttostr(NumFolioOriginal + 1);
          end;

          GeneraNotaCreditoElectronica(strtoint(Txt_FolioNC.Text),
            strtoint(txtcuenta.Text), Vueltas);
          if USA_FOLIADOR_AUTOMATICO then
            Txt_FolioNC.Text := inttostr(FOLIO_AUTOMATICO);
        end;

        { ACTUALIZAR LOS FOLIOS }
        if Not(USA_FOLIADOR_AUTOMATICO) then
          ActualizaFoliosAsi;

        Vueltas := Vueltas + 1;
      end;
    end;

    s := 'update nota_credito_docto_electronico set numero_folio_nc=' +
      Txt_FolioNC.Text + ' where id_ncdoctoelectronico=' + inttostr(IdNCDocto);
    PQuery(qAnulaDoctoElectronico, s, 'e', '');

    // IniciaMesa(StrToInt(TxtCuenta.Text));
  end;

  Close;
end;

procedure TFrmNotaCredito.FormShow(Sender: TObject);
var
  id_operador: String;
begin
  if Txt_EsDely.Text = 'SI' then
  begin
    NOTA_CREDITO_DELIVERY := False;
    txtcuenta.OnExit(Sender);
  end
  else
  begin
    txtcuenta.Text := '';
    Txt_NDocto.Text := '';
    Txt_TipoDocto.Text := '';
  end;
  Q1_CLUB_NAVAL.SQL.Clear;
  Q1_CLUB_NAVAL.SQL.Add('select * from operador where login =' + #39 +
    mainform.login + #39);
  Q1_CLUB_NAVAL.open;
  id_operador := Q1_CLUB_NAVAL.FieldByName('id_operador').AsString;

  txtnombre.Text := '';
  txtrut.Text := '';
  txtdv.Text := '';
  txtdireccion.Text := '';
  txtcomuna.Text := '';
  txtciudad.Text := '';
  txtgiro.Text := '';
  txtfpago.Text := '';
  txtmotivo.Text := '';
  Txt_EsDoctoElectronico.Text := '';
  Txt_NombreOperador.Text := mainform.login;
  Txt_IdTipoDocto.Text := '';
  Txt_NMesa.Text := '';
  Txt_IdOperador.Text := id_operador;
  Txt_TotalDocto.Text := '';
  Txt_FolioNC.Text := '';
  Txt_Creador.Text := '';
  Txt_IdCentroIngreso.Text := '';
  Txt_CIngresoPos.Text := '';
  Txt_Abierta.Text := '';
  Txt_Invitados.Text := '';
  Txt_IdCliente.Text := '';

  if Txt_EsDely.Text <> 'SI' then
    txtcuenta.SetFocus;

end;

end.
