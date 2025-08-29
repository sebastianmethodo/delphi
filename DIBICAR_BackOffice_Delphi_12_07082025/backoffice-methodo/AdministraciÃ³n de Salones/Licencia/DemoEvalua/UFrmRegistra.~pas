unit UFrmRegistra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, FileCtrl, ExtCtrls, ComCtrls, Menus, ShellAPI, Db,
  DBTables, RegInfo, RegIxInf, SysInfo, DrLabel;

type
  TFrmRegistra = class(TForm)
    Label7: TLabel;
    PageControl1: TPageControl;
    Licencia: TTabSheet;
    Methodo: TTabSheet;
    Panel1: TPanel;
    Bevel1: TBevel;
    Image1: TImage;
    Panel2: TPanel;
    Label2: TLabel;
    Label5: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    BotonRegistra: TBitBtn;
    Panel3: TPanel;
    Image2: TImage;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label10: TLabel;
    Label9: TLabel;
    Bevel2: TBevel;
    Sistema: TTable;
    SistemaNombre: TStringField;
    BitBtn2: TBitBtn;
    SysInfo: TSysInfo;
    Label1: TLabel;
    Label4: TLabel;
    DRLabel1: TDRLabel;
    DRLabel2: TDRLabel;
    function NSerialHd(Texto:string):string;
    function EncWin(Serial:String):Integer;//Función que entrega Asociación de Números y Letras en Sólo Números
    function EncOrga(Texto:String):String; //Función que entrega la Suma de los Caracteres del Num Serial
    function EncHd(Texto:String):Integer;  //Función que entrega la suma de los caracteres del Num Serial
    function NumOrga(NEnc:String):Integer; //Función que transforma caracteres de la funcion EncOrga a Numeros
    function LLave(NWindows,NORga,SerialHD:Integer):Integer; //Función que encripta la LLave
    function EncLLave(Passw:Integer):String; //Función que entrega la LLave encriptada
    function DirWindows(var Texto:String):Boolean;
    procedure CancelBtnClick(Sender: TObject);
    procedure BotonGenLLaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BotonSalirClick(Sender: TObject);
    procedure Label8Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Registrado,Registrado2:Boolean;
    Arch:string;
    SerialEnc:string;
end;

const
  NomArchOculto:string = '¼¢¥¸®¨øùå¯§§'; {'winsec32.dll' xor $CB }
  //Para llenar el Archivo con Basura y sea menos visible en caso que se abra el Archivo Winsec32.dll
  s1='MZ       ÿÿ  ¸       @                                   €   º ´	Í!¸LÍ!This program cannot be run in DOS mode.';
  s2='$       PE  L uœ\5        à !                                                                                     ';
  s3=' 6         Y      P    Ây                    €     1ë               ';
  s4='                                                                                        ';
  s5='Àå{0m ä{pl`GPM    [bx5bxEbxøbxëbx‹bxjbxbx9bxTbx‹bx    RtlGetNtProductType ntdll.dll   %d  .%d Counter - %lu';
  s6='OBJECT IDENTIFIER -     snmpdbg.log w   %s  NUL SNMP    SYSTEM\CurrentControlSet\Services\SNMP\Parameters\ValidCommunities';
  s7=' SYSTEM\CurrentControlSet\Services\SNMP\Parameters\TrapConfiguration SYSTEM\CurrentControlSet\Services\SNMP\Parameters\EnableAuthenticationTraps snmp-trap udp SNMP: TRAP: processing ipx trap destination';
  s8='printf  ›putchar risprint Sfprintf Rfopen o __p__iob  Jfflush  ×vsprintf  ­sprintf ƒisxdigit';
  s9='strncmp MSVCRT.dll  WSOCK32.dll n DeregisterEventSource yReportEventA uRegisterEventSourceA';
  s10='etProcAddress  ©LoadLibraryA  W DisableThreadLibraryCalls `GetVersionExA XGetTickCount  QSetLastError  ÜOutputDebugStringA  oGlobalFree  hGlobalAlloc vGlobalReAlloc 	ReleaseMutex  ¨WaitForSingleObject = CreateMutexA  ¬';
  s11='WideCharToMultiByte ËMultiByteToWideChar KERNEL32.dll ¢_4    şA     x@  A  °A';
  s12='tilPrintAsnAny SnmpUtilPrintOid SnmpUtilStrlenW SnmpUtilUnicodeToAnsi SnmpUtilVarBindCpy SnmpUtilVarBindFree SnmpUtilVarBindListCpy SnmpUtilVarBindListFree     ';
  s13='     7                                   7                     PÂy   8PÂy   hPÂy   ˜PÂydÂy ÂyÜÂy    "âÿÿWSÿvÿt$èıÿÿ_^[Â';
  s14=' U‹ìSV‹uEW‹}PE‹]Pÿ7ÿ6Sèuıÿÿ…Àt%‹E‹U‹Mjˆ‹Ú‰Hƒ` ‰X )ÑX_^[]Â ÿt$ÿt$ ';
  s15=' U‹ìƒìSVEèWPEPEPj0èâ  …Àtl‹Eì‰Eø‹Eğ‰EüEèPEüPEøPjè¿  …ÀtI‹Eì‹]…À‰tjÿ$Ây3Àë1EèPEüPEøPjè  …À ÿ…À„  j[Vf‰]äèc  Vf‰Eæè‰  uä}Ä‰Eèj ¥¥¥SS¥èm  ƒøÿ£tSÂytMÄjQPèQ  …ÀuÇEø   3À}ä«««f';
  s16='ReleaseMutex  ¨WaitForSingleObject = CreateMutexA  ¬WideCharToMultiByte ËMultiByteToWideChar KERNEL32.dll       ¢_4    şA     x@  A  °A VVë#PÔşÿÿEü‰MüPjhP Àëjj j ëjWWhM Àèëùÿÿ3ÀëºU‹ìì   S‹] D0Pÿ3è›';
  s17='êÿÿ…À‰ujÿ$Ây3Àë7‹È3Àƒşs‹ÖëjZ;Âs ŠUÁmˆ@ëãƒşv€a WSVÿuèşÿÿ_^[]Â U‹ìƒìS‹]V‹';
  s18='uEôWPEøPÿ3ÿ6ÿuèsşÿÿƒøu|€}Ar€}Cw‹Møƒùë‹Møƒùvjÿ$Ây3ÀëT‹‹Eô<Š€â€öÚÒƒe …É‰Uüv‹U‹]üÁã¶:ÓÿE9M‰Uüræ‹]‹';
  s19=' ÿ run-time error   R6002 - floating-point support not loaded';
  s20='èóşè±ÿèƒÿ3ÛÀt‹ø¸	 €=Mu¸ øW°¹" ò®ˆ]ÿXSPšÿÿ  ¸ÿ Pšÿÿ   QWöGtfèê ‹ş‹¨t+ÈIAA‹wötOÎs	3Àºğÿã3ëBèç À&¡ = tº €;ĞrÑêuøë"ƒúrÑâ‹ÂH‹ĞÁs3À÷Ò#ÂRè. Zs';
  s21='ƒúğt¸';
  //Información que será almacenada en archivo reg.inf para despistar
  Op1='úùøÿşıüóòû%';
  Op2='ª©¨¯®­¬£&';


var
  FrmRegistra: TFrmRegistra;
  ArchOculto:TextFile;
  ArOp:TextFile;

implementation

{$R *.DFM}

function TFrmRegistra.EncLLave(Passw:Integer):String;
var
  SWin:String;
  i:Integer;
begin
  SWin:='';
  for i:=0 to Length(Edit2.Text) do
    SWin:=SWin+chr(byte(Edit2.Text[i]) xor $DA);
  EncLLave:=SWin;
end;

function TFrmRegistra.DirWindows(var Texto:String):Boolean; //retorna true o false si existe directorio windows
var
   CurDir:string;
   Existe: boolean;
   Len: byte;
begin
    Len:= Length(Texto);
    GetDir(0,CurDir);     //Obteniendo directorio
    {$I-}
     chdir(Texto);     //cambiando directorio
    {$I+}
    if IOResult = 0 then    //verificar change dir
      Existe:= True
    else
      Existe:=False;
    if Existe then
     Chdir(CurDir);     //Si existe cambia
    if (Texto <> '') and  Existe then
      DirWindows:=True
    else
      DirWindows:=False;
end;

function TFrmRegistra.NSerialHd(Texto:string):String;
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

function TFrmRegistra.EncOrga(Texto:String):String;
var
  Indice:Integer;
  Tmp:String;
begin
  Tmp:='';
  for Indice:=1 to Length(Texto) do
      Tmp:=Tmp + chr(byte(Texto[Indice])*25 xor $CB); //Encriptando Nombre de Organización
  EncOrga:=Tmp;
end;

function TFrmRegistra.EncWin(Serial:String):Integer;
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
              Num[IndiceN]:=Numero;  //Dejando en arreglos de Números
              Inc(IndiceN);
           end;
      end;
    Numero2:='';
    for Indice2:=1 to IndiceL-1 do
     begin
        Paso:=Letras[Indice2];
        C:=Paso[1];
        Numero2:=Numero2+IntToStr((Ord(C)+23)*(Trunc(356869/69))-6); //Transformando letras en número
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

function TFrmRegistra.EncHd(Texto:String):Integer;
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

function TFrmRegistra.NumOrga(NEnc:String):Integer;
var
  K,Num:Integer;
begin
  Num:=0;
  for K:=1 to Length(NEnc) do
     Num:=Num+Ord(NEnc[K]);
  NumOrga:=Num;
end;

function TFrmRegistra.LLave(NWindows,NORga,SerialHD:Integer):Integer;
var
  Clave:Integer;
begin
   LLave:=(NWindows+NORga+SerialHD)*397856; //Aqui está la llave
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
  sumTmp,NOrga:Integer; //Transformación de Caracter a Número
  checkDigit:String;
  mSerial:Extended;
  Organizacion:String;
  NWindows,Clave,Pass,Code:Integer;
  Vol,SerialHD,Password,CurDir:String;
begin
    if Edit1.Text='' then
     begin
       ShowMessage('Ingrese Organización');
       Edit1.SetFocus;
     end
   else
     if Edit2.Text='' then
       begin
         ShowMessage('Ingrese Número Serial de Windows de la Organización');
         Edit2.SetFocus;
       end
     else
         begin
           Sistema.Open;
           Organizacion:=EncOrga(SistemaNombre.AsString); //Encriptando
           NWindows:=EncWin(SysInfo.ProductId);   //Obtención del ProductId de Windows
           NOrga:=NumOrga(Organizacion);
           Vol:='C:\';
           SerialHd:=NSerialHD(Vol);
           Clave:=LLave(NWindows,NOrga,EncHD(SerialHD)); //obteniendo llave
           Val(Edit2.Text,Pass,Code);
           if Code <> 0 then
             ShowMessage('Error al Ingresar LLave o Password, ingrese sólo números')
           else
             begin
               if Clave = StrToInt(Edit2.Text) then
                 begin
                    Password:=EncLLave(StrToInt(Edit2.Text)); //Para encriptar la LLave
                    AssignFile(ArchOculto,Arch);
                    {$I-}
                    Rewrite(ArchOculto);
                    {$I+}
                    WriteLn(ArchOculto,s1);
                    WriteLn(ArchOculto,s2);
                    WriteLn(ArchOculto,s3);
                    WriteLn(ArchOculto,s4);
                    WriteLn(ArchOculto,s5);
                    WriteLn(ArchOculto,s6);
                    WriteLn(ArchOculto,s7);
                    WriteLn(ArchOculto,Password+'     '+'Ï€ğ€‡÷ğ€‡÷ŒÌ÷÷÷÷€xxÌÇ€ğ€‡÷ğ€‡÷÷üÌw÷÷€xxÌÈ€ğ€‡÷ğ€÷÷÷÷üÌÇ÷€xÌÌ'); //Encriptando la LLAVE
                    WriteLn(ArchOculto,s8);
                    WriteLn(ArchOculto,s9);
                    WriteLn(ArchOculto,s10);
                    WriteLn(ArchOculto,s11);
                    WriteLn(ArchOculto,SerialEnc); //Grabando Número Serial Del Disco Duro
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
                    Close;
                 end
               else
                 begin
                   ShowMessage('Error de información para Licenciar el Programa'
                     +CHR(VK_RETURN)
                     +'Por Favor contáctese con un ejecutivo de ventas'
                     +CHR(VK_RETURN)
                     +'www.methodo.cl - info@methodo.cl - +56 2 5531156'
                     +CHR(VK_RETURN)
                     + '                         Ejecución Finalizada');
                   Application.Terminate;
                 end;
             end;
         end;
end;

procedure TFrmRegistra.FormShow(Sender: TObject);
begin
   if Registrado and Registrado2 then
     //Close
   else
     begin
       Edit1.SetFocus;
       Application.Title:='Methodo - Licencia de Programa';
       PageControl1.ActivePage:=Licencia;

     end;
end;

procedure TFrmRegistra.BotonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmRegistra.Label8Click(Sender: TObject);
begin
    ShellExecute(GetDesktopWindow, 'open', 'http://www.methodo.cl', nil, nil, 0);
end;

procedure TFrmRegistra.FormCreate(Sender: TObject);
const
  SubDir:string='¨ñ—œ¢¥¯¤¼¸—¸²¸¿®¦';

var
  i:Integer;
  St,St2,DWin,S: String;
  a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21:String;
  Vol,SerialHD,SerialH:String;
  Password:String[10];
  ExistDirec:Boolean;
  CurDir:String;
begin
   St2:= SubDir;
   for i:= 1 to Length(St2) do
     St2[i] := char(byte(St2[i]) xor $CB); { for example, $AA }
   DWin:=St2; // c:\Windows\system
   PageControl1.ActivePage:=Methodo;
   St :=NomArchOculto;
   for i:= 1 to Length(St) do
      St[i] := chr(byte(St[i]) xor $CB);
   Registrado:=False;
   Registrado2:=False;
   ExistDirec:=DirWindows(DWin);
   Arch:=DWin+'\'+St;    // C:\windows\system\winsec32.dll
   AssignFile(ArchOculto,Arch);
   {$I-}
   Reset(ArchOculto);
   {$I+}
   if IOResult <> 0 then
     begin

     end
   else
     begin
       //Extrayendo información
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
       if SerialEnc = SerialH then    //Verifica que el num. Serial de Disco Duro C: , se igual a la que se utilizó para la licencia
         Registrado:=True
       else
         begin
          Application.Title:='METHODO LIMITADA';
          ShowMessage('                        Software No Licenciado'
          +CHR(VK_RETURN)
          +'Por Favor contáctese con un ejecutivo de ventas'
          +CHR(VK_RETURN)
          +'www.methodo.cl - info@methodo.cl - +56 2 5531156'
          +CHR(VK_RETURN)
          + '                         Ejecución Finalizada');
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
      end;
end;

end.
