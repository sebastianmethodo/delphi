unit UFrmRegistro;

interface

uses WinTypes, WinProcs, Classes, Graphics, Forms, Controls, Buttons,
  StdCtrls, ExtCtrls, DB,  dialogs, DBCtrls, Sysutils,
  Mask, ExtDlgs, ComCtrls, shared, Spin, Datasnap.DBClient, Vcl.Imaging.GIFImg,
  Vcl.Imaging.pngimage, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, IdExplicitTLSClientServerBase, IdMessageClient, IdSMTPBase,
  IdText, IdAttachmentFile,
  IdSMTP, IdIOHandler, IdIOHandlerSocket, IdIOHandlerStack, IdMessage,
  IdSSLOpenSSLHeaders,
  IdSSLOpenSSL, Data.Win.ADODB, IdSSL, {frxClass, frxExportPDF,} QRCtrls,
  IdGlobal, WinInet, IdHTTP, StrUtils, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmRegistro = class(TForm)
    OPBMP: TOpenPictureDialog;
    DConvenio: TDataSource;
    DTipoPuntaje: TDataSource;
    ClientDataSet1: TClientDataSet;
    secure: TDataSource;
    smtp: TIdSMTP;
    IdIOHandlerStack1: TIdIOHandlerStack;
    Mensaje1: TIdMessage;
    Image12: TImage;
    Image13: TImage;
    Image14: TImage;
    Image15: TImage;
    IdTCPClient1: TIdTCPClient;
    ClientDataSet2: TClientDataSet;
    DataCiudad: TDataSource;
    DataComuna: TDataSource;
    IdSSLIOHandlerSocketOpenSSL: TIdSSLIOHandlerSocketOpenSSL;
    OpenDialog1: TOpenDialog;
    Label43: TLabel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Bevel1: TBevel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label5: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    agrega: TcxButton;
    Cancelar: TcxButton;
    logo: TDBImage;
    cbCuentaCierre: TCheckBox;
    memo_pie: TMemo;
    NombreCli: TEdit;
    RutCli: TEdit;
    DireccionCli: TEdit;
    TelefonoCli: TEdit;
    FaxCli: TEdit;
    EMailCli: TEdit;
    NombreContacto: TEdit;
    RutContacto: TEdit;
    TelefonoContacto: TEdit;
    ObservacionCli: TEdit;
    Pie1: TEdit;
    Pie2: TEdit;
    Pie3: TEdit;
    Pie4: TEdit;
    Pie5: TEdit;
    Pie6: TEdit;
    Pie7: TEdit;
    Pie8: TEdit;
    Pie9: TEdit;
    Pie10: TEdit;
    txtDv: TEdit;
    EMailCli4: TEdit;
    EMailCli2: TEdit;
    EMailCli5: TEdit;
    EMailCli3: TEdit;
    RutC: TMaskEdit;
    Button3: TcxButton;
    MaskEdit1: TMaskEdit;
    ncomuna: TEdit;
    nciudad: TEdit;
    TabSheet2: TTabSheet;
    GroupBox1: TGroupBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    CheckBox6: TCheckBox;
    CheckBox7: TCheckBox;
    CheckBox8: TCheckBox;
    CheckBox9: TCheckBox;
    CheckBox10: TCheckBox;
    CheckBox11: TCheckBox;
    CheckBox12: TCheckBox;
    CheckBox15: TCheckBox;
    CheckBox16: TCheckBox;
    CheckBox1: TCheckBox;
    CheckBox17: TCheckBox;
    CheckBox19: TCheckBox;
    CheckBox20: TCheckBox;
    CheckBox21: TCheckBox;
    CheckBox22: TCheckBox;
    CheckBox23: TCheckBox;
    CheckBox24: TCheckBox;
    CheckBox14: TCheckBox;
    CheckBox18: TCheckBox;
    CheckBox26: TCheckBox;
    CheckBox13: TCheckBox;
    CheckBox27: TCheckBox;
    CheckBox28: TCheckBox;
    Button1: TcxButton;
    Button2: TcxButton;
    GroupBox7: TGroupBox;
    Rd_ActivaRptCierre: TRadioButton;
    Rd_DesactivaRptCierre: TRadioButton;
    GroupBox9: TGroupBox;
    CResumenMesa: TCheckBox;
    CVentasOpe: TCheckBox;
    CDetVentasOpe: TCheckBox;
    CFamiliaResumen: TCheckBox;
    TabPGenerales: TTabSheet;
    GroupBox2: TGroupBox;
    lblIP: TLabel;
    lblInterprete: TLabel;
    lblMontoMinimo: TLabel;
    lblConvenio: TLabel;
    Transformacion: TLabel;
    chk1: TCheckBox;
    chk13: TCheckBox;
    chk11: TCheckBox;
    chk2: TCheckBox;
    chk3: TCheckBox;
    chk4: TCheckBox;
    chk5: TCheckBox;
    chk6: TCheckBox;
    chk7: TCheckBox;
    chk8: TCheckBox;
    chk9: TCheckBox;
    chk10: TCheckBox;
    chk14: TCheckBox;
    chk28: TCheckBox;
    chk29: TCheckBox;
    chk12: TCheckBox;
    txtIP: TEdit;
    txtInterprete: TEdit;
    txtMontoMinimo: TEdit;
    cboConvenio: TDBLookupComboBox;
    chk30: TCheckBox;
    chk_decimales: TCheckBox;
    chk_decimales_pdv: TCheckBox;
    chk_balanza: TCheckBox;
    cmbpuerto: TComboBox;
    chk_bodega_compra: TCheckBox;
    chk_rpt_produccion: TCheckBox;
    Txt_Caracteres: TEdit;
    chk_CantCar: TCheckBox;
    chk_cierresesion: TCheckBox;
    Txt_Minutos: TEdit;
    cbx_centroentrega: TCheckBox;
    cbx_cloud: TCheckBox;
    Chx_fletearticulo: TCheckBox;
    alerta_producto: TCheckBox;
    stock_produccion: TCheckBox;
    stock_cd: TCheckBox;
    Button10: TcxButton;
    Edit20: TEdit;
    Chx_AgrandaLetra: TCheckBox;
    btnGrabar: TcxButton;
    btnSalir1: TcxButton;
    TabPFiscales: TTabSheet;
    GroupBox4: TGroupBox;
    chk18: TCheckBox;
    chk22: TCheckBox;
    chk19: TCheckBox;
    chk20: TCheckBox;
    chk21: TCheckBox;
    chk23: TCheckBox;
    chk24: TCheckBox;
    chk27: TCheckBox;
    chk25: TCheckBox;
    chk26: TCheckBox;
    txtE1: TEdit;
    txtE2: TEdit;
    txtE3: TEdit;
    txtE4: TEdit;
    txtE5: TEdit;
    txtP1: TEdit;
    txtP2: TEdit;
    txtP3: TEdit;
    txtP4: TEdit;
    txtP5: TEdit;
    BitBtn2: TcxButton;
    btnSalir3: TcxButton;
    TabSheet3: TTabSheet;
    GroupBox5: TGroupBox;
    chk_valida: TCheckBox;
    chk_una_prcta: TCheckBox;
    chk_prcta_comanda: TCheckBox;
    Chk_Deli_Local_retiro: TCheckBox;
    BitBtn3: TcxButton;
    BitBtn4: TcxButton;
    TabSheet4: TTabSheet;
    GroupBox6: TGroupBox;
    Label14: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    UpDown1: TUpDown;
    txt_cantidad_BO: TEdit;
    txt_cantidad_RPT: TEdit;
    UpDown2: TUpDown;
    txt_costo_BO: TEdit;
    UpDown3: TUpDown;
    txt_costo_RPT: TEdit;
    UpDown4: TUpDown;
    txt_porcentaje_BO: TEdit;
    UpDown7: TUpDown;
    txt_porcentaje_RPT: TEdit;
    UpDown8: TUpDown;
    BitBtn5: TcxButton;
    BitBtn6: TcxButton;
    TabPClienteFrecuente: TTabSheet;
    GroupBox3: TGroupBox;
    lblTipoPuntaje: TLabel;
    lblPuntos: TLabel;
    chk15: TCheckBox;
    chk17: TCheckBox;
    chk16: TCheckBox;
    cboTipoPuntaje: TDBLookupComboBox;
    txtPuntos: TEdit;
    BitBtn1: TcxButton;
    btnSalir2: TcxButton;
    TabSheet5: TTabSheet;
    Image1: TImage;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Image5: TImage;
    Image6: TImage;
    Image7: TImage;
    Image8: TImage;
    Image9: TImage;
    Label31: TLabel;
    Label32: TLabel;
    Image10: TImage;
    Image11: TImage;
    Image16: TImage;
    Image17: TImage;
    GroupBox8: TGroupBox;
    Label26: TLabel;
    Label25: TLabel;
    Label24: TLabel;
    Label23: TLabel;
    Label19: TLabel;
    validacion: TLabel;
    Button5: TcxButton;
    Button6: TcxButton;
    seguridad: TDBLookupComboBox;
    txt_mail: TEdit;
    txt_pass: TEdit;
    chk_authentication: TCheckBox;
    txt_puerto: TEdit;
    txt_servidor: TEdit;
    Button4: TcxButton;
    TabSheet7: TTabSheet;
    GroupBox10: TGroupBox;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Button7: TcxButton;
    Button8: TcxButton;
    GroupBox11: TGroupBox;
    LicInvSI: TRadioButton;
    LicInvNO: TRadioButton;
    GroupBox12: TGroupBox;
    SubRecSI: TRadioButton;
    SubRecNO: TRadioButton;
    GroupBox13: TGroupBox;
    ProdSI: TRadioButton;
    ProdNO: TRadioButton;
    GroupBox14: TGroupBox;
    CostoTSI: TRadioButton;
    CostoTNO: TRadioButton;
    GroupBox16: TGroupBox;
    DsctoProSI: TRadioButton;
    DsctoProNO: TRadioButton;
    GroupBox17: TGroupBox;
    TransbankSI: TRadioButton;
    TransbankNO: TRadioButton;
    GroupBox18: TGroupBox;
    MaquipanSI: TRadioButton;
    MaquipanNO: TRadioButton;
    GroupBox19: TGroupBox;
    OnePaySI: TRadioButton;
    OnePayNO: TRadioButton;
    GroupBox20: TGroupBox;
    DeliverySI: TRadioButton;
    DeliveryNO: TRadioButton;
    txt_OnePay: TEdit;
    txt_transbank: TEdit;
    Txt_IdLocal: TEdit;
    MemoKeyTransbank: TMemo;
    Memo_IdCloud: TMemo;
    GroupBox21: TGroupBox;
    VencSI: TRadioButton;
    VencNO: TRadioButton;
    GroupBox22: TGroupBox;
    DespSI: TRadioButton;
    DespNO: TRadioButton;
    Txt_bajada: TEdit;
    Txt_Subida: TEdit;
    GroupBox15: TGroupBox;
    TabletSI: TRadioButton;
    TabletNO: TRadioButton;
    Txt_Time: TEdit;
    Txt_ZonaH: TEdit;
    Label58: TLabel;
    Txt_WS: TEdit;
    Label59: TLabel;
    GroupBox23: TGroupBox;
    CuadSI: TRadioButton;
    CuadNO: TRadioButton;
    Label60: TLabel;
    ZonaHoraria: TComboBox;
    Txt_PTSEstablo: TEdit;
    Txt_WSEstablo: TEdit;
    Label61: TLabel;
    Label62: TLabel;
    qSS_QConvenios: TADOQuery;
    qSS_QTipoPuntaje: TADOQuery;
    qSS_Qsmtp: TADOQuery;
    qSS_QComuna: TADOQuery;
    qSS_QCiudad: TADOQuery;
    qSS_Qmail: TADOQuery;
    tSSRpt: TADOTable;
    Label37: TLabel;
    tSSRptNREP: TIntegerField;
    procedure CancelarClick(Sender: TObject);
    procedure agregaClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure logoClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure inserta(id: integer);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSalir1Click(Sender: TObject);
    procedure btnSalir2Click(Sender: TObject);
    procedure btnSalir3Click(Sender: TObject);
    procedure LeerParametros;
    procedure InsertarParametros;
    procedure chk2Click(Sender: TObject);
    procedure chk3Click(Sender: TObject);
    procedure chk5Click(Sender: TObject);
    procedure chk13Click(Sender: TObject);
    procedure chk16Click(Sender: TObject);
    procedure chk17Click(Sender: TObject);
    procedure chk15Click(Sender: TObject);
    procedure chk18Click(Sender: TObject);
    procedure chk19Click(Sender: TObject);
    procedure chk20Click(Sender: TObject);
    procedure chk21Click(Sender: TObject);
    procedure chk22Click(Sender: TObject);
    procedure chk23Click(Sender: TObject);
    procedure chk24Click(Sender: TObject);
    procedure chk25Click(Sender: TObject);
    procedure chk26Click(Sender: TObject);
    procedure chk27Click(Sender: TObject);
    procedure txtMontoMinimoKeyPress(Sender: TObject; var Key: Char);
    procedure txtPuntosKeyPress(Sender: TObject; var Key: Char);
    procedure btnGrabarClick(Sender: TObject);
    procedure chk_balanzaClick(Sender: TObject);
    procedure Txt_CaracteresKeyPress(Sender: TObject; var Key: Char);
    procedure chk_CantCarClick(Sender: TObject);
    procedure Txt_MinutosKeyPress(Sender: TObject; var Key: Char);
    procedure chk_cierresesionClick(Sender: TObject);
    procedure RutCliExit(Sender: TObject);
    procedure EMailCliExit(Sender: TObject);
    procedure EMailCliKeyPress(Sender: TObject; var Key: Char);
    procedure EMailCli2KeyPress(Sender: TObject; var Key: Char);
    procedure EMailCli3KeyPress(Sender: TObject; var Key: Char);
    procedure EMailCli4KeyPress(Sender: TObject; var Key: Char);
    procedure EMailCli5KeyPress(Sender: TObject; var Key: Char);
    procedure EMailCli2Exit(Sender: TObject);
    procedure EMailCli3Exit(Sender: TObject);
    procedure EMailCli4Exit(Sender: TObject);
    procedure EMailCli5Exit(Sender: TObject);
    procedure TelefonoContactoKeyPress(Sender: TObject; var Key: Char);
    procedure RutContactoKeyPress(Sender: TObject; var Key: Char);
    procedure RutCKeyPress(Sender: TObject; var Key: Char);
    procedure Button3Click(Sender: TObject);
    procedure MaskEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure TelefonoCliKeyPress(Sender: TObject; var Key: Char);
    procedure FaxCliKeyPress(Sender: TObject; var Key: Char);
    procedure MaskEdit1Exit(Sender: TObject);
    procedure txt_mailKeyPress(Sender: TObject; var Key: Char);
    procedure txt_mailExit(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure txt_puertoKeyPress(Sender: TObject; var Key: Char);
    procedure txt_servidorKeyPress(Sender: TObject; var Key: Char);
    procedure Button5Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Image9Click(Sender: TObject);
    procedure Mailtest;
    procedure Edit6KeyPress(Sender: TObject; var Key: Char);
    procedure Edit11KeyPress(Sender: TObject; var Key: Char);
    procedure ncomunaKeyPress(Sender: TObject; var Key: Char);
    procedure nciudadKeyPress(Sender: TObject; var Key: Char);
    procedure Chx_fletearticuloClick(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Chx_AgrandaLetraClick(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure TransbankSIClick(Sender: TObject);
    procedure TransbankNOClick(Sender: TObject);
    procedure OnePaySIClick(Sender: TObject);
    procedure OnePayNOClick(Sender: TObject);
    procedure Txt_IdLocalKeyPress(Sender: TObject; var Key: Char);
    procedure ProdSIClick(Sender: TObject);
    procedure ProdNOClick(Sender: TObject);
    procedure Txt_bajadaKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_SubidaKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_WSKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_TimeKeyPress(Sender: TObject; var Key: Char);
    procedure txt_OnePayKeyPress(Sender: TObject; var Key: Char);
    procedure txt_transbankKeyPress(Sender: TObject; var Key: Char);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRegistro: TFrmRegistro;

implementation

uses Main, DmBD;

var
  email, cadena_mail, Error: string;
  Error_func, Error_funcM, ERROR_Mail: Boolean;
  Error_Validar: Boolean;
  mail_valida: integer;
  Alarma: integer;
{$R *.DFM}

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

Function ValidaMail(email: String): Boolean;
var
  s: string;
  ETpos: integer;
  i: integer;
  n: integer;
begin
  Error_func := False;
  n := 0;
  For i := 1 to Length(email) do
  begin
    if email[i] = '@' then
      n := n + 1;
  end;
  if (email <> 'email@example.com') and (email <> '') then
  Begin
    ETpos := pos('@', email);
    if (ETpos > 3) and (n = 1) then
    begin
      s := copy(email, ETpos + 1, Length(email));
      if (pos('.', s) > 1) and (pos('.', s) < Length(s)) then
        Result := true
      else
        Result := False;
    end
    else
      Result := False;

    if (Result = False) then
    begin
      Error_func := true;
    end;

  End;
end;

function Calcula_digito(rut: string): string;
var
  suma, c, resto, digito, i: integer;
  caracter, valor_digito: string;

begin
  suma := 0;
  c := 4;
  for i := 1 to 11 do
  begin
    caracter := copy(trim(rut), i, 1);
    if (caracter <> '.') and (caracter <> '-') then
    begin
      suma := (StrToIntDef(caracter, 0) * c) + suma;

      if c = 2 then
        c := 8;
      c := c - 1;
    end;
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

procedure TFrmRegistro.CancelarClick(Sender: TObject);
begin
  MainForm.tSSTable1.cancel;
  close;
end;

procedure TFrmRegistro.Chx_AgrandaLetraClick(Sender: TObject);
var
  s: string;
begin
  if Chx_AgrandaLetra.Checked = true then
  begin
    s := 'Update parametro set valor=1 where codigo=89';
    PQueryADO(ModuloBD.qSS, s, 'e', 'permite edicion de flete en factura');
  end
  else
  begin
    s := 'Update parametro set valor=0 where codigo=89';
    PQueryADO(ModuloBD.qSS, s, 'e', 'permite edicion de flete en factura');
  end;
end;

procedure TFrmRegistro.agregaClick(Sender: TObject);
var
  squery, texto: string;
  pc: integer;
  s: string;
begin

  if (cbCuentaCierre.Checked) then
    pc := 1
  else
    pc := 0;

  if ERROR_Mail = False Then
  Begin
    squery := 'update conf_sistema set cuentacierre=' + inttostr(pc);
    PQueryADO(ModuloBD.qSS, squery, 'e', 'FrmRegstro:seleccionando precuenta');

    texto := memo_pie.Lines.GetText;
    squery := 'update conf_sistema set pie_adicional=''' + texto + '''';
    PQueryADO(ModuloBD.qSS, squery, 'e', 'FrmRegstro:set pie adicional');

    s := 'update conf_sistema set ' + 'nombre = ''' + NombreCli.Text + ''',' +
      'rut = ''' + RutCli.Text + ''',' + 'direccion = ''' + DireccionCli.Text +
      ''',' + 'telefono = ''' + TelefonoCli.Text + ''',' + 'fax = ''' +
      FaxCli.Text + ''',' + 'email = ''' + cadena_mail + ''',' + 'contacto = '''
      + NombreContacto.Text + ''',' + 'rutcontacto = ''' + RutC.Text + ''',' +
      'tel_contacto = ''' + TelefonoContacto.Text + ''',' + 'observacion = ''' +
      ObservacionCli.Text + ''',' + 'comuna_local =''' + ncomuna.Text + ''',' +
      'ciudad_local =''' + nciudad.Text + ''',' + 'pie1 = ''' + Pie1.Text +
      ''',' + 'pie2 = ''' + Pie2.Text + ''',' + 'pie3 = ''' + Pie3.Text + ''','
      + 'pie4 = ''' + Pie4.Text + ''',' + 'pie5 = ''' + Pie5.Text + ''',' +
      'pie6 = ''' + Pie6.Text + ''',' + 'pie7 = ''' + Pie7.Text + ''',' +
      'pie8 = ''' + Pie8.Text + ''',' + 'pie9 = ''' + Pie9.Text + ''',' +
      'pie10 = ''' + Pie10.Text + '''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'FrmRegstro:set pie adicional');

    close;
  end;

end;

procedure TFrmRegistro.FaxCliKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46), chr(13)]) then
    Key := chr(0);

end;

procedure TFrmRegistro.FormActivate(Sender: TObject);
var
  squery, texto: string;
  mailes, Str, Str_new, querymail, s, id_cloud: String;
  n, i, M: integer;
begin
  Alarma := 0;
  ZonaHoraria.Items.Clear;
  ZonaHoraria.Items.Add('America/Santiago');
  ZonaHoraria.Items.Add('Pacific/Easter');
  ZonaHoraria.Items.Add('America/Punta_Arenas');

  mail_valida := 0;
  Label31.Visible := False;
  Label32.Visible := False;
  txt_servidor.Text := qSS_Qmail.FieldByName('servidor').AsString;
  txt_puerto.Text := qSS_Qmail.FieldByName('puerto').AsString;
  txt_mail.Text := qSS_Qmail.FieldByName('usuario').AsString;
  txt_pass.Text := qSS_Qmail.FieldByName('password').AsString;
  seguridad.keyvalue := qSS_Qmail.FieldByName('seguridad').AsInteger;

  if qSS_Qmail.FieldByName('validado').AsInteger = 0 then
    validacion.Caption := ' El mail No Ha sido Fue validado con exito'
  else
    validacion.Caption := 'El mail Fue validado exitosamente';

  if qSS_Qmail.FieldByName('authentication').AsInteger = 0 then
    chk_authentication.Checked := False
  else
    chk_authentication.Checked := true;

  Error_func := true;
  memo_pie.Lines.Clear;

  squery := 'select * from  conf_sistema ';
  PQueryADO(ModuloBD.qSS, squery, 'o',
    'FrmRegstro:seleccionando pie adicional');
  memo_pie.Lines.SetText(PChar(ModuloBD.qSS.FieldByName('pie_adicional')
    .AsString));
  if (ModuloBD.qSS.FieldByName('cuentacierre').AsInteger = 1) then
    cbCuentaCierre.Checked := true
  else
    cbCuentaCierre.Checked := False;

  Edit20.Text := AnsiReplaceStr(ModuloBD.qSS.FieldByName('ruta_transformacion')
    .AsString, '&', '\');
  NombreCli.Text := ModuloBD.qSS.FieldByName('nombre').AsString;
  RutCli.Text := ModuloBD.qSS.FieldByName('rut').AsString;
  DireccionCli.Text := ModuloBD.qSS.FieldByName('direccion').AsString;
  TelefonoCli.Text := ModuloBD.qSS.FieldByName('telefono').AsString;
  ncomuna.Text := ModuloBD.qSS.FieldByName('comuna_local').AsString;
  nciudad.Text := ModuloBD.qSS.FieldByName('ciudad_local').AsString;
  FaxCli.Text := ModuloBD.qSS.FieldByName('fax').AsString;
  mailes := StringReplace(ModuloBD.qSS.FieldByName('email').AsString, ',', ';',
    [rfReplaceAll]);
  cadena_mail := '';
  n := 0;
  For i := 1 to Length(mailes) do
  begin
    if mailes[i] = ';' then
      n := n + 1;
  end;
  M := pos(';', mailes);
  Str := mailes;
  // EMailCli.Text:=Str;
  for i := 0 to n do
  begin
    M := pos(';', Str);
    Str_new := copy(Str, 1, M - 1);
    Str := copy(Str, M + 1, Length(Str));

    if (Str_new = '') and (Str <> '') then
      Str_new := Str;

    if Str_new <> '' then
    Begin
      if i = 0 then
      begin
        EMailCli.Text := Str_new;
        cadena_mail := Str_new;
      end;
      if i = 1 then
      begin
        EMailCli2.Text := Str_new;
        cadena_mail := cadena_mail + ';' + Str_new;
      end;
      if i = 2 then
      begin
        EMailCli3.Text := Str_new;
        cadena_mail := cadena_mail + ';' + Str_new;
      end;
      if i = 3 then
      begin
        EMailCli4.Text := Str_new;
        cadena_mail := cadena_mail + ';' + Str_new;
      end;
      if i = 4 then
      begin
        EMailCli5.Text := Str_new;
        cadena_mail := cadena_mail + ';' + Str_new;
      end;
    End;
  end;

  NombreContacto.Text := ModuloBD.qSS.FieldByName('contacto').AsString;
  RutContacto.Text := ModuloBD.qSS.FieldByName('rutcontacto').AsString;
  TelefonoContacto.Text := ModuloBD.qSS.FieldByName('tel_contacto').AsString;
  ObservacionCli.Text := ModuloBD.qSS.FieldByName('observacion').AsString;
  Pie1.Text := ModuloBD.qSS.FieldByName('pie1').AsString;
  Pie2.Text := ModuloBD.qSS.FieldByName('pie2').AsString;
  Pie3.Text := ModuloBD.qSS.FieldByName('pie3').AsString;
  Pie4.Text := ModuloBD.qSS.FieldByName('pie4').AsString;
  Pie5.Text := ModuloBD.qSS.FieldByName('pie5').AsString;
  Pie6.Text := ModuloBD.qSS.FieldByName('pie6').AsString;
  Pie7.Text := ModuloBD.qSS.FieldByName('pie7').AsString;
  Pie8.Text := ModuloBD.qSS.FieldByName('pie8').AsString;
  Pie9.Text := ModuloBD.qSS.FieldByName('pie9').AsString;
  Pie10.Text := ModuloBD.qSS.FieldByName('pie10').AsString;

  tSSRpt.open;
  PageControl1.ActivePage := TabSheet1;

  tSSRpt.First;
  while not(tSSRpt.Eof) do
  begin
    case tssRptNrep.AsInteger of
      102:
        CheckBox1.Checked := true;
      72:
        CheckBox2.Checked := true;
      34:
        CheckBox3.Checked := true;
      69:
        CheckBox4.Checked := true;
      66:
        CheckBox5.Checked := true;
      67:
        CheckBox6.Checked := true;
      74:
        CheckBox7.Checked := true;
      81:
        CheckBox8.Checked := true;
      76:
        CheckBox9.Checked := true;
      41:
        CheckBox10.Checked := true;
      79:
        CheckBox11.Checked := true;
      80:
        CheckBox12.Checked := true;
      82:
        CheckBox15.Checked := true;
      194:
        CheckBox16.Checked := true;
      77:
        CheckBox17.Checked := true;
      189:
        CheckBox19.Checked := true;
      190:
        CheckBox20.Checked := true;
      191:
        CheckBox21.Checked := true;
      192:
        CheckBox22.Checked := true;
      239:
        CheckBox23.Checked := true;
      64:
        CheckBox24.Checked := true;
      99:
        CheckBox13.Checked := true;
      222:
        CheckBox28.Checked := true;
      193:
        CheckBox27.Checked := true;
      75:
        CheckBox14.Checked := true;
    end;
  end;

  LeerParametros;
  s := 'Select nrep from rptcierrediario where nrep=5';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Actualizando parametro de Cierre');
  if ModuloBD.qSS.FieldByName('nrep').AsString = '5' then
    CResumenMesa.Checked := true
  Else
    CResumenMesa.Checked := False;

  s := 'Select nrep from rptcierrediario where nrep=16';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Actualizando parametro de Cierre');
  if ModuloBD.qSS.FieldByName('nrep').AsString = '16' then
    CDetVentasOpe.Checked := true
  Else
    CDetVentasOpe.Checked := False;

  s := 'Select nrep from rptcierrediario where nrep=2';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Actualizando parametro de Cierre');
  if ModuloBD.qSS.FieldByName('nrep').AsString = '2' then
    CVentasOpe.Checked := true
  Else
    CVentasOpe.Checked := False;

  s := 'Select nrep from rptcierrediario where nrep=3';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Actualizando parametro de Cierre');
  if ModuloBD.qSS.FieldByName('nrep').AsString = '3' then
    CFamiliaResumen.Checked := true
  Else
    CFamiliaResumen.Checked := False;

  /// ////////////////   PARAMETROS USUARIO METHODO
  ///

  s := 'Select valor from parametro where codigo=207';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    LicInvSI.Checked := true
  Else
    LicInvNO.Checked := true;

  s := 'Select valor from parametro where codigo=224';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    CostoTSI.Checked := true
  Else
    CostoTNO.Checked := true;

  s := 'Select valor from parametro where codigo=234';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    SubRecSI.Checked := true
  Else
    SubRecNO.Checked := true;

  s := 'Select valor from parametro where codigo=236';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    ProdSI.Checked := true
  Else
    ProdNO.Checked := true;

  s := 'Select valor from parametro where codigo=227';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    DsctoProSI.Checked := true
  Else
    DsctoProNO.Checked := true;

  s := 'Select valor from parametro where codigo=232';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    TransbankSI.Checked := true
  Else
    TransbankNO.Checked := true;

  s := 'Select valor from parametro where codigo=233';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    MaquipanSI.Checked := true
  Else
    MaquipanNO.Checked := true;

  s := 'Select valor from parametro where codigo=217';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
  begin
    OnePaySI.Checked := true;
    txt_transbank.Enabled := true;
  end
  Else
  begin
    OnePayNO.Checked := true;
    txt_transbank.Enabled := False;
  end;

  s := 'Select valor from parametro where codigo=117';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    DeliverySI.Checked := true
  Else
    DeliveryNO.Checked := true;
  s := 'Select valor from parametro where codigo=238';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    VencSI.Checked := true
  Else
    VencNO.Checked := true;

  s := 'Select valor from parametro where codigo=239';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    DespSI.Checked := true
  Else
    DespNO.Checked := true;

  s := 'Select valor from parametro where codigo=186';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    TabletSI.Checked := true
  Else
    TabletNO.Checked := true;

  s := 'Select valor from parametro where codigo=240';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
    CuadSI.Checked := true
  Else
    CuadNO.Checked := true;

  s := 'Select id_cloud,url_onepay,id_local,URL_POS_TBK,KEY_AUTORIZACION_TBK,URL_SERVIDOR_BAJA_CLOUD,'
    + 'URL_SERVIDOR_SUBE_CLOUD,URL_TIMEZONE_API,ZONA_HORARIA,URL_SERVIDOR_WS ' +
    'from conf_sistema ';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  txt_OnePay.Text := trim(ModuloBD.qSS.FieldByName('url_onepay').AsString);
  txt_transbank.Text := trim(ModuloBD.qSS.FieldByName('URL_POS_TBK').AsString);
  Txt_IdLocal.Text := trim(ModuloBD.qSS.FieldByName('id_local').AsString);
  Txt_Subida.Text := trim(ModuloBD.qSS.FieldByName('URL_SERVIDOR_SUBE_CLOUD')
    .AsString);
  Txt_bajada.Text := trim(ModuloBD.qSS.FieldByName('URL_SERVIDOR_BAJA_CLOUD')
    .AsString);
  Txt_Time.Text := trim(ModuloBD.qSS.FieldByName('URL_TIMEZONE_API').AsString);
  ZonaHoraria.Text := trim(ModuloBD.qSS.FieldByName('ZONA_HORARIA').AsString);
  Txt_WS.Text := trim(ModuloBD.qSS.FieldByName('URL_SERVIDOR_WS').AsString);
  MemoKeyTransbank.Text := trim(ModuloBD.qSS.FieldByName('KEY_AUTORIZACION_TBK')
    .AsString);
  Memo_IdCloud.Text := trim(ModuloBD.qSS.FieldByName('id_cloud').AsString);
  // Parametros establo Puntos y WS Facturas
  s := 'Select valor,valor_str from parametro where codigo=170';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
  begin
    Txt_WSEstablo.Text := ModuloBD.qSS.FieldByName('valor_str').AsString;
  end
  Else
  Begin
    Txt_WSEstablo.Visible := False;
    Label61.Visible := False;
  End;

  // Parametros establo Puntos y WS Facturas
  s := 'Select valor,valor_str from parametro where codigo=114';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro Cloud');
  if ModuloBD.qSS.FieldByName('valor').AsString = '1' then
  begin
    Txt_PTSEstablo.Text := ModuloBD.qSS.FieldByName('valor_str').AsString;
  end
  Else
  Begin
    Txt_PTSEstablo.Visible := False;
    Label62.Visible := False;
  End;

  Alarma := 1;
end;

procedure TFrmRegistro.logoClick(Sender: TObject);
begin
  OPBMP.Execute;
  if OPBMP.FileName <> '' then
  begin
    MainForm.tSSTable1.Edit;
    logo.picture.loadfromfile(OPBMP.FileName);
    logo.Visible := true;
    MainForm.tSSTable1.Post;
  end;

end;

procedure TFrmRegistro.MaskEdit1Exit(Sender: TObject);
var
  rut_tmp: string;
begin
  rut_tmp := Devuelve(trim(MaskEdit1.Text));
  txtDv.Text := Calcula_digito(rut_tmp);
end;

procedure TFrmRegistro.MaskEdit1KeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46), chr(13), 'k', 'K']) then
    Key := chr(0);
end;

procedure TFrmRegistro.nciudadKeyPress(Sender: TObject; var Key: Char);
begin
  if not(Key in [#8, ' ', 'a' .. 'z', 'A' .. 'Z']) then
  begin
    Key := #0;
  end;
end;

procedure TFrmRegistro.ncomunaKeyPress(Sender: TObject; var Key: Char);
begin
  if not(Key in [#8, ' ', 'a' .. 'z', 'A' .. 'Z']) then
  begin
    Key := #0;
  end;
end;

procedure TFrmRegistro.OnePayNOClick(Sender: TObject);
begin
  if OnePayNO.Checked then
    txt_OnePay.Enabled := False;
end;

procedure TFrmRegistro.OnePaySIClick(Sender: TObject);
begin
  if OnePaySI.Checked then
    txt_OnePay.Enabled := true;
end;

procedure TFrmRegistro.ProdNOClick(Sender: TObject);
var
  s: String;
begin
  if Alarma = 1 then
  begin
    s := 'select ar.id_Articulo from articulo ar, detmovart dt ' +
      'where ar.ID_articulo=dt.ID_ARTICULO and ar.ID_RECETA is not null';
    ModuloBD.qSS_QSM.close;
    ModuloBD.qSS_QSM.SQL.Clear;
    ModuloBD.qSS_QSM.SQL.Add(s);

    if ModuloBD.qSS_QSM.Eof then
    Begin
      ProdNO.Visible := False;
      Alarma := 0;
      Application.title := 'Aviso';
      showmessage('Existe producción de articulos en el periodo' + chr(13) +
        'Para poder modificar la unidad de producción' + chr(13) +
        'Debe realizar un cierre de periodo');
      ProdSI.Checked := true;

    End;
  end;

end;

procedure TFrmRegistro.ProdSIClick(Sender: TObject);
var
  s: String;
begin
  if Alarma = 1 then
  begin
    s := 'select ar.id_Articulo from articulo ar, detmovart dt ' +
      'where ar.ID_articulo=dt.ID_ARTICULO and ar.ID_RECETA is not null';
    ModuloBD.qSS_QSM.close;
    ModuloBD.qSS_QSM.SQL.Clear;
    ModuloBD.qSS_QSM.SQL.Add(s);

    if ModuloBD.qSS_QSM.Eof then
    Begin
      ProdSI.Visible := False;
      Alarma := 0;
      Application.title := 'Aviso';
      showmessage('Existe producción de articulos en el periodo' + chr(13) +
        'Para poder modificar la unidad de producción' + chr(13) +
        'Debe realizar un cierre de periodo');
      ProdNO.Checked := true;
    End;
  end;

end;

procedure TFrmRegistro.inserta(id: integer);
begin
  tSSRpt.Append;
  tssRptNrep.Value := id;
  tSSRpt.Post;
end;

procedure TFrmRegistro.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TFrmRegistro.Button3Click(Sender: TObject);
begin
  Error := '';
  cadena_mail := '';
  ERROR_Mail := False;

  email := EMailCli.Text;
  ValidaMail(email);
  if Error_func = true then
  begin
    ERROR_Mail := true;
    showmessage('Casilla ' + email + ' No es Valida');
  end
  else
  begin
    if (EMailCli.Text <> 'email@example.com') and (EMailCli.Text <> '') then
      cadena_mail := cadena_mail + ';' + EMailCli.Text;
  end;

  email := EMailCli2.Text;
  ValidaMail(email);
  if Error_func = true then
  begin
    ERROR_Mail := true;
    showmessage('Casilla ' + email + ' No es Valida');
  end
  else
  begin
    if (EMailCli2.Text <> 'email@example.com') and (EMailCli2.Text <> '') then
      cadena_mail := cadena_mail + ';' + EMailCli2.Text;
  end;

  email := EMailCli3.Text;
  ValidaMail(email);
  if Error_func = true then
  begin
    ERROR_Mail := true;
    showmessage('Casilla ' + email + ' No es Valida');
  end
  else
  begin
    if (EMailCli3.Text <> 'email@example.com') and (EMailCli3.Text <> '') then
      cadena_mail := cadena_mail + ';' + EMailCli3.Text;
  end;

  email := EMailCli4.Text;
  ValidaMail(email);
  if Error_func = true then
  begin
    ERROR_Mail := true;
    showmessage('Casilla ' + email + ' No es Valida');
  end
  else
  begin
    if (EMailCli4.Text <> 'email@example.com') and (EMailCli4.Text <> '') then
      cadena_mail := cadena_mail + ';' + EMailCli4.Text;
  end;

  email := EMailCli5.Text;
  ValidaMail(email);
  if Error_func = true then
  begin
    ERROR_Mail := true;
    showmessage('Casilla ' + email + ' No es Valida');
  end
  else
  begin
    if (EMailCli5.Text <> 'email@example.com') and (EMailCli5.Text <> '') then
      cadena_mail := cadena_mail + ';' + EMailCli5.Text;
  end;

  cadena_mail := copy(cadena_mail, 2, Length(cadena_mail));

  if ERROR_Mail = true then
  begin

  end
  else
  begin
    agrega.Click;
  end;

end;

procedure TFrmRegistro.Button4Click(Sender: TObject);
begin
  Button4.Enabled := False;
  Image1.Visible := true;
  Image2.Visible := False;
  Image3.Visible := False;
  Image4.Visible := False;
  Image5.Visible := False;
  Image6.Visible := False;
  Image7.Visible := False;
  Image8.Visible := False;
  Image9.Visible := False;
  Image10.Visible := False;
  Image11.Visible := False;
  Image16.Visible := False;
  Image17.Visible := False;

  if txt_servidor.Text <> '' then
    Image2.Visible := true
  else
    Image6.Visible := true;

  if txt_puerto.Text <> '' then
    Image3.Visible := true
  else
    Image7.Visible := true;

  if txt_mail.Text <> '' then
    Image4.Visible := true
  else
    Image8.Visible := true;

  if txt_pass.Text <> '' then
    Image5.Visible := true
  else
    Image9.Visible := true;

  if (txt_servidor.Text = '') or (txt_puerto.Text = '') or (txt_mail.Text = '')
    or (txt_pass.Text = '') then
    showmessage('Faltan datos por llenar')
  else
    Mailtest();
  Button4.Enabled := true;
end;

procedure TFrmRegistro.Button5Click(Sender: TObject);
var
  smail, aut_check: string;
begin

  email := txt_mail.Text;
  ValidaMail(email);
  if Error_func = true then
  begin
    ERROR_Mail := true;
    Error_funcM := true;
    // ShowMessage('Casilla '+email+' No es Valida');
  end
  else
  begin
    if (txt_mail.Text <> 'email@example.com') and (txt_mail.Text <> '') then
      Error_funcM := False;
  end;

  if Error_funcM = true then
  begin
    Application.title := 'METHODO S.A.';
    if MessageDlg('CASILLA ' + email + ' NO ES VALIDA' + #13#13 +
      ' ¿ESTA SEGURO DE GUARDAR LA INFORMACION?', mtConfirmation, [mbYes, mbNo],
      0) = mrNo then
      exit;

  end;

  if chk_authentication.Checked = true then
    aut_check := '1'
  else
    aut_check := '0';

  if txt_puerto.Text = '' then
    txt_puerto.Text := '0';

  smail := 'update conf_correo set servidor=''' + txt_servidor.Text +
    ''',puerto=' + txt_puerto.Text + ',' + 'usuario=''' + txt_mail.Text +
    ''',password=''' + txt_pass.Text + ''',seguridad=' +
    inttostr(seguridad.keyvalue) + ',' + 'authentication=' + aut_check +
    ',validado=1';
  ModuloBD.qSS_QSM.close;
  ModuloBD.qSS_QSM.SQL.Clear;
  ModuloBD.qSS_QSM.SQL.Add(smail);

  try
    ModuloBD.qSS_QSM.ExecSQL;
    showmessage('DATOS ACTUALIZADOS');
  Except

  end;

end;

procedure TFrmRegistro.Button6Click(Sender: TObject);
begin
  MainForm.tSSTable1.cancel;
  close;
end;

procedure TFrmRegistro.Button7Click(Sender: TObject);
var
  cloud, costopro, desperdicio, vencimiento, Inventario, sub_receta, compra_pro,
    descuento_producto, transbank, maquipan, onepay, delivery, VtabletSI,
    VCuadSi: integer;
  SQL: String;
begin
  Application.title := 'Advertencia';
  if MessageDlg('Se habilitaran y deshabilitaran funciones del sistema,' + #13 +
    #13 + 'LAS CUALES TIENEN UN COSTO ' + #13 + '¿ESTÁ SEGURO DE CONTINUAR?',
    mtCustom, [mbYes, mbNo], 0) = mrNo then
  begin
    exit;
  end;

  if LicInvSI.Checked then // 207
  begin
    Inventario := 1;
    HABILITA_INVENTARIO := true;
  end
  Else
  begin
    Inventario := 0;
    HABILITA_INVENTARIO := False;
  end;

  if SubRecSI.Checked then // 234
  begin
    HABILITA_SUBRECETAS := true;
    sub_receta := 1;
  end
  Else
  begin
    sub_receta := 0;
    HABILITA_SUBRECETAS := False;
  end;

  if ProdSI.Checked then // 236
    compra_pro := 1
  Else
    compra_pro := 0;

  if CostoTSI.Checked then // 224
    costopro := 1
  Else
    costopro := 0;
  if DsctoProSI.Checked then
    descuento_producto := 1
  Else
    descuento_producto := 0;

  if TransbankSI.Checked then
    transbank := 1
  Else
    transbank := 0;

  if MaquipanSI.Checked then
    maquipan := 1
  Else
    maquipan := 0;

  if OnePaySI.Checked then
    onepay := 1
  Else
    onepay := 0;

  if DeliverySI.Checked then
    delivery := 1
  Else
    delivery := 0;

  if VencSI.Checked then
    vencimiento := 1
  Else
    vencimiento := 0;

  if DespSI.Checked then
    desperdicio := 1
  Else
    desperdicio := 0;

  if TabletSI.Checked then
    VtabletSI := 1
  Else
    VtabletSI := 0;

  if CuadSI.Checked then
    VCuadSi := 1
  Else
    VCuadSi := 0;

  SQL := 'Update parametro set valor=' + inttostr(Inventario) +
    ' where codigo=207';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(sub_receta) +
    ' where codigo=234';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(compra_pro) +
    ' where codigo=236';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(costopro) +
    ' where codigo=224';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(cloud) + ' where codigo=100';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(descuento_producto) +
    ' where codigo=227';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(transbank) +
    ' where codigo=232';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(maquipan) +
    ' where codigo=233';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(onepay) + ' where codigo=217';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(delivery) +
    ' where codigo=117';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(vencimiento) +
    ' where codigo=238';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(desperdicio) +
    ' where codigo=239';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(desperdicio) +
    ' where codigo=239';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(VtabletSI) +
    ' where codigo=186';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  SQL := 'Update parametro set valor=' + inttostr(VCuadSi) +
    ' where codigo=240';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');

  SQL := 'Update conf_sistema set id_cloud=''' + trim(Memo_IdCloud.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set url_onepay=''' + trim(txt_OnePay.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set URL_POS_TBK=''' +
    trim(txt_transbank.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set id_local=''' + trim(Txt_IdLocal.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set KEY_AUTORIZACION_TBK=''' +
    trim(MemoKeyTransbank.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set URL_SERVIDOR_BAJA_CLOUD=''' +
    trim(Txt_bajada.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set URL_SERVIDOR_SUBE_CLOUD=''' +
    trim(Txt_Subida.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set ZONA_HORARIA=''' +
    trim(ZonaHoraria.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set URL_TIMEZONE_API=''' +
    trim(Txt_Time.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');
  SQL := 'Update conf_sistema set URL_SERVIDOR_WS=''' +
    trim(Txt_WS.Text) + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando Conf_Sistema');

  showmessage('Actualización finalizada..');

end;

procedure TFrmRegistro.Button10Click(Sender: TObject);
var
  ruta, nombre_archivo, extension: String;
begin

  OpenDialog1.Execute;
  ruta := OpenDialog1.FileName;
  nombre_archivo := ExtractFileName(ruta);

  if nombre_archivo = 'transformaciones.exe' then
  begin
    Edit20.Text := ruta;
  end
  else
  begin
    Edit20.Text :=
      'C:\Program Files (x86)\METHODO S.A\EasyPOS\transformaciones.exe';
    exit;
  end;
end;

procedure TFrmRegistro.Button1Click(Sender: TObject);
Var
  s: String;
begin

  with tSSRpt do
  begin
    while not Eof do
      delete;
    if CheckBox1.Checked = true then
      inserta(102);
    if CheckBox2.Checked = true then
      inserta(72);
    if CheckBox3.Checked = true then
      inserta(34);
    if CheckBox4.Checked = true then
      inserta(69);
    if CheckBox5.Checked = true then
      inserta(66);
    if CheckBox6.Checked = true then
      inserta(67);
    if CheckBox7.Checked = true then
      inserta(74);
    if CheckBox8.Checked = true then
      inserta(81);
    if CheckBox9.Checked = true then
      inserta(76);
    if CheckBox10.Checked = true then
      inserta(41);
    if CheckBox11.Checked = true then
      inserta(79);
    if CheckBox12.Checked = true then
      inserta(80);
    if CheckBox15.Checked = true then
      inserta(82);
    if CheckBox16.Checked = true then
      inserta(194);
    if CheckBox17.Checked = true then
      inserta(77);
    if CheckBox19.Checked = true then
      inserta(189);
    if CheckBox20.Checked = true then
      inserta(190);
    if CheckBox21.Checked = true then
      inserta(191);
    if CheckBox22.Checked = true then
      inserta(192);
    if CheckBox23.Checked = true then
      inserta(239);
    if CheckBox24.Checked = true then
      inserta(64);
    if CheckBox13.Checked = true then
      inserta(99);
    if CheckBox27.Checked = true then
      inserta(193);
    if CheckBox28.Checked = true then
      inserta(222);
    if CheckBox14.Checked = true then
      inserta(75);
  end;
  close;

  if CResumenMesa.Checked = true then
  begin
    s := 'delete from rptcierrediario where Nrep=''5''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
    s := 'Insert into rptcierrediario (Nrep) values (''5'')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
  end
  Else
  Begin
    s := 'delete from rptcierrediario where Nrep=''5''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
  End;
  if CDetVentasOpe.Checked = true then
  begin
    s := 'delete from rptcierrediario where Nrep=''16''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
    s := 'Insert into rptcierrediario (Nrep) values (''16'')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
  end
  Else
  Begin
    s := 'delete from rptcierrediario where Nrep=''16''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
  End;
  if CVentasOpe.Checked = true then
  begin
    s := 'delete from rptcierrediario where Nrep=''2''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
    s := 'Insert into rptcierrediario (Nrep) values (''2'')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
  end
  Else
  Begin
    s := 'delete from rptcierrediario where Nrep=''2''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
  End;

  if CFamiliaResumen.Checked = true then
  begin
    s := 'delete from rptcierrediario where Nrep=''3''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
    s := 'Insert into rptcierrediario (Nrep) values (''3'')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
  end
  Else
  Begin
    s := 'delete from rptcierrediario where Nrep=''3''';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');
  End;

  if Rd_ActivaRptCierre.Checked then
    s := 'Update parametro set valor=1 where codigo=58'
  else
    s := 'Update parametro set valor=0 where codigo=58';

  PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando parametro de Cierre');

end;

procedure TFrmRegistro.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  tSSRpt.close;
end;

procedure TFrmRegistro.FormCreate(Sender: TObject);
var
  id_operador: integer;
  SQL: String;
begin
  (Image1.picture.Graphic as TGIFImage).Animate := true;

  CheckBox12.Visible := False;
  CheckBox26.Visible := False;
  CheckBox28.Visible := False;
  CheckBox24.Visible := False;
  CheckBox6.Visible := False;
  CheckBox2.Visible := False;
  CheckBox4.Visible := False;
  CheckBox11.Visible := False;
  CheckBox18.Visible := False;
  CheckBox13.Visible := False;

  SQL := 'Select * from operador where login =''' + MainForm.login + '''';
  PQueryADO(ModuloBD.qSS, SQL, 'o', 'Actualizando parametro de Cierre');
  id_operador := ModuloBD.qSS.FieldByName('id_operador').AsInteger;

  if (Uppercase(trim(MainForm.login)) = 'METHODO') and (id_operador = 1) then
  begin
    PageControl1.Pages[8].TabVisible := true;
  end
  Else
  Begin
    PageControl1.Pages[8].TabVisible := False;
  End;

end;

procedure TFrmRegistro.Image9Click(Sender: TObject);
begin

end;

// *****************************************************************//
procedure TFrmRegistro.btnSalir1Click(Sender: TObject);
begin
  close;
end;

// *****************************************************************//
procedure TFrmRegistro.btnSalir2Click(Sender: TObject);
begin
  close;
end;

// *****************************************************************//
procedure TFrmRegistro.btnSalir3Click(Sender: TObject);
begin
  close;
end;

// *****************************************************************//
procedure TFrmRegistro.InsertarParametros;
var
  SQL: string;
begin
  // ***************************************************
  // INSERTAR PARAMETROS POR SI FALTA ALGUNO
  // (EN CASO DE EXISTIR, EL PQUERY ARREGLA EL PROBLEMA)
  // ***************************************************
  SQL := 'select codigo from parametro where codigo=1';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (1,''Ultimo Precio'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=2';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (2,''IP Servidor'',0,0,'''')';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=3';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (3,''Interprete de Comandos'',0,0,'''')';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=4';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (4,''Genera Archivos Cory (0=no, 1=si)'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=5';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (5,''MONTOMINDOCTO'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=6';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (6,''Mostrar Propina,Cigarros (CD)'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=7';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (7,''PRINTCTAFAMILIA'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=8';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (8,''Muestra Stock Actual (toma Inv.)'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=9';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (9,''REBAJE ARTICULO CLASE PRODUCTO'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=10';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (10,''PRECUENTAS CON PRECIO CERO'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=11';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (11,''IMPRESION DE PRECUENTAS EN IMPRESORA DEFAULT'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=12';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (12,''Usar Inventario Parcial'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=13';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (13,''CONVENIO CAPTURADOR'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=14';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (14,''Delivery Ciudad Por Defecto'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=15';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (15,''(CF) Usa cliente frecuente'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=16';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (16,''(CF) Tipo de Puntaje por Defecto'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=17';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (17,''(CF) Puntos virtuales Fecha Cumpleaños'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=18';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (18,''(FISCAL IBM) ENCABEZADO 1'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=19';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (19,''(FISCAL IBM) ENCABEZADO 2'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=20';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (20,''(FISCAL IBM) ENCABEZADO 3'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=21';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (21,''(FISCAL IBM) ENCABEZADO 4'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=22';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (22,''(FISCAL IBM) ENCABEZADO 5'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=23';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (23,''(FISCAL IBM) PIE 1'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=24';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (24,''(FISCAL IBM) PIE 2'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=25';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (25,''(FISCAL IBM) PIE 3'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=26';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (26,''(FISCAL IBM) PIE 4'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=27';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (27,''(FISCAL IBM) PIE 5'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=28';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (28,''(PDV) Usar Codigo de Barra'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=29';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (29,''(PDV) Usar Razon de Eliminación'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  SQL := 'select codigo from parametro where codigo=30';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta Código');
  if ModuloBD.qSS_QParametro.Eof then
  begin
    SQL := 'INSERT INTO parametro VALUES (30,''Arqueo de Caja'',0,0,NULL)';
    PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Inserta registro');
  end;

  // ***************************************************
end;

// *****************************************************************//
procedure TFrmRegistro.LeerParametros;
var
  SQL: string;
  BuscaParam: Boolean;
begin
  // ***************************************
  // LEER PARAMETROS Y COLOCARLOS EN EL FORM
  // ***************************************

  cmbpuerto.Items.Add('COM1');
  cmbpuerto.Items.Add('COM2');
  cmbpuerto.Items.Add('COM3');
  cmbpuerto.Items.Add('COM4');
  cmbpuerto.Items.Add('COM5');
  cmbpuerto.Items.Add('COM6');
  cmbpuerto.Items.Add('COM7');
  cmbpuerto.Items.Add('COM8');
  SQL := 'delete from parametro where codigo = 0';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Eliminando el parametro 0');

  SQL := 'select * from parametro order by codigo';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'o', 'Consulta parámetro');

  ModuloBD.qSS_QParametro.First;

  ModuloBD.qSS_QParametro.Next; // ******* 2

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    lblIP.Enabled := False;
    txtIP.Text := '';
    txtIP.Enabled := False;
    chk2.Checked := False
  end
  else
  begin
    lblIP.Enabled := true;
    txtIP.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    txtIP.Enabled := true;
    chk2.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // ******** 3

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk3.Checked := False
  else
    chk3.Checked := true;

  ModuloBD.qSS_QParametro.Next; // *********** 4

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk4.Checked := False
  else
    chk4.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ********* 5

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtMontoMinimo.Text := '';
    txtMontoMinimo.Enabled := False;
    lblMontoMinimo.Enabled := False;
    chk5.Checked := False
  end
  else
  begin
    txtMontoMinimo.Text := ModuloBD.qSS_QParametro.FieldByName('valor')
      .AsString;
    txtMontoMinimo.Enabled := true;
    lblMontoMinimo.Enabled := true;
    chk5.Checked := true;
  end;

  ModuloBD.qSS_QParametro.Next; // ****** 6

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk6.Checked := False
  else
    chk6.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ****** 7

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk7.Checked := False
  else
    chk7.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ******* 8

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk8.Checked := False
  else
    chk8.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ********* 9

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk9.Checked := False
  else
    chk9.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ******** 10

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk10.Checked := False
  else
    chk10.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ******* 11

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk11.Checked := False
  else
    chk11.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ******** 12

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk12.Checked := False
  else
    chk12.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ********** 13

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    cboConvenio.keyvalue := 0;
    cboConvenio.Enabled := False;
    lblConvenio.Enabled := False;
    chk13.Checked := False
  end
  else
  begin
    cboConvenio.keyvalue := ModuloBD.qSS_QParametro.FieldByName('valor')
      .AsInteger;
    cboConvenio.Enabled := true;
    lblConvenio.Enabled := true;
    chk13.Checked := true;
  end;

  ModuloBD.qSS_QParametro.Next; // ******** 14

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk14.Checked := False
  else
    chk14.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ********* 15

  ModuloBD.qSS_QParametro.Next; // ******** 16

  ModuloBD.qSS_QParametro.Next; // ********* 17

  ModuloBD.qSS_QParametro.Next; // ********* 18

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtE1.Text := '';
    txtE1.Enabled := False;
    chk18.Checked := False
  end
  else
  begin
    txtE1.Enabled := true;
    txtE1.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk18.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // *********** 19

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtE2.Text := '';
    txtE2.Enabled := False;
    chk19.Checked := False
  end
  else
  begin
    txtE2.Enabled := true;
    txtE2.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk19.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // ********* 20

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtE3.Text := '';
    txtE3.Enabled := False;
    chk20.Checked := False
  end
  else
  begin
    txtE3.Enabled := true;
    txtE3.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk20.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // ********** 21

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtE4.Text := '';
    txtE4.Enabled := False;
    chk21.Checked := False
  end
  else
  begin
    txtE4.Enabled := true;
    txtE4.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk21.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // **************** 22

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtE5.Text := '';
    txtE5.Enabled := False;
    chk22.Checked := False
  end
  else
  begin
    txtE5.Enabled := true;
    txtE5.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk22.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // ********* 23

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtP1.Text := '';
    txtP1.Enabled := False;
    chk23.Checked := False
  end
  else
  begin
    txtP1.Enabled := true;
    txtP1.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk23.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // **********24

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtP2.Text := '';
    txtP2.Enabled := False;
    chk24.Checked := False
  end
  else
  begin
    txtP2.Enabled := true;
    txtP2.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk24.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // ************ 25

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtP3.Text := '';
    txtP3.Enabled := False;
    chk25.Checked := False
  end
  else
  begin
    txtP3.Enabled := true;
    txtP3.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk25.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // *********26

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtP4.Text := '';
    txtP4.Enabled := False;
    chk26.Checked := False
  end
  else
  begin
    txtP4.Enabled := true;
    txtP4.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk26.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // ******* 27

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
  begin
    txtP5.Text := '';
    txtP5.Enabled := False;
    chk27.Checked := False
  end
  else
  begin
    txtP5.Enabled := true;
    txtP5.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;
    chk27.Checked := true
  end;

  ModuloBD.qSS_QParametro.Next; // ***** 28

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk28.Checked := False
  else
    chk28.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ****** 29

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk29.Checked := False
  else
    chk29.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ******** 30

  if ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0' then
    chk30.Checked := False
  else
    chk30.Checked := true;

  ModuloBD.qSS_QParametro.Next; // Registro 31

  ModuloBD.qSS_QParametro.Next; // Registro 32

  ModuloBD.qSS_QParametro.Next; // Registro 33

  ModuloBD.qSS_QParametro.Next; // Registro 34

  ModuloBD.qSS_QParametro.Next; // Registro 35

  ModuloBD.qSS_QParametro.Next; // Registro 36

  if (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0') and
    (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 36) then
  begin
    chk_decimales.Checked := False;
    USAR_DECIMALES := False;
  end
  else
  begin
    chk_decimales.Checked := true;
    USAR_DECIMALES := true;
  end;

  ModuloBD.qSS_QParametro.Next; // Registro 37
  if (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0') and
    (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 37) then
    chk_decimales_pdv.Checked := False
  else
    chk_decimales_pdv.Checked := true;

  ModuloBD.qSS_QParametro.Next; // Registro 38
  if (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0') and
    (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 38) then
    chk_balanza.Checked := False
  else
    chk_balanza.Checked := true;
  cmbpuerto.Text := ModuloBD.qSS_QParametro.FieldByName('valor_str').AsString;

  ModuloBD.qSS_QParametro.Next; // Registro 39

  ModuloBD.qSS_QParametro.Next; // ***40***//

  if (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0') and
    (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 40) then
    chk_valida.Checked := False
  else
    chk_valida.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ***41***//
  if (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0') and
    (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 41) then
    chk_una_prcta.Checked := False
  else
    chk_una_prcta.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ***42***//

  if (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0') and
    (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 42) then
    chk_prcta_comanda.Checked := False
  else
    chk_prcta_comanda.Checked := true;

  ModuloBD.qSS_QParametro.Next; // ******* 43

  ModuloBD.qSS_QParametro.Next; // ******* 44
  if (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0') and
    (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 44) then
  begin
    chk_bodega_compra.Checked := False;
    USA_BODEGA_COMPRA := False;
  end
  else
  begin
    chk_bodega_compra.Checked := true;
    USA_BODEGA_COMPRA := true;
  end;

  ModuloBD.qSS_QParametro.Next; // ******* 45
  if (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '0') and
    (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 45) then
    chk_rpt_produccion.Checked := False
  else
    chk_rpt_produccion.Checked := true;

  chk_CantCar.Checked := False;
  FrmRegistro.Txt_Caracteres.Text := '1';
  FrmRegistro.Txt_Caracteres.Enabled := False;
  FrmRegistro.Txt_Minutos.Text := '1';
  FrmRegistro.Txt_Minutos.Enabled := False;
  While Not ModuloBD.qSS_QParametro.Eof do
  begin

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 58) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
      FrmRegistro.Rd_ActivaRptCierre.Checked := true
    else
      FrmRegistro.Rd_DesactivaRptCierre.Checked := true;

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 67) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        chk_CantCar.Checked := true;
      except
      end;
      FrmRegistro.Txt_Caracteres.Enabled := true;
      FrmRegistro.Txt_Caracteres.Text :=
        inttostr(ModuloBD.qSS_QParametro.FieldByName('activo').AsInteger);
    end;

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 68) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        chk_cierresesion.Checked := true;
      except
      end;
      FrmRegistro.Txt_Minutos.Enabled := true;
      FrmRegistro.Txt_Minutos.Text :=
        inttostr(ModuloBD.qSS_QParametro.FieldByName('activo').AsInteger);
    end;

    /// ///////// EMITE PRECUENTA SOLO RETIRO O LOCAL
    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 189) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        Chk_Deli_Local_retiro.Checked := true;
      except
      end;

    end;

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 188) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        cbx_centroentrega.Checked := true;
      except
      end;

    end;

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 100) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        cbx_cloud.Checked := true;
      except
      end;

    end;

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 191) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        Chx_fletearticulo.Checked := true;
      except
      end;

    end;

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 196) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        alerta_producto.Checked := true;
      except
      end;
    end;

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 197) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        stock_produccion.Checked := true;
      except
      end;
    end;

    if (ModuloBD.qSS_QParametro.FieldByName('codigo').AsInteger = 198) and
      (ModuloBD.qSS_QParametro.FieldByName('valor').AsString = '1') then
    begin
      try
        stock_cd.Checked := true;
      except
      end;
    end;

    ModuloBD.qSS_QParametro.Next;
  end;


  // ***************************************

end;

// *****************************************************************//
procedure TFrmRegistro.chk2Click(Sender: TObject);
begin
  if (chk2.Checked = False) then
  begin
    lblIP.Enabled := False;
    txtIP.Text := '';
    txtIP.Enabled := False
  end
  else
  begin
    lblIP.Enabled := true;
    txtIP.Enabled := true;
    if TabPGenerales.Visible = true then
      txtIP.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk3Click(Sender: TObject);
begin
  if (chk3.Checked = False) then
  begin
    lblInterprete.Enabled := False;
    txtInterprete.Text := '';
    txtInterprete.Enabled := False
  end
  else
  begin
    lblInterprete.Enabled := true;
    txtInterprete.Enabled := true;
    txtInterprete.Text := ModuloBD.qSS_QParametro.FieldByName
      ('valor_str').AsString;
    if TabPGenerales.Visible = true then
      txtInterprete.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk5Click(Sender: TObject);
begin
  if (chk5.Checked = False) then
  begin
    lblMontoMinimo.Enabled := False;
    txtMontoMinimo.Text := '';
    txtMontoMinimo.Enabled := False
  end
  else
  begin
    lblMontoMinimo.Enabled := true;
    txtMontoMinimo.Enabled := true;
    if TabPGenerales.Visible = true then
      txtMontoMinimo.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk13Click(Sender: TObject);
begin
  if (chk13.Checked = False) then
  begin
    lblConvenio.Enabled := False;
    cboConvenio.keyvalue := 0;
    cboConvenio.Enabled := False
  end
  else
  begin
    lblConvenio.Enabled := true;
    cboConvenio.Enabled := true;
    if TabPGenerales.Visible = true then
      cboConvenio.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk16Click(Sender: TObject);
begin
  if chk15.Checked = False then
  begin
    chk16.Checked := False;
    exit;
  end;
  if (chk16.Checked = False) then
  begin
    chk15.Checked := False;
    chk17.Checked := False;
    lblPuntos.Enabled := False;
    txtPuntos.Text := '';
    txtPuntos.Enabled := False;
    lblTipoPuntaje.Enabled := False;
    cboTipoPuntaje.keyvalue := 0;
    cboTipoPuntaje.Enabled := False
  end
  else
  begin
    lblTipoPuntaje.Enabled := true;
    cboTipoPuntaje.Enabled := true;
    if TabPClienteFrecuente.Visible = true then
      cboTipoPuntaje.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk17Click(Sender: TObject);
begin
  if chk15.Checked = False then
  begin
    chk17.Checked := False;
    exit;
  end;
  if (chk17.Checked = False) then
  begin
    lblPuntos.Enabled := False;
    txtPuntos.Text := '';
    txtPuntos.Enabled := False;
    chk15.Checked := False;
    chk16.Checked := False;
    lblTipoPuntaje.Enabled := False;
    cboTipoPuntaje.Enabled := False;
    cboTipoPuntaje.keyvalue := 0
  end
  else
  begin
    lblPuntos.Enabled := true;
    txtPuntos.Enabled := true;
    if TabPClienteFrecuente.Visible = true then
      txtPuntos.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk15Click(Sender: TObject);
begin
  if chk15.Checked = False then
  begin
    chk16.Enabled := False;
    chk16.Checked := False;
    lblTipoPuntaje.Enabled := False;
    cboTipoPuntaje.Enabled := False;
    chk17.Enabled := False;
    chk17.Checked := False;
    lblPuntos.Enabled := False;
    txtPuntos.Enabled := False;
    cboTipoPuntaje.keyvalue := 0;
    txtPuntos.Text := ''
  end
  else
  begin
    chk16.Enabled := true;
    chk16.Checked := true;
    lblTipoPuntaje.Enabled := true;
    cboTipoPuntaje.Enabled := true;
    chk17.Enabled := true;
    chk17.Checked := true;
    lblPuntos.Enabled := true;
    txtPuntos.Enabled := true;
    if TabPClienteFrecuente.Visible = true then
      cboTipoPuntaje.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk18Click(Sender: TObject);
begin
  if (chk18.Checked = False) then
  begin
    txtE1.Text := '';
    txtE1.Enabled := False
  end
  else
  begin
    txtE1.Enabled := true;
    if TabPFiscales.Visible = true then
      txtE1.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk19Click(Sender: TObject);
begin
  if (chk19.Checked = False) then
  begin
    txtE2.Text := '';
    txtE2.Enabled := False
  end
  else
  begin
    txtE2.Enabled := true;
    if TabPFiscales.Visible = true then
      txtE2.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk20Click(Sender: TObject);
begin
  if (chk20.Checked = False) then
  begin
    txtE3.Text := '';
    txtE3.Enabled := False
  end
  else
  begin
    txtE3.Enabled := true;
    if TabPFiscales.Visible = true then
      txtE3.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk21Click(Sender: TObject);
begin
  if (chk21.Checked = False) then
  begin
    txtE4.Text := '';
    txtE4.Enabled := False
  end
  else
  begin
    txtE4.Enabled := true;
    if TabPFiscales.Visible = true then
      txtE4.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk22Click(Sender: TObject);
begin
  if (chk22.Checked = False) then
  begin
    txtE5.Text := '';
    txtE5.Enabled := False
  end
  else
  begin
    txtE5.Enabled := true;
    if TabPFiscales.Visible = true then
      txtE5.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk23Click(Sender: TObject);
begin
  if (chk23.Checked = False) then
  begin
    txtP1.Text := '';
    txtP1.Enabled := False
  end
  else
  begin
    txtP1.Enabled := true;
    if TabPFiscales.Visible = true then
      txtP1.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk24Click(Sender: TObject);
begin
  if (chk24.Checked = False) then
  begin
    txtP2.Text := '';
    txtP2.Enabled := False
  end
  else
  begin
    txtP2.Enabled := true;
    if TabPFiscales.Visible = true then
      txtP2.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk25Click(Sender: TObject);
begin
  if (chk25.Checked = False) then
  begin
    txtP3.Text := '';
    txtP3.Enabled := False
  end
  else
  begin
    txtP3.Enabled := true;
    if TabPFiscales.Visible = true then
      txtP3.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk26Click(Sender: TObject);
begin
  if (chk26.Checked = False) then
  begin
    txtP4.Text := '';
    txtP4.Enabled := False
  end
  else
  begin
    txtP4.Enabled := true;
    if TabPFiscales.Visible = true then
      txtP4.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.chk27Click(Sender: TObject);
begin
  if (chk27.Checked = False) then
  begin
    txtP5.Text := '';
    txtP5.Enabled := False
  end
  else
  begin
    txtP5.Enabled := true;
    if TabPFiscales.Visible = true then
      txtP5.SetFocus;
  end;
end;

// *****************************************************************//
procedure TFrmRegistro.txtMontoMinimoKeyPress(Sender: TObject; var Key: Char);
begin
  if not(ord(Key) in [48 .. 57, 8]) then
    Key := chr(0);
end;

// *****************************************************************//
procedure TFrmRegistro.txtPuntosKeyPress(Sender: TObject; var Key: Char);
begin
  if not(ord(Key) in [48 .. 57, 8]) then
    Key := chr(0);
end;

// *****************************************************************//
procedure TFrmRegistro.btnGrabarClick(Sender: TObject);
var
  SQL: string;
begin
  // VALIDACIONES
  // ************
  if (chk2.Checked = true) and (txtIP.Text = '') then
  begin
    PageControl1.ActivePage := TabPGenerales;
    Application.MessageBox('¡Ingrese nº IP o nombre del Servidor!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    txtIP.SetFocus;
    exit;
  end;
  if (chk3.Checked = true) and (txtInterprete.Text = '') then
  begin
    PageControl1.ActivePage := TabPGenerales;
    Application.MessageBox('¡Ingrese nombre de intérprete de comandos!',
      'Mensaje', +MB_OK + MB_ICONERROR);
    txtInterprete.SetFocus;
    exit;
  end;
  if (chk5.Checked = true) and (txtMontoMinimo.Text = '') then
  begin
    PageControl1.ActivePage := TabPGenerales;
    Application.MessageBox('¡Ingrese monto mínimo!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    txtMontoMinimo.SetFocus;
    exit;
  end;
  if (chk13.Checked = true) and (cboConvenio.keyvalue = 0) then
  begin
    PageControl1.ActivePage := TabPGenerales;
    Application.MessageBox('¡Seleccione Convenio!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    cboConvenio.SetFocus;
    exit;
  end;
  if (chk16.Checked = true) and (cboTipoPuntaje.keyvalue = 0) then
  begin
    PageControl1.ActivePage := TabPClienteFrecuente;
    Application.MessageBox('¡Seleccione Tipo de Puntaje!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    cboTipoPuntaje.SetFocus;
    exit;
  end;
  if (chk17.Checked = true) and (txtPuntos.Text = '') then
  begin
    PageControl1.ActivePage := TabPClienteFrecuente;
    Application.MessageBox('¡Ingrese Puntos Virtuales F. de Cumpleaños!',
      'Mensaje', +MB_OK + MB_ICONERROR);
    txtPuntos.SetFocus;
    exit;
  end;
  if (chk18.Checked = true) and (txtE1.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese encabezado 1!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    txtE1.SetFocus;
    exit;
  end;
  if (chk19.Checked = true) and (txtE2.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese encabezado 2!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    txtE2.SetFocus;
    exit;
  end;
  if (chk20.Checked = true) and (txtE3.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese encabezado 3!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    txtE3.SetFocus;
    exit;
  end;
  if (chk21.Checked = true) and (txtE4.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese encabezado 4!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    txtE4.SetFocus;
    exit;
  end;
  if (chk22.Checked = true) and (txtE5.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese encabezado 5!', 'Mensaje',
      +MB_OK + MB_ICONERROR);
    txtE5.SetFocus;
    exit;
  end;
  if (chk23.Checked = true) and (txtP1.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese pie 1!', 'Mensaje', +MB_OK + MB_ICONERROR);
    txtP1.SetFocus;
    exit;
  end;
  if (chk24.Checked = true) and (txtP2.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese pie 2!', 'Mensaje', +MB_OK + MB_ICONERROR);
    txtP2.SetFocus;
    exit;
  end;
  if (chk25.Checked = true) and (txtP3.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese pie 3!', 'Mensaje', +MB_OK + MB_ICONERROR);
    txtP3.SetFocus;
    exit;
  end;
  if (chk26.Checked = true) and (txtP4.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese pie 4!', 'Mensaje', +MB_OK + MB_ICONERROR);
    txtP4.SetFocus;
    exit;
  end;
  if (chk27.Checked = true) and (txtP5.Text = '') then
  begin
    PageControl1.ActivePage := TabPFiscales;
    Application.MessageBox('¡Ingrese pie 5!', 'Mensaje', +MB_OK + MB_ICONERROR);
    txtP5.SetFocus;
    exit;
  end;
  // ************

  // ******** PROCESO DE GRABACION ********//
  // *** 1 ***//
  if chk1.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=1'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=1';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 2 ***//
  if chk2.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtIP.Text +
      ''' where codigo=2'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=2';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 3 ***//
  if chk3.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' +txtInterprete.Text+'''' where codigo=3'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=3';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 4 ***//
  if chk4.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=4'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=4';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 5 ***//
  if chk5.Checked = true then
    SQL := 'update parametro set valor=''' + txtMontoMinimo.Text +
      ''',valor_str='''' where codigo=5'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=5';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 6 ***//
  if chk6.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtMontoMinimo.Text +
      ''' where codigo=6'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=6';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 7 ***//
  if chk7.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=7'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=7';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 8 ***//
  if chk8.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=8'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=8';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 9 ***//
  if chk9.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=9'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=9';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 10 ***//
  if chk10.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=10'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=10';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 11 ***//
  if chk11.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=11'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=11';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 12 ***//
  if chk12.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=12'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=12';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 13 ***//
  if chk13.Checked = true then
    SQL := 'update parametro set valor=''' + inttostr(cboConvenio.keyvalue) +
      ''',valor_str='''' where codigo=13'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=13';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 14 ***//
  if chk14.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=14'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=14';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 15 ***//
  if chk15.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=15'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=15';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 16 ***//
  if chk16.Checked = true then
    SQL := 'update parametro set valor=''' + inttostr(cboTipoPuntaje.keyvalue) +
      ''',valor_str='''' where codigo=16'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=16';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 17 ***//
  if chk17.Checked = true then
    SQL := 'update parametro set valor=''' + txtPuntos.Text +
      ''',valor_str='''' where codigo=17'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=17';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // **********//

  // *** 18 ***//
  if chk18.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtE1.Text +
      ''' where codigo=18'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=18';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 19 ***//
  if chk19.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtE2.Text +
      ''' where codigo=19'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=19';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 20 ***//
  if chk20.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtE3.Text +
      ''' where codigo=20'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=20';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 21 ***//
  if chk21.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtE4.Text +
      ''' where codigo=21'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=21';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 22 ***//
  if chk22.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtE5.Text +
      ''' where codigo=22'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=22';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 23 ***//
  if chk23.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtP1.Text +
      ''' where codigo=23'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=23';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 24 ***//
  if chk24.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtP2.Text +
      ''' where codigo=24'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=24';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 25 ***//
  if chk25.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtP3.Text +
      ''' where codigo=25'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=25';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 26 ***//
  if chk26.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtP4.Text +
      ''' where codigo=26'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=26';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 27 ***//
  if chk27.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + txtP5.Text +
      ''' where codigo=27'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=27';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 28 ***//
  if chk28.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=28'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=28';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 29 ***//
  if chk29.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=29'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=29';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 30 ***//
  if chk30.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=30'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=30';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//
  // *** 37***//
  if chk_decimales_pdv.Checked = true then
    SQL := 'update parametro set valor=1,valor_str='''' where codigo=37'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=37';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // *** 38***//
  if chk_balanza.Checked = true then
    SQL := 'update parametro set valor=1,valor_str=''' + cmbpuerto.Text +
      ''' where codigo=38'
  else
    SQL := 'update parametro set valor=0,valor_str='''' where codigo=38';

  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // **** 40 ****//
  if chk_valida.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=40'
  else
    SQL := 'update parametro set valor=0 where codigo=40';

  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // **** 41 ****//
  if chk_una_prcta.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=41'
  else
    SQL := 'update parametro set valor=0 where codigo=41';

  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // **** 42 ****//
  if chk_prcta_comanda.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=42'
  else
    SQL := 'update parametro set valor=0 where codigo=42';

  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // **** 44 ****//
  if chk_bodega_compra.Checked = true then
  begin
    SQL := 'update parametro set valor=1 where codigo=44';
    USA_BODEGA_COMPRA := true;
  end
  else
  begin
    SQL := 'update parametro set valor=0 where codigo=44';
    USA_BODEGA_COMPRA := False;
  end;
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // **** 45 ****//
  if chk_rpt_produccion.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=45'
  else
    SQL := 'update parametro set valor=0 where codigo=45';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // **** 67 ****//
  if chk_CantCar.Checked = true then
  begin
    if trim(Txt_Caracteres.Text) = '' then
    begin
      showmessage
        ('Favor ingrese la cantidad de caracteres que ocupara para los filtros de clientes en el PDV');
      Txt_Caracteres.SetFocus;
      exit;
    end;

    SQL := 'update parametro set valor=1, activo=' + Txt_Caracteres.Text +
      ' where codigo = 67';
  end
  else
    SQL := 'update parametro set valor=0, activo=1 where codigo = 67';

  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  // **** 68 ****//
  if chk_cierresesion.Checked = true then
  begin
    if trim(Txt_Minutos.Text) = '' then
    begin
      showmessage
        ('Favor ingrese el número de minutos que esperará para cerrar la sesión del PDV');
      Txt_Minutos.SetFocus;
      exit;
    end;

    SQL := 'update parametro set valor=1, activo=' + Txt_Minutos.Text +
      ' where codigo = 68';
  end
  else
    SQL := 'update parametro set valor=0, activo=1 where codigo = 68';

  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  /// //////////////////////////////////////
  /// Retiro o Local Delivery

  if cbx_centroentrega.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=188'
  else
    SQL := 'update parametro set valor=0 where codigo=188';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  if Chk_Deli_Local_retiro.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=189'
  else
    SQL := 'update parametro set valor=0 where codigo=189';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  if cbx_cloud.Checked = true then
    SQL := 'update parametro set valor=1,activo=1 where codigo=100'
  else
    SQL := 'update parametro set valor=0,activo=0 where codigo=100';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // *********//

  if Chx_fletearticulo.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=191'
  else
    SQL := 'update parametro set valor=0 where codigo=191';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');

  if alerta_producto.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=196'
  else
    SQL := 'update parametro set valor=0 where codigo=196';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');

  if stock_produccion.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=197'
  else
    SQL := 'update parametro set valor=0 where codigo=197';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');

  if stock_cd.Checked = true then
    SQL := 'update parametro set valor=1 where codigo=198'
  else
    SQL := 'update parametro set valor=0 where codigo=198';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');

  SQL := 'update parametro set valor_str=''' + Txt_WSEstablo.Text +
    ''' where codigo=170';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');

  SQL := 'update parametro set valor_str=''' + Txt_PTSEstablo.Text +
    ''' where codigo=114';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');

  if Edit20.Text = '' then
    SQL := 'update conf_sistema set ruta_transformacion=''C:&Program Files (x86)&METHODO S.A&EasyPOS&transformacion.exe'' '
  else
    SQL := 'update conf_sistema set ruta_transformacion=''' +
      AnsiReplaceStr(Edit20.Text, '\', '&') + '''';
  PQueryADO(ModuloBD.qSS_QParametro, SQL, 'e', 'Grabando parámetros');
  // ****** FIN PROCESO DE GRABACION ******//

  close;

end;

// *****************************************************************//
procedure TFrmRegistro.chk_balanzaClick(Sender: TObject);
begin
  if chk_balanza.Checked = true then
    cmbpuerto.Enabled := true
  else
    cmbpuerto.Enabled := False;
end;

procedure TFrmRegistro.Txt_bajadaKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', '.', chr(8), chr(46), 'a' .. 'z', 'A' .. 'Z', ':',
    '.', '/', '\']) then
    Key := chr(0);
end;

procedure TFrmRegistro.Txt_CaracteresKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = chr(13) then
    Key := chr(0);
  If not(Key in ['0' .. '9', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmRegistro.Txt_IdLocalKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);

end;

procedure TFrmRegistro.chk_CantCarClick(Sender: TObject);
begin
  if chk_CantCar.Checked = true then
  begin
    Txt_Caracteres.Enabled := true;
    Txt_Caracteres.SetFocus;
  end
  else
    Txt_Caracteres.Enabled := False;
end;

procedure TFrmRegistro.Txt_MinutosKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = chr(13) then
    Key := chr(0);
  If not(Key in ['0' .. '9', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmRegistro.txt_OnePayKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', '.', chr(8), chr(46), 'a' .. 'z', 'A' .. 'Z', ':',
    '.', '/', '\']) then
    Key := chr(0);
end;

procedure TFrmRegistro.txt_puertoKeyPress(Sender: TObject; var Key: Char);
begin
  IF NOT(Key in ['0' .. '9', #8]) THEN
    Key := #0;

end;

procedure TFrmRegistro.txt_servidorKeyPress(Sender: TObject; var Key: Char);
begin
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '@', '_', '-', '.',
    #8]) THEN
    Key := #0;

end;

procedure TFrmRegistro.Txt_SubidaKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', '.', chr(8), chr(46), 'a' .. 'z', 'A' .. 'Z', ':',
    '.', '/', '\']) then
    Key := chr(0);
end;

procedure TFrmRegistro.Txt_TimeKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', '.', chr(8), chr(46), 'a' .. 'z', 'A' .. 'Z', ':',
    '.', '/', '\']) then
    Key := chr(0);
end;

procedure TFrmRegistro.txt_transbankKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', '.', chr(8), chr(46), 'a' .. 'z', 'A' .. 'Z', ':',
    '.', '/', '\']) then
    Key := chr(0);
end;

procedure TFrmRegistro.Txt_WSKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', '.', chr(8), chr(46), 'a' .. 'z', 'A' .. 'Z', ':',
    '.', '/', '\']) then
    Key := chr(0);
end;

procedure TFrmRegistro.chk_cierresesionClick(Sender: TObject);
begin
  if chk_cierresesion.Checked = true then
  begin
    Txt_Minutos.Enabled := true;
    Txt_Minutos.SetFocus;
  end
  else
    Txt_Minutos.Enabled := False;
end;

procedure TFrmRegistro.Chx_fletearticuloClick(Sender: TObject);
var
  s: string;
begin
  if Chx_fletearticulo.Checked = true then
  begin
    s := 'Update parametro set valor=1 where codigo=191';
    PQueryADO(ModuloBD.qSS, s, 'e', 'permite edicion de flete en factura');
  end
  else
  begin
    s := 'Update parametro set valor=0 where codigo=191';
    PQueryADO(ModuloBD.qSS, s, 'e', 'permite edicion de flete en factura');
  end;
end;

procedure TFrmRegistro.EMailCli4Exit(Sender: TObject);
begin
  email := EMailCli4.Text;
end;

procedure TFrmRegistro.EMailCli4KeyPress(Sender: TObject; var Key: Char);
begin
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '_', '-', '.', '@',
    #8]) THEN
    Key := #0;

end;

procedure TFrmRegistro.EMailCli5Exit(Sender: TObject);
begin
  email := EMailCli5.Text;

end;

procedure TFrmRegistro.EMailCli5KeyPress(Sender: TObject; var Key: Char);
begin
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '_', '-', '.', '@',
    #8]) THEN
    Key := #0;

end;

procedure TFrmRegistro.EMailCli3Exit(Sender: TObject);
begin
  email := EMailCli3.Text;

end;

procedure TFrmRegistro.EMailCli3KeyPress(Sender: TObject; var Key: Char);
begin
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '_', '-', '.', '@',
    #8]) THEN
    Key := #0;

end;

procedure TFrmRegistro.txt_mailExit(Sender: TObject);
var
  mail_correo: string;
begin
  email := txt_mail.Text;
  ValidaMail(email);
  mail_correo := '';
  if Error_func = true then
  begin
    ERROR_Mail := true;
    Error_funcM := true;
    showmessage('Casilla ' + email + ' No es Valida');
  end
  else
  begin
    if (txt_mail.Text <> 'email@example.com') and (txt_mail.Text <> '') then
      Error_funcM := False;
  end;
end;

procedure TFrmRegistro.txt_mailKeyPress(Sender: TObject; var Key: Char);
begin
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '_', '-', '.', '@',
    #8]) THEN
    Key := #0;

end;

procedure TFrmRegistro.Edit11KeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46), chr(13)]) then
    Key := chr(0);
end;

procedure TFrmRegistro.Edit6KeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46), chr(13)]) then
    Key := chr(0);
end;

procedure TFrmRegistro.EMailCli2Exit(Sender: TObject);
begin
  email := EMailCli2.Text;

end;

procedure TFrmRegistro.EMailCli2KeyPress(Sender: TObject; var Key: Char);
begin
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '_', '-', '.', '@',
    #8]) THEN
    Key := #0;

end;

procedure TFrmRegistro.EMailCliExit(Sender: TObject);
begin
  email := EMailCli.Text;

end;

procedure TFrmRegistro.EMailCliKeyPress(Sender: TObject; var Key: Char);
begin
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '_', '-', '.', '@',
    #8]) THEN
    Key := #0;

end;

procedure TFrmRegistro.RutCKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46), chr(13), 'k', 'K']) then
    Key := chr(0);
end;

procedure TFrmRegistro.RutCliExit(Sender: TObject);
var
  rut_tmp: string;
begin
  if RutCli.Text <> '' then
  begin
    rut_tmp := Devuelve(trim(RutCli.Text));
    txtDv.Text := Calcula_digito(rut_tmp);
  end;
end;

procedure TFrmRegistro.RutContactoKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46), chr(13), '-', 'k', 'K']) then
    Key := chr(0);
end;

procedure TFrmRegistro.TelefonoCliKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9']) then
    Key := chr(0);

end;

procedure TFrmRegistro.TelefonoContactoKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46), chr(13)]) then
    Key := chr(0);
end;

procedure TFrmRegistro.TransbankNOClick(Sender: TObject);
begin
  if TransbankNO.Checked then
    txt_transbank.Enabled := False;
end;

procedure TFrmRegistro.TransbankSIClick(Sender: TObject);
begin
  if TransbankSI.Checked then
    txt_transbank.Enabled := true;

end;

procedure TFrmRegistro.Mailtest();
var
  par, asunto, s, listadocorreo, sincorreo, qautoriza, fecha_mail,
    notifica: string;
  html: TStrings;
  SSL: TIdSSLIOHandlerSocketOpenSSL;
  SMTP1: TIdSMTP;
  HTTPs: TiDHTTP;
begin

  smtp.Username := txt_mail.Text;
  smtp.Password := txt_pass.Text;
  smtp.Host := txt_servidor.Text;
  smtp.Port := StrToInt(txt_puerto.Text);
  try
    Mensaje1.Clear;
    Mensaje1.FromList.EMailAddresses := txt_mail.Text;
    Mensaje1.Recipients.EMailAddresses := 'servicios@methodo.cl';
    Mensaje1.Subject := 'PRUEBA DE ENVIO';
    Mensaje1.Body.Text := 'Prueba de recepcion';
  Except
    showmessage('Mail de prueba no se logro enviar');
    Button4.Enabled := true;
    exit;
  end;

  if seguridad.keyvalue = 1 then
  begin
    try
      SMTP1.AuthType := satDefault;
    Except
      Application.title := 'Aviso';
      showmessage('Mail de prueba no se logro enviar');
      Button4.Enabled := true;
      exit;

    end;
    sleep(500);
    smtp.AuthType := satNone;
    Mensaje1.ContentType := 'multipart/alternative';

    Button4.Enabled := False;

    try
      if not smtp.Connected then
        smtp.Connect;

      smtp.Send(Mensaje1);
    finally
      Button4.Enabled := true;
    end;
  end;

  if seguridad.keyvalue = 2 then
  BEGIN

    IdSSLIOHandlerSocketOpenSSL.Host := txt_servidor.Text;
    IdSSLIOHandlerSocketOpenSSL.Port := StrToInt(txt_puerto.Text);
    IdSSLIOHandlerSocketOpenSSL.SSLOptions.Method := sslvTLSv1_2;
    IdSSLIOHandlerSocketOpenSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
    Mensaje1.ContentType := 'multipart/alternative';

    smtp.Username := txt_mail.Text;
    smtp.Password := txt_pass.Text;

    Button4.Enabled := False;

    try
      if not smtp.Connected then
        smtp.Connect;

      smtp.Send(Mensaje1);
    finally
      Button4.Enabled := true;
    end;
  END;

  if seguridad.keyvalue = 3 then
  begin
    IdSSLIOHandlerSocketOpenSSL.Host := txt_servidor.Text;
    IdSSLIOHandlerSocketOpenSSL.Port := StrToInt(txt_puerto.Text);
    IdSSLIOHandlerSocketOpenSSL.SSLOptions.Method := sslvTLSv1_2;
    IdSSLIOHandlerSocketOpenSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
    smtp.UseTLS := utUseExplicitTLS;
    try
      if not smtp.Connected then
        smtp.Connect;

      smtp.Send(Mensaje1);
    finally

    end;
  end;
  smtp.Disconnect;
  Mensaje1.Free;
end;

end.
