unit UFrmRegistra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, FileCtrl, ExtCtrls,
  ComCtrls, Menus, ShellAPI, Db,  DrLabel, jpeg, Encryp, Vcl.Imaging.pngimage, IniFiles, DCPcrypt2, DCPrc4, DCPsha512,
  System.NetEncoding;

  type
  Lic = record
     Tipo:string;
     Fecha_ini:string;
     Fecha_fin:string;
     Nombre:string;
     Serial_HD:string;
  end;

  TFrmRegistra = class(TForm)
    Label7: TLabel;
    PLicencia: TPanel;
    Bevel1: TBevel;
    Image1: TImage;
    Panel2: TPanel;
    Label2: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    BitBtn2: TBitBtn;
    BotonRegistra: TBitBtn;
    PCarga: TPanel;
    Pbar: TProgressBar;
    ImgBO: TImage;
    ImgRPT: TImage;
    DCP_sha5121: TDCP_sha512;
    DCP_rc41: TDCP_rc4;
    procedure CancelBtnClick(Sender: TObject);
    procedure BotonSalirClick(Sender: TObject);
    procedure Label8Click(Sender: TObject);
    Function FnRegistrado(producto:string):boolean;
    Procedure SeparaLlave(licencia:string);
    function NumeroAleatorio:integer;
    procedure FormCreate(Sender: TObject);
    //Function FnBuscaFecha:string;
  private
    { Private declarations }
  public
    { Public declarations }
end;

const
  NomArchOculto:string = 'º¢•∏Æ®¯˘ÂØßß'; {'winsec32.dll' xor $CB }
  //Para llenar el Archivo con Basura y sea menos visible en caso que se abra el Archivo Winsec32.dll
  s1='MZê       ˇˇ  ∏       @                                   Ä   ∫ ¥	Õ!∏LÕ!This program cannot be run in DOS mode.';
  s2='$       PE  L uú\5        ‡ !                                                                                     ';
  s3=' 6         Y      P    ¬y                    Ä     1Î               ';
  s4='                                                                                        ';
  s5='¿Â{0m ‰{pl`GPM    [bx5bxEbx¯bxÎbxãbxjbxbx9bxTbxãbx    RtlGetNtProductType ntdll.dll   %d  .%d Counter - %lu';
  s6='OBJECT IDENTIFIER -     snmpdbg.log w   %s  NUL SNMP    SYSTEM\CurrentControlSet\Services\SNMP\Parameters\ValidCommunities';
  s7=' SYSTEM\CurrentControlSet\Services\SNMP\Parameters\TrapConfiguration SYSTEM\CurrentControlSet\Services\SNMP\Parameters\EnableAuthenticationTraps snmp-trap udp SNMP: TRAP: processing ipx trap destination';
  s8='printf  õputchar risprint Sfprintf Rfopen o __p__iob  Jfflush  ◊vsprintf  ≠sprintf Éisxdigit';
  s9='strncmp MSVCRT.dll  WSOCK32.dll n DeregisterEventSource yReportEventA uRegisterEventSourceA';
  s10='etProcAddress  ©LoadLibraryA  W DisableThreadLibraryCalls `GetVersionExA XGetTickCount  QSetLastError  ‹OutputDebugStringA  oGlobalFree  hGlobalAlloc vGlobalReAlloc 	ReleaseMutex  ®WaitForSingleObject = CreateMutexA  ¨';
  s11='WideCharToMultiByte ÀMultiByteToWideChar KERNEL32.dll ¢_4    ˛A     x@  A  ∞A';
  s12='tilPrintAsnAny SnmpUtilPrintOid SnmpUtilStrlenW SnmpUtilUnicodeToAnsi SnmpUtilVarBindCpy SnmpUtilVarBindFree SnmpUtilVarBindListCpy SnmpUtilVarBindListFree     ';
  s13='     7                                   7                     P¬y   8P¬y   hP¬y   òP¬yd¬y ¬y‹¬y    "‚ˇˇWSˇvˇt$Ë˝ˇˇ_^[¬';
  s14=' UãÏSVãuçEWã}PçEã]Pˇ7ˇ6SËu˝ˇˇÖ¿t%ãEãUãMjàã⁄âHÉ` âXç )—X_^[]¬ ˇt$ˇt$ ';
  s15=' UãÏÉÏSVçEËWPçEPçEPj0Ë‚  Ö¿tlãEÏâE¯ãEâE¸çEËPçE¸PçE¯PjËø  Ö¿tIãEÏã]Ö¿âtjˇ$¬y3¿Î1çEËPçE¸PçE¯PjËê  Ö¿ ˇÖ¿Ñ  j[Vfâ]‰Ëc  VfâEÊËâ  çu‰ç}ƒâEËj •••SS•Ëm  É¯ˇ£tS¬ytçMƒjQPËQ  Ö¿u«E¯   3¿ç}‰´´´f';
  s16='ReleaseMutex  ®WaitForSingleObject = CreateMutexA  ¨WideCharToMultiByte ÀMultiByteToWideChar KERNEL32.dll      †¢_4    ˛A     x@  A  ∞A VVÎ#Pçç‘˛ˇˇçE¸âM¸PjhP ¿Îjj j ÎjWWhM ¿ËÎ˘ˇˇ3¿Î∫UãÏÅÏ   Sã] çD0Pˇ3Ëõ';
  s17='ÍˇˇÖ¿âujˇ$¬y3¿Î7ã»3¿É˛sã÷ÎjZ;¬s äU¡mà@Î„É˛vÄa WSVˇuË˛ˇˇ_^[]¬ UãÏÉÏSã]Vã';
  s18='uçEÙWPçE¯Pˇ3ˇ6ˇuËs˛ˇˇÉ¯u|Ä}ArÄ}CwãM¯É˘ÎãM¯É˘vjˇ$¬y3¿ÎTããEÙç<äÄ‚Äˆ⁄“Ée Ö…âU¸vãUã]¸¡„∂:”ˇE9MâU¸rÊã]ã';
  s19=' ˇ run-time error   R6002 - floating-point support not loaded';
  s20='ËÛ˛Ë±ˇËÉˇ3€¿tã¯∏	 Ä=Mu∏ ¯W∞π" ÚÆà]ˇXSPöˇˇ  ∏ˇ Pöˇˇ   QWˆGtfËÍ ã˛ã®t+»IAAãwˆtOŒs	3¿∫ˇ„3ÎBËÁ é¿&°é = t∫ Ä;–r—Íu¯Î"É˙r—‚ã¬Hã–¡s3¿˜“#¬RË. Zs';
  s21='É˙t∏';
  //InformaciÛn que ser· almacenada en archivo reg.inf para despistar
  Op1='˙˘¯ˇ˛˝¸ÛÚ˚%';
  Op2='™©®ØÆ≠¨£&';


var
  FrmRegistra: TFrmRegistra;
  ArchOculto:TextFile;
  ArOp:TextFile;
  Registrado,Registrado2:Boolean;
  Arch,St,St2:string;
  SerialEnc:string;
  DWin,Directorio:String;
  LlaveLic:Lic;

  function NSerialHd(Texto:string):string;
  function EncWin(Serial:String):Integer;//FunciÛn que entrega AsociaciÛn de N˙meros y Letras en SÛlo N˙meros
  function EncOrga(Texto:String):String; //FunciÛn que entrega la Suma de los Caracteres del Num Serial
  function EncHd(Texto:String):Integer;  //FunciÛn que entrega la suma de los caracteres del Num Serial
  function NumOrga(NEnc:String):Integer; //FunciÛn que transforma caracteres de la funcion EncOrga a Numeros
  function LLave(NWindows,NORga,SerialHD:Integer):Integer; //FunciÛn que encripta la LLave
  function EncLLave(Passw:Integer):String; //FunciÛn que entrega la LLave encriptada

implementation

uses shared, DmBD;

{$R *.DFM}

function EncLLave(Passw:Integer):String;
var
  SWin:String;
  i:Integer;
begin

  SWin:='';

  for i:=0 to Length(FrmREgistra.Edit2.Text)
  do  SWin:=SWin+chr(byte(FrmREgistra.Edit2.Text[i]) xor $DA);

  EncLLave:=SWin;

end;

function NSerialHd(Texto:string):String;
var

  VolumeSerialNumber, MaximumComponentLength, FileSystemFlags : DWORD;

  SerialNumber: string;

  Volumen:PChar;

  indice:integer;

begin

   SerialEnc:='';

   Volumen:=PCHAR(Texto);

   GetVolumeInformation(Volumen,
                        nil,
                        0,
                        @VolumeSerialNumber,
                        MaximumComponentLength,
                        FileSystemFlags,
                        nil,
                        0);

   SerialNumber := IntToHex(HiWord(VolumeSerialNumber), 4) +
                   '-' +
                   IntToHex(LoWord(VolumeSerialNumber), 4);

   for indice:=0 to Length(SerialNumber)
   do  SerialEnc:=SerialEnc+chr(byte(SerialNumber[indice]) xor $CB);

   NSerialHD:=SerialNumber;

end;

function EncOrga(Texto:String):String;
var

  Indice:Integer;
  Tmp:String;

begin

   Tmp:='';

   for Indice:=1 to Length(Texto)
   do  Tmp:=Tmp + chr(byte(Texto[Indice])*25 xor $CB); //Encriptando Nombre de OrganizaciÛn

   EncOrga:=Tmp;

end;

function EncWin(Serial:String):Integer;
var

   Num:Array[1..100] of integer;

   IndiceN, IndiceL, Indice, Numero, Code, Indice2, Num4 : integer;

   Letras:Array[1..100] of string;

   Numero2, Numero3, Paso : string;

   C:Char;

begin

   IndiceN := 1;
   IndiceL := 1;

   for Indice := 1 to Length(Serial) do begin

      Val(Serial[Indice],Numero,Code);   //Ver si es numero o letra

      if Code <> 0 then begin

         Letras[IndiceL] := Serial[Indice]; //Dejando en Arreglo de Letras
         Inc(IndiceL);

      end
      else begin

         Num[IndiceN] := Numero;  //Dejando en arreglos de N˙meros
         inc(IndiceN);

      end;

   end;

   Numero2 := '';

   for Indice2 := 1 to IndiceL-1 do begin

      Paso    := Letras[Indice2];
      C       := Paso[1];
      Numero2 := Numero2+IntToStr((Ord(C)+23)*(Trunc(356869/69))-6); //Transformando letras en n˙mero

   end;

   Inc(Indice2);

   for Indice := 1 to IndiceN-1
   do  Numero2 := Numero2+IntToStr(Num[Indice]*893);

   Numero3 := '';

   for Indice := 1 to Length(Numero2)
   do  Numero3 := Numero3+Numero2[Indice];

   Num4 := 0;

   for Indice := 1 to Length(Numero3)
   do  Num4 := Num4+StrToInt(Numero3[Indice]);

   EncWin := Num4;    //Todo el numero serial de windows encriptado

end;

function EncHd(Texto:String):Integer;
var

   Num, Num2, Indice, Numero, Code, Indice2 : integer;

begin

   Num  := 0;
   Num2 := 0;

   for Indice := 1 to Length(Texto) do begin

      Val(Texto[Indice],Numero,Code);

      if   Code <> 0
      then Num  := Num+Ord(Texto[Indice])
      else Num2 := Num2+Numero;

   end;

   EncHD := Num+Num2+62; //Ecriptando num. Serial de Disco Duro

end;

function NumOrga(NEnc:String):Integer;
var
  K,Num:Integer;
begin

   Num := 0;

   for K := 1 to Length(NEnc)
   do  Num := Num+Ord(NEnc[K]);

   NumOrga := Num;

end;

function LLave(NWindows,NORga,SerialHD:Integer):Integer;
var
  Clave:Integer;
begin

   LLave:=(NWindows+NORga+SerialHD)*397856; //Aqui est· la llave

end;

procedure TFrmRegistra.CancelBtnClick(Sender: TObject);
begin
  Close;
end;


procedure TFrmRegistra.BotonSalirClick(Sender: TObject);
begin
  Application.terminate;
end;

procedure TFrmRegistra.Label8Click(Sender: TObject);
begin
    ShellExecute(GetDesktopWindow, 'open', 'http://www.methodo.cl', nil, nil, 0);
end;


Procedure TFrmRegistra.SeparaLlave(licencia:string);
var
   Variable:string;
   i,j:integer;
begin

   Variable := '';

   j := 1;

   for i := 1 to Length(licencia) do

   if copy(licencia,i,1) = '/' then begin

      case j of

         1:
         begin

            LlaveLic.Tipo:=Variable;
            Variable:='';

         end;

         2:
         begin

            LlaveLic.Fecha_ini:=Variable;
            Variable:='';

         end;

         3:
         begin

            LlaveLic.Fecha_fin:=Variable;
            Variable:='';

         end;

         4:
         begin

            LLaveLic.Nombre:=Variable;
            Variable:='';

         end;

      end;

      j := j+1;

   end
   else Variable := Variable + copy(licencia,i,1);

   if   j = 5
   then LlaveLic.Serial_HD:=Variable;

end;

function TFrmRegistra.NumeroAleatorio:integer;
var
  entero:integer;
begin
    Randomize;
    entero:=1+Random(99999);
    NumeroAleatorio:=entero;
end;

Function TFrmRegistra.FnRegistrado(producto:string):boolean;
const
  //SubDir:string='ó∏≤∏øÆ¶'; // \system
  SubDir:string='∏≤∏øÆ¶';    //system
var

  i:Integer;

  St, St2, S, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, Vol,
  SerialHD, SerialH, Password, CurDir, Licencia, ClaveLicencia, FechaReal, Mensaje, EstadoBO, EstadoEncrip, EstadoRPT,
  EstadoLIC : string;

  ExistDirec, ExisteArchLicencia, sigue, TiraMensaje, InsertaConeccion : boolean;

  F1, F2, F3 : TDateTime;

  Diferencia : real;

  Posicion, Largo, solo_numero, MaxLic, RptEjecucion, BOEjecucion : integer;

begin

   PC_NAME     := NombrePC;
   Registrado  := False;
   Registrado2 := False;

   St  := NomArchOculto;

   for i := 1 to Length(St)
   do  St[i] := chr(byte(St[i]) xor $CB);

   St2 :=  SubDir;

   for i := 1 to Length(St2)
   do  St2[i] := char(byte(St2[i]) xor $CB); { for example, $AA }

   //DWin := St2; // c:\Windows\system

   DWin       := '';
   Directorio := DWin+St2;

   FrmRegistra.PCarga.visible := true;

   St := NomArchOculto;

   for i :=  1 to Length(St)
   do  St[i]  :=  chr(byte(St[i]) xor $CB);

   Registrado  := False;
   Registrado2 := False;

   Arch := '\'+Directorio+'\'+St;    // Eventualmente C:\windows\system\winsec32.dll

   AssignFile(ArchOculto,Arch);
      {$I-}
   Reset(ArchOculto);
      {$I+}

   if IOResult <> 0 then begin

      AssignFile(ArchOculto,St);
         {$I-}
      Reset(ArchOculto);
         {$I+}

      if IOResult <> 0 then begin

         frmRegistra.Plicencia.visible := true;
         frmRegistra.PCarga.visible := false;
         ExisteArchLicencia := false;

      end
      else ExisteArchLicencia := true;

   end
   else ExisteArchLicencia := true;

   if (ExisteArchLicencia) then begin

      //Extrayendo informaciÛn
      ReadLn(ArchOculto,a1);
      ReadLn(ArchOculto,a2);
      ReadLn(ArchOculto,a3);
      ReadLn(ArchOculto,a4);
      ReadLn(ArchOculto,a5);
      ReadLn(ArchOculto,a6);
      ReadLn(ArchOculto,a7);
      ReadLn(ArchOculto,Password);   //Leyendo Llave encriptada
      ReadLn(ArchOculto,a8);
      ReadLn(ArchOculto,a9);
      ReadLn(ArchOculto,a10);
      ReadLn(ArchOculto,a11);
      ReadLn(ArchOculto,SerialH);  //Leyendo Serial de Disco Duro
      ReadLn(ArchOculto,a12);
      ReadLn(ArchOculto,a13);
      ReadLn(ArchOculto,a14);
      ReadLn(ArchOculto,a15);
      ReadLn(ArchOculto,a16);
      ReadLn(ArchOculto,a17);
      ReadLn(ArchOculto,a18);
      ReadLn(ArchOculto,a19);
      ReadLn(ArchOculto,a20);
      ReadLn(ArchOculto,a21);

      sigue := true;
      i := 1;

      while sigue do begin

         if   copy(Password,i,1) = '$'
         then sigue := false
         else Licencia := Licencia+copy(Password,i,1);

         i := i+1;

      end;

      Licencia := Trim(Licencia);
      {
      Encriptador.Input  := Licencia;
      Encriptador.Action := atDecryption;
      Encriptador.Execute;

      ClaveLicencia := Encriptador.Output;
      }
      SeparaLlave(ClaveLicencia);

      FormatSettings.DateSeparator   :=  '-';
      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

      FechaReal := DateToStr(date);

      InsertaConeccion := False;
      Vol := 'C:\';
      SerialHd := NSerialHD(Vol);

      if SerialHD = LlaveLic.Serial_HD then begin

         Registrado := True;

         FormatSettings.DateSeparator   :=  '-';
         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         F1 := EncodeDate(strtoint(Copy(LlaveLic.Fecha_ini,7,4)),
                          strtoint(Copy(LlaveLic.Fecha_ini,4,2)),
                          strtoint(Copy(LlaveLic.Fecha_ini,1,2)));

         F2 := EncodeDate(strtoint(Copy(LlaveLic.Fecha_fin,7,4)),
                          strtoint(Copy(LlaveLic.Fecha_fin,4,2)),
                          strtoint(Copy(LlaveLic.Fecha_fin,1,2)));

         F3 := EncodeDate(strtoint(Copy(FechaReal,7,4)),
                          strtoint(Copy(FechaReal,4,2)),
                          strtoint(Copy(FechaReal,1,2)));

         if (F3 >= F1) and (F3<=F2) then begin

            Registrado  := True;
            Diferencia  :=  F2 - F3;
            TiraMensaje := False;

            if (Diferencia <= 15) and (Diferencia <> 0) then begin

               TiraMensaje := True;
               Mensaje := 'Faltan '+FloatToStr(Diferencia)+' dÌas para que finalice su licencia';

            end
            else
            if Diferencia = 0 then begin

               TiraMensaje := True;
               Mensaje := '         HOY VENCE SU LICENCIA DE METHODO';

            end;

            If TiraMensaje then begin

               Application.Title := 'METHODO S.A.';

               ShowMessage(Mensaje
                         + chr(13)
                         + 'Por Favor cont·ctese con un ejecutivo de ventas'
                         + CHR(VK_RETURN)
                         + 'www.methodo.cl - info@methodo.cl - +56 2 5951967');

            end;

         end
         else begin

            Application.Title := 'METHODO S.A';

            ShowMessage('        Software fuera de periodo de vigencia'
                      + CHR(VK_RETURN)
                      + 'Por Favor cont·ctese con un ejecutivo de ventas'
                      + CHR(VK_RETURN)
                      + 'www.methodo.cl - info@methodo.cl - +56 2 5951967'
                      + CHR(VK_RETURN)
                      + '                         EjecuciÛn Finalizada');

            Halt;

         end;

         if   producto = 'BACKOFFICE'
         then ImgBO.Visible := True
         else ImgRPT.Visible := True;

         TIPO_EASYPOS := LlaveLic.Tipo;

      end
      else begin

          Application.Title := 'METHODO S.A.';

          ShowMessage('                        Software No Licenciado'
                    + CHR(VK_RETURN)
                    + 'Por Favor cont·ctese con un ejecutivo de ventas'
                    + CHR(VK_RETURN)
                    + 'www.methodo.cl - info@methodo.cl - +56 2 5951967'
                    + CHR(VK_RETURN)
                    + '                         EjecuciÛn Finalizada');

          Halt;

      end;

      CloseFile(ArchOculto);

   end;

   //Verfico existencia archvio distractor
   GetDir(0,CurDir);
   CurDir := CurDir+'\reg.inf';

   AssignFile(ArOp,CurDir);
      {$I-}
   Reset(ArOp);
      {$I+}

   if IOResult = 0 then begin

      CloseFile(ArOp);
      Registrado2 := True;

   end;

   if   (Registrado and Registrado2)
   then FnRegistrado := true
   else FnRegistrado := false;

end;

procedure TFrmRegistra.FormCreate(Sender: TObject);
var

   Archivo : TIniFile;

   encoder : TBase64Encoding;

   sClaveBD, Puerto, TipoConexion, sClaveBD_Decriptada : string;

   Conexion : integer;

begin

   if FileExists('Config.ini') then begin

      Archivo := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Config.ini');

      ModuloBD.sip         := Archivo.ReadString('CONEXION', 'IP', '');
      ModuloBD.sdatasource := archivo.ReadString('CONEXION', 'DATA_SOURCE', '');
      ModuloBD.sPassword   := archivo.ReadString('CONEXION', 'PASSWORD', '');
      Puerto               := archivo.ReadString('CONEXION', 'PUERTO', '');
      TipoConexion         := archivo.ReadString('CONEXION', 'STRING_CONEXION', '');

      ModuloBD.bd_sqlserver.Connected := False;

      encoder := TBase64Encoding.Create();

      sClaveBD_Decriptada := encoder.Decode(ModuloBD.sPassword);

      ModuloBD.sClaveBD := sClaveBD_Decriptada;

      encoder.Free;

      ModuloBD.bd_sqlserver.ConnectionString := 'Provider=SQLNCLI11;Persist Security Info=False;User ID=sa;Password='+sClaveBD_Decriptada+';Initial Catalog='+ModuloBD.sdatasource+';Data Source='+ModuloBD.sip+';TrustServerCertificate=Yes;';

      ModuloBD.bd_sqlserver.CommandTimeout    := 0;

      ModuloBD.bd_sqlserver.ConnectionTimeout := 0;

      ModuloBD.bd_sqlserver.Connected := True;


      ModuloBD.sip_inosoft    := archivo.ReadString('CONEXION', 'IP_INOSOFT', '');
      ModuloBD.sdatasourceino := archivo.ReadString('CONEXION', 'DATA_SOURCE_INOSOFT', '');

      ModuloBD.bd_sqlserver_Inosoft.Connected := False;

      ModuloBD.bd_sqlserver_Inosoft.DefaultDatabase := ModuloBD.sdatasourceino;

      ModuloBD.bd_sqlserver_Inosoft.ConnectionString := 'Provider=SQLNCLI11;Persist Security Info=False;User ID=sa;Password='+sClaveBD_Decriptada+';Initial Catalog='+ModuloBD.sdatasourceino+';Data Source='+ModuloBD.sip_inosoft+';TrustServerCertificate=Yes;';

      ModuloBD.bd_sqlserver_Inosoft.CommandTimeout    := 0;

      ModuloBD.bd_sqlserver_Inosoft.ConnectionTimeout := 0;

      ModuloBD.bd_sqlserver_Inosoft.Connected := True;

   end
   else begin

      ModuloBD.bd_sqlserver.Connected := False;

      ModuloBD.bd_sqlserver.Connected := true;

      ModuloBD.bd_sqlserver_Inosoft.Connected := False;

      ModuloBD.bd_sqlserver_Inosoft.Connected := True;

   end;


end;

end.
