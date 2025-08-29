unit UFrmRegistra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, FileCtrl, ExtCtrls, ComCtrls, Menus, ShellAPI, Db,
  DBTables, RegInfo, RegIxInf, SysInfo, DrLabel, jpeg, NetInfo;

type
  TFrmRegistra = class(TForm)
    Label7: TLabel;
    Sistema: TTable;
    SistemaNombre: TStringField;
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
    Image2: TImage;
    Label8: TLabel;
    Pbar: TProgressBar;
    vSysInfo: TSysInfo;
    Image3: TImage;
    NetInfo: TNetInfo;
    procedure CancelBtnClick(Sender: TObject);
    procedure BotonGenLLaveClick(Sender: TObject);
    procedure BotonSalirClick(Sender: TObject);
    procedure Label8Click(Sender: TObject);
    procedure FormCreate1(Sender: TObject);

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

  function NSerialHd(Texto:string):string;
  function EncWin(Serial:String):Integer;//FunciÛn que entrega AsociaciÛn de N˙meros y Letras en SÛlo N˙meros
  function EncOrga(Texto:String):String; //FunciÛn que entrega la Suma de los Caracteres del Num Serial
  function EncHd(Texto:String):Integer;  //FunciÛn que entrega la suma de los caracteres del Num Serial
  function NumOrga(NEnc:String):Integer; //FunciÛn que transforma caracteres de la funcion EncOrga a Numeros
  function LLave(NWindows,NORga,SerialHD:Integer):Integer; //FunciÛn que encripta la LLave
  function EncLLave(Passw:Integer):String; //FunciÛn que entrega la LLave encriptada


function FnRegistrado:boolean;

implementation


{$R *.DFM}

function EncLLave(Passw:Integer):String;
var
  SWin:String;
  i:Integer;
begin
  SWin:='';
  for i:=0 to Length(FrmREgistra.Edit2.Text) do
    SWin:=SWin+chr(byte(FrmREgistra.Edit2.Text[i]) xor $DA);
  EncLLave:=SWin;
end;

function NSerialHd(Texto:string):String;
var
  VolumeSerialNumber : DWORD;
  MaximumComponentLength : DWORD;
  FileSystemFlags : DWORD;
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
  for indice:=0 to Length(SerialNumber) do
       SerialEnc:=SerialEnc+chr(byte(SerialNumber[indice]) xor $CB);
  NSerialHD:=SerialNumber;
end;

function EncOrga(Texto:String):String;
var
  Indice:Integer;
  Tmp:String;
begin
  Tmp:='';
  for Indice:=1 to Length(Texto) do
      Tmp:=Tmp + chr(byte(Texto[Indice])*25 xor $CB); //Encriptando Nombre de OrganizaciÛn
  EncOrga:=Tmp;
end;

function EncWin(Serial:String):Integer;
var
  Num:Array[1..100] of Integer;
  IndiceN,IndiceL:Integer;
  Letras:Array[1..100] of String;
  Numero2,Numero3:String;
  C:Char;
  Paso:String;
  Indice,Numero,Code,Indice2,Num4:Integer;
begin
    IndiceN:=1;
    IndiceL:=1;
    for Indice:=1 to Length(Serial) do
      begin
         Val(Serial[Indice],Numero,Code);   //Ver si es numero o letra
         if Code <> 0 then
           begin
             Letras[IndiceL]:=Serial[Indice]; //Dejando en Arreglo de Letras
             Inc(IndiceL);
           end
         else
           begin
              Num[IndiceN]:=Numero;  //Dejando en arreglos de N˙meros
              Inc(IndiceN);
           end;
      end;
    Numero2:='';
    for Indice2:=1 to IndiceL-1 do
     begin
        Paso:=Letras[Indice2];
        C:=Paso[1];
        Numero2:=Numero2+IntToStr((Ord(C)+23)*(Trunc(356869/69))-6); //Transformando letras en n˙mero
     end;
    Inc(Indice2);
    for Indice:=1 to IndiceN-1 do
        Numero2:=Numero2+IntToStr(Num[Indice]*893);
    Numero3:='';
    for Indice:=1 to Length(Numero2) do
        Numero3:=Numero3+Numero2[Indice];
    Num4:=0;
    for Indice:=1 to Length(Numero3) do
        Num4:=Num4+StrToInt(Numero3[Indice]);
    EncWin:=Num4;    //Todo el numero serial de windows encriptado
end;

function EncHd(Texto:String):Integer;
var
  Num,Num2:Integer;
  Indice,Numero,Code,Indice2:Integer;
begin
   Num:=0;
   Num2:=0;
   for Indice:=1 to Length(Texto) do
    begin
      Val(Texto[Indice],Numero,Code);
         if Code <> 0 then
            Num:=Num+Ord(Texto[Indice])
         else
            Num2:=Num2+Numero;
    end;
   EncHD:=Num+Num2+62; //Ecriptando num. Serial de Disco Duro
end;

function NumOrga(NEnc:String):Integer;
var
  K,Num:Integer;
begin
  Num:=0;
  for K:=1 to Length(NEnc) do
     Num:=Num+Ord(NEnc[K]);
  NumOrga:=Num;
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

procedure TFrmRegistra.BotonGenLLaveClick(Sender: TObject);
var
  tmp:string;
  Paso:String;
  i:Integer;
  strTmp:String;
  intTmp:Integer;
  lngTmp:Extended;
  sumTmp,NOrga:Integer; //TransformaciÛn de Caracter a N˙mero
  checkDigit:String;
  mSerial:Extended;
  Organizacion:String;
  NWindows,Clave,Pass,Code:Integer;
  Vol,SerialHD,Password,CurDir:String;
begin
   St :=NomArchOculto;
   for i:= 1 to Length(St) do
      St[i] := chr(byte(St[i]) xor $CB);
   Registrado:=False;
   Registrado2:=False;
   Arch:=Directorio+'\'+St;    // C:\windows\system\winsec32.dll
       { TODO : Validar la empresa registrada para el proceso }
    if Edit1.Text='' then
     begin
       ShowMessage('Ingrese OrganizaciÛn');
       Edit1.SetFocus;
     end
   else
     if Edit2.Text='' then
       begin
         ShowMessage('Ingrese N˙mero Serial de Windows de la OrganizaciÛn');
         Edit2.SetFocus;
       end
     else
         begin
           Sistema.Open;
           Organizacion:=EncOrga(SistemaNombre.AsString); //Encriptando
           If (StrComp(pchar(SistemaNombre.AsString),pchar(Edit1.text))<>0) then begin
             showmessage('Nombre de la Organizacion no coincide con registro');
             exit;
           end;
           NWindows:=EncWin(vSysInfo.ProductId);   //ObtenciÛn del ProductId de Windows
           NOrga:=NumOrga(Organizacion);
           Vol:='C:\';
           SerialHd:=NSerialHD(Vol);
           Clave:=LLave(NWindows,NOrga,EncHD(SerialHD)); //obteniendo llave
           Val(Edit2.Text,Pass,Code);
           if Code <> 0 then
             ShowMessage('Error al Ingresar LLave o Password, ingrese sÛlo n˙meros')
           else
             begin
               if Clave = StrToInt(Edit2.Text) then
                 begin
                    Password:=EncLLave(StrToInt(Edit2.Text)); //Para encriptar la LLave
                    AssignFile(ArchOculto,Arch);
                    {$I-}
                    Rewrite(ArchOculto);
                    {$I+}
                    if IOResult <> 0 then begin
                      AssignFile(ArchOculto,St);
                      {$I-}
                      Rewrite(ArchOculto);
                      {$I+}
                    end;
                    WriteLn(ArchOculto,s1);
                    WriteLn(ArchOculto,s2);
                    WriteLn(ArchOculto,s3);
                    WriteLn(ArchOculto,s4);
                    WriteLn(ArchOculto,s5);
                    WriteLn(ArchOculto,s6);
                    WriteLn(ArchOculto,s7);
                    WriteLn(ArchOculto,Password+'     '+'œÄÄá˜Äá˜åÃ˜˜˜˜ÄxxÃ«ÄÄá˜Äá˜˜¸Ãw˜˜ÄxxÃ»ÄÄá˜Ä˜˜˜˜¸Ã«˜ÄxÃÃ'); //Encriptando la LLAVE
                    WriteLn(ArchOculto,s8);
                    WriteLn(ArchOculto,s9);
                    WriteLn(ArchOculto,s10);
                    WriteLn(ArchOculto,s11);
                    WriteLn(ArchOculto,SerialEnc); //Grabando N˙mero Serial Del Disco Duro
                    WriteLn(ArchOculto,s12);
                    WriteLn(ArchOculto,s13);
                    WriteLn(ArchOculto,s14);
                    WriteLn(ArchOculto,s15);
                    WriteLn(ArchOculto,s16);
                    WriteLn(ArchOculto,s17);
                    WriteLn(ArchOculto,s18);
                    WriteLn(ArchOCulto,S19);
                    WriteLn(ArchOCulto,S20);
                    WriteLn(ArchOCulto,S21);
                    Flush(ArchOculto);
                    CloseFile(ArchOculto);
                    FileSetAttr(Arch,faHidden);
                    Sistema.Close;
                    GetDir(0,CurDir);
                    CurDir:=CurDir+'\reg.inf';
                    //Grabando Archivo con datos Falsos
                    AssignFile(ArOp,CurDir);
                    {$I-}
                    Rewrite(ArOp);
                    {$I+}
                    WriteLn(ArOp,op1);
                    WriteLn(ArOp,op2);
                    CloseFile(ArOp);  //Cerrando archivo para despistar
                    FileSetAttr(CurDir,faHidden);
                    Showmessage('           Licenciamiento exitoso!'
                        +CHR(VK_RETURN)+'Por favor, vuelva a iniciar el programa');
                    Close;
                 end
               else
                 begin
                   ShowMessage('Error de informaciÛn para Licenciar el Programa'
                     +CHR(VK_RETURN)
                     +'Por Favor cont·ctese con un ejecutivo de ventas'
                     +CHR(VK_RETURN)
                     +'www.methodo.cl - info@methodo.cl - '
                     +CHR(VK_RETURN)
                     + '                         EjecuciÛn Finalizada');
                   Application.Terminate;
                 end;
             end;
         end;
end;

procedure TFrmRegistra.BotonSalirClick(Sender: TObject);
begin
  Application.terminate;
end;

procedure TFrmRegistra.Label8Click(Sender: TObject);
begin
    ShellExecute(GetDesktopWindow, 'open', 'http://www.methodo.cl', nil, nil, 0);
end;

procedure TFrmRegistra.FormCreate1(Sender: TObject);
const
  //SubDir:string='®Òóú¢•Ø§º∏ó∏≤∏øÆ¶';
  SubDir:string='ó∏≤∏øÆ¶'; // \system
var
  i:Integer;
  St,St2,S: String;
  a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21:String;
  Vol,SerialHD,SerialH:String;
  Password:String[10];
  ExistDirec:Boolean;
  CurDir:String;
begin
   St2:= SubDir;
   for i:= 1 to Length(St2) do
     St2[i] := char(byte(St2[i]) xor $CB); { for example, $AA }
   //DWin:=St2; // c:\Windows\system
   DWin:=vSysInfo.SystemRoot;
   Directorio:=DWin+St2;
   St :=NomArchOculto;
   for i:= 1 to Length(St) do
      St[i] := chr(byte(St[i]) xor $CB);
   Registrado:=False;
   Registrado2:=False;
   Arch:=Directorio+'\'+St;    // Eventualmente C:\windows\system\winsec32.dll
   AssignFile(ArchOculto,Arch);
   {$I-}
   Reset(ArchOculto);
   {$I+}
   if IOResult <> 0 then     begin
       AssignFile(ArchOculto,St);
      {$I-}
       Reset(ArchOculto);
       {$I+}
       if IOResult <> 0 then
//        PageControl1.ActivePage:=Licencia;
     end
   else
     begin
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
       Vol:='C:\';
       SerialHd:=NSerialHD(Vol);
       if SerialEnc = SerialH then    //Verifica que el num. Serial de Disco Duro C: , se igual a la que se utilizÛ para la licencia
         Registrado:=True
       else
         begin
          Application.Title:='METHODO LIMITADA';
          ShowMessage('                        Software No Licenciado'
          +CHR(VK_RETURN)
          +'Por Favor cont·ctese con un ejecutivo de ventas'
          +CHR(VK_RETURN)
          +'www.methodo.cl - info@methodo.cl - +56 2 5531156'
          +CHR(VK_RETURN)
          + '                         EjecuciÛn Finalizada');
          Application.Terminate;
         end;
        CloseFile(ArchOculto);
     end;
    GetDir(0,CurDir);
    CurDir:=CurDir+'\reg.inf';
    AssignFile(ArOp,CurDir);
    {$I-}
    Reset(ArOp);
    {$I+}
    if IOResult = 0 then
      begin
        CloseFile(ArOp);
        Registrado2:=True;
      end
    else
      PLicencia.visible:=true;
end;

Function FnRegistrado:boolean;
const
  SubDir:string='ó∏≤∏øÆ¶'; // \system

var
  i:Integer;
  St,St2,S: String;
  a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21:String;
  Vol,SerialHD,SerialH:String;
  Password:String[10];
  ExistDirec,ExisteArchLicencia:Boolean;
  CurDir:String;
begin
{   St :=NomArchOculto;
   for i:= 1 to Length(St) do
      St[i] := chr(byte(St[i]) xor $CB);
   Registrado:=False;
   Registrado2:=False;
   Arch:=Directorio+'\'+St;    // C:\windows\system\winsec32.dll
   AssignFile(ArchOculto,Arch);}

   Registrado:=False;
   Registrado2:=False;
   St :=NomArchOculto;
    for i:= 1 to Length(St) do
       St[i] := chr(byte(St[i]) xor $CB);
   St2:= SubDir;
   for i:= 1 to Length(St2) do
     St2[i] := char(byte(St2[i]) xor $CB); { for example, $AA }
   //DWin:=St2; // c:\Windows\system
   DWin:=frmRegistra.vSysInfo.SystemRoot;
   Directorio:=DWin+St2;
   FrmRegistra.PCarga.visible:=true;
   St :=NomArchOculto;
   for i:= 1 to Length(St) do
      St[i] := chr(byte(St[i]) xor $CB);
   Registrado:=False;
   Registrado2:=False;
   Arch:=Directorio+'\'+St;    // Eventualmente C:\windows\system\winsec32.dll
   AssignFile(ArchOculto,Arch);
   {$I-}
   Reset(ArchOculto);
   {$I+}
   if IOResult <> 0 then
     begin
         AssignFile(ArchOculto,St);
         {$I-}
         Reset(ArchOculto);
         {$I+}
         if IOResult <> 0 then begin
           frmRegistra.Plicencia.visible:=true;
           frmRegistra.PCarga.visible:=false;
           ExisteArchLicencia:=false;
         end
         else
           ExisteArchLicencia:=true;
   end
   else
           ExisteArchLicencia:=true;

   if (ExisteArchLicencia) then
     begin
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
       Vol:='C:\';
       SerialHd:=NSerialHD(Vol);
       if SerialEnc = SerialH then    //Verifica que el num. Serial de Disco Duro C: , se igual a la que se utilizÛ para la licencia
         Registrado:=True
       else
         begin
          Application.Title:='METHODO LIMITADA';
          ShowMessage('                        Software No Licenciado'
          +CHR(VK_RETURN)
          +'Por Favor cont·ctese con un ejecutivo de ventas'
          +CHR(VK_RETURN)
          +'www.methodo.cl - info@methodo.cl - +56 2 5531156'
          +CHR(VK_RETURN)
          + '                         EjecuciÛn Finalizada');
          Application.Terminate;
         end;
        CloseFile(ArchOculto);
     end;
     //Verfico existencia archvio distractor
    GetDir(0,CurDir);
    CurDir:=CurDir+'\reg.inf';
    AssignFile(ArOp,CurDir);
    {$I-}
    Reset(ArOp);
    {$I+}
    if IOResult = 0 then
      begin
        CloseFile(ArOp);
        Registrado2:=True;
      end;
    if (Registrado and Registrado2) then
      FnRegistrado:=true
    else
      FnRegistrado:=false;

end;

end.
