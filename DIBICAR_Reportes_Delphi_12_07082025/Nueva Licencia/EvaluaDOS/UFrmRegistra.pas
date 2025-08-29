unit UFrmRegistra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, FileCtrl, ExtCtrls, ComCtrls, Menus, ShellAPI, Db,
  DBTables, DrLabel, jpeg, Encryp;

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
    Pbar: TProgressBar;
    Encriptador: TTomEncryption;
    Query1: TQuery;
    Database2: TDatabase;
    ImgBO: TImage;
    ImgRPT: TImage;
    Button1: TButton;
    Button2: TButton;
    procedure CancelBtnClick(Sender: TObject);
    procedure BotonSalirClick(Sender: TObject);
    procedure Label8Click(Sender: TObject);
    Function FnRegistrado(producto:string):boolean;
    Procedure SeparaLlave(licencia:string);
    function NumeroAleatorio:integer;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    //Function FnBuscaFecha:string;
  private
    { Private declarations }
  public
    { Public declarations }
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
  Registrado,Registrado2:Boolean;
  Arch,St,St2:string;
  SerialEnc:string;
  DWin,Directorio:String;
  LlaveLic:Lic;
  PC_NAME:string; {DESPUES SACAR DE AQUI PQ ESTA EN LA SHARED}
  TIPO_EASYPOS:string; {DESPUES SACAR DE AQUI PQ ESTA EN LA SHARED}

  function NSerialHd(Texto:string):string;
  function EncWin(Serial:String):Integer;//Función que entrega Asociación de Números y Letras en Sólo Números
  function EncOrga(Texto:String):String; //Función que entrega la Suma de los Caracteres del Num Serial
  function EncHd(Texto:String):Integer;  //Función que entrega la suma de los caracteres del Num Serial
  function NumOrga(NEnc:String):Integer; //Función que transforma caracteres de la funcion EncOrga a Numeros
  function LLave(NWindows,NORga,SerialHD:Integer):Integer; //Función que encripta la LLave
  function EncLLave(Passw:Integer):String; //Función que entrega la LLave encriptada

implementation

uses WSKey; {agregar la shared}

{$R *.DFM}

{DESPUES SACAR DE AQUI PQ ESTA EN LA SHARED}
Function PQuery(var Query: TQuery; sql: string; tipo: char;
  enCasodeError: string): boolean;
var
  arch: textfile;
  q: TQuery;
begin
  Query.sql.Clear;
  Query.sql.Add(sql);
  PQuery := true;
  try
    if tipo = 'o' then
      Query.Open;
    if tipo = 'e' then
      Query.ExecSQL;
  except
  end;
end;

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
      Tmp:=Tmp + chr(byte(Texto[Indice])*25 xor $CB); //Encriptando Nombre de Organización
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
   LLave:=(NWindows+NORga+SerialHD)*397856; //Aqui está la llave
end;

procedure TFrmRegistra.Button1Click(Sender: TObject);
begin
    if FnRegistrado('BACKOFFICE') then
        ShowMessage('BackOffice Registrado');
end;

procedure TFrmRegistra.Button2Click(Sender: TObject);
begin
    application.Terminate;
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
   Variable:='';
   j:=1;
   for i:=1 to Length(licencia) do
       if copy(licencia,i,1) = '/' then begin
           case j of
              1: begin LlaveLic.Tipo:=Variable; Variable:=''; end;
              2: begin LlaveLic.Fecha_ini:=Variable; Variable:=''; end;
              3: begin LlaveLic.Fecha_fin:=Variable; Variable:=''; end;
              4: begin LLaveLic.Nombre:=Variable; Variable:=''; end;
           end; 
           j:=j+1;
       end
       else
         Variable:=Variable + copy(licencia,i,1);

   if j = 5 then
       LlaveLic.Serial_HD:=Variable;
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
  //SubDir:string='—¸²¸¿®¦'; // \system
  SubDir:string='¸²¸¿®¦';    //system
var
  i:Integer;
  St,St2,S: String;
  a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21:String;
  Vol,SerialHD,SerialH:String;
  Password:String;
  ExistDirec,ExisteArchLicencia,sigue,TiraMensaje,InsertaConeccion:Boolean;
  CurDir,Licencia,ClaveLicencia,FechaReal:String;
  Mensaje:string;
  F1,F2,F3:TDateTime;
  FF:webServicePortType;
  Diferencia:real;
  EstadoBO,EstadoEncrip,EstadoRPT,EstadoLIC:string;
  Posicion,Largo,solo_numero,MaxLic,RptEjecucion,BOEjecucion:integer;
  
begin
   PC_NAME:='SAM'; {En duro solo para probar}
   Registrado:=False;
   Registrado2:=False;
   St :=NomArchOculto;
    for i:= 1 to Length(St) do
       St[i] := chr(byte(St[i]) xor $CB);
   St2:= SubDir;
   for i:= 1 to Length(St2) do
     St2[i] := char(byte(St2[i]) xor $CB); { for example, $AA }
   //DWin:=St2; // c:\Windows\system
   DWin:=''; {deberia esta system}
   Directorio:=DWin+St2;
   FrmRegistra.PCarga.visible:=true;
   St :=NomArchOculto;
   for i:= 1 to Length(St) do
      St[i] := chr(byte(St[i]) xor $CB);
   Registrado:=False;
   Registrado2:=False;
   Arch:='\'+Directorio+'\'+St;    // Eventualmente C:\windows\system\winsec32.dll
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

       sigue:=true;
       i:=1;
       while sigue do begin
           if copy(Password,i,1) = '$' then
              sigue:=false
           else
              Licencia:=Licencia+copy(Password,i,1);
           i:=i+1;
       end;
       Licencia:=Trim(Licencia);
       Encriptador.Input:=Licencia;
       Encriptador.Action:=atDecryption;
       Encriptador.Execute;
       ClaveLicencia:=Encriptador.Output;
       SeparaLlave(ClaveLicencia);

       Try
           FF:=GetwebServicePortType();
           FechaReal:=FF.ObtieneFecha('hh');
       except
           FormatSettings.DateSeparator := '-';
           FormatSettings.ShortDateFormat:='dd-mm-yyyy';
           FechaReal:=DateToStr(date);
       end;
       //FechaReal:=FnBuscaFecha();

       InsertaConeccion:=False;
       Vol:='C:\';
       SerialHd:=NSerialHD(Vol);
       //if SerialEnc = SerialH then    //Verifica que el num. Serial de Disco Duro C: , se igual a la que se utilizó para la licencia
       if SerialHD = LlaveLic.Serial_HD then begin
           Registrado:=True;
           FormatSettings.DateSeparator := '-';
           FormatSettings.ShortDateFormat:='yyyy-mm-dd';
           F1:=EncodeDate(strtoint(Copy(LlaveLic.Fecha_ini,7,4)),
                          strtoint(Copy(LlaveLic.Fecha_ini,4,2)),
                          strtoint(Copy(LlaveLic.Fecha_ini,1,2)));
           F2:=EncodeDate(strtoint(Copy(LlaveLic.Fecha_fin,7,4)),
                          strtoint(Copy(LlaveLic.Fecha_fin,4,2)),
                          strtoint(Copy(LlaveLic.Fecha_fin,1,2)));
           F3:=EncodeDate(strtoint(Copy(FechaReal,7,4)),
                          strtoint(Copy(FechaReal,4,2)),
                          strtoint(Copy(FechaReal,1,2)));

           if (F3 >= F1) and (F3<=F2) then begin
                Registrado:=True;
                Diferencia:= F2 - F3;
                TiraMensaje:=False;
                if (Diferencia <= 15) and (Diferencia <> 0) then begin
                    TiraMensaje:=True;
                    Mensaje:='Faltan '+FloatToStr(Diferencia)+' días para que finalice su licencia';
                end
                else
                   if Diferencia = 0 then begin
                      TiraMensaje:=True;
                      Mensaje:='         HOY VENCE SU LICENCIA DE EASYPOS';
                   end;

                If TiraMensaje then begin
                      Application.Title:='METHODO S.A.';
                      ShowMessage(Mensaje
                      +chr(13)
                      +'Por Favor contáctese con un ejecutivo de ventas'
                      +CHR(VK_RETURN)
                      +'www.methodo.cl - info@methodo.cl - +56 2 5951967');
                end;
           end
           else begin
                Application.Title:='METHODO S.A';
                ShowMessage('        Software fuera de periodo de vigencia'
                +CHR(VK_RETURN)
                +'Por Favor contáctese con un ejecutivo de ventas'
                +CHR(VK_RETURN)
                +'www.methodo.cl - info@methodo.cl - +56 2 5951967'
                +CHR(VK_RETURN)
                + '                         Ejecución Finalizada');
                Halt;
           end;

           if producto = 'BACKOFFICE' then begin
                ImgBO.Visible:=True;
                ImgRPT.Visible:=False;
                //1º procesamos la tabla CONECCIONES
                s:='select estado2 from conecciones where upper(nombre_pc) = "'+UpperCase(pc_name)+'"';
                PQuery(Query1,s,'o','');
                if Query1.FieldByName('estado2').AsInteger = 1 then begin
                     Application.Title:='METHODO S.A';
                     ShowMessage('El modulo BACKOFFICE se ha cerrado de forma INCORRECTA.'
                                 +CHR(VK_RETURN)
                                 +'       Espere un minuto mientras se desbloquea su sesión.'
                                 +CHR(VK_RETURN)
                                 +CHR(VK_RETURN)
                                 +'                                  Intentelo más tarde.'
                                 +CHR(VK_RETURN));
                     Halt;
                end;


                s:='select campo1,campo2 from sesiones_abiertas';
                PQuery(Query1,s,'o','');

                if Query1.FieldByName('campo1').AsString = '' then begin //SE BORRO EL REGISTRO DE LICENCIAS
                          Application.Title:='METHODO S.A';
                          ShowMessage('Existe un error al cargar la aplicación, se ha intentado'
                                      +CHR(VK_RETURN)
                                      +'        vulnerar el registro de licencias del sistema.'
                                      +CHR(VK_RETURN)
                                      +'       Comuniquese con SOPORTE METHODO S.A.'
                                      +CHR(VK_RETURN)
                                      +CHR(VK_RETURN)
                                      + '                         Ejecución Finalizada');
                          Halt;
                end;

                if Query1.FieldByName('campo2').AsString = '' then begin //NO SE ESTA OCUPANDO EL BACKOFFICE
                        EstadoBO:=IntToStr(NumeroAleatorio)+'&'+'1';
                        Encriptador.Input:=EstadoBO;
                        Encriptador.Action:=atEncryption;
                        Encriptador.Execute;
                        EstadoEncrip:=Encriptador.Output;

                        s:='update sesiones_abiertas set campo2 = "'+EstadoEncrip+'" ';
                        PQuery(Query1,s,'e','');
                        InsertaConeccion:=True;
                end
                else begin
                        Encriptador.Input:=Query1.FieldByName('campo1').AsString;
                        Encriptador.Action:=atDecryption;
                        Encriptador.Execute;
                        EstadoLIC:=Encriptador.Output;
                        Posicion:=AnsiPos('&',EstadoLIC);
                        Largo:=Length(EstadoLIC);
                        MaxLic:=StrToInt(Copy(EstadoLIC,Posicion+1,Largo-Posicion));

                        Encriptador.Input:=Query1.FieldByName('campo2').AsString;
                        Encriptador.Action:=atDecryption;
                        Encriptador.Execute;
                        EstadoBO:=Encriptador.Output;
                        Posicion:=AnsiPos('&',EstadoBO);
                        Largo:=Length(EstadoBO);
                        BOEjecucion:=StrToInt(Copy(EstadoBO,Posicion+1,Largo-Posicion));

                        if BOEjecucion < MaxLic then begin
                             //SUBIR EN 1 LA EJECUCION
                             BOEjecucion:=BOEjecucion + 1;
                             EstadoBO:=IntToStr(NumeroAleatorio)+'&'+IntToStr(BOEjecucion);
                             Encriptador.Input:=EstadoBO;
                             Encriptador.Action:=atEncryption;
                             Encriptador.Execute;
                             EstadoEncrip:=Encriptador.Output;

                             s:='update sesiones_abiertas set campo2 = "'+EstadoEncrip+'" ';
                             PQuery(Query1,s,'e','');
                             InsertaConeccion:=True;
                        end
                        else begin
                              Application.Title:='METHODO S.A';
                              ShowMessage('Lo sentimos, se ha excedido el máximo de licencias,'
                                          +CHR(VK_RETURN)
                                          +'     disponibles para el Sistema de BackOffice.'
                                          +CHR(VK_RETURN)
                                          +'Favor, contacte al área comercial de METHODO S.A.'
                                          +CHR(VK_RETURN)
                                          +CHR(VK_RETURN)
                                          +' www.methodo.cl - info@methodo.cl - +56 2 5951967'
                                          +CHR(VK_RETURN)
                                          + '                         Ejecución Finalizada');
                              Halt;
                        end;
                end;
           end;

           if producto = 'REPORTES' then begin
                ImgBO.Visible:=False;
                ImgRPT.Visible:=True;
                //1º procesamos la tabla CONECCIONES
                s:='select estado3 from conecciones where upper(nombre_pc) = "'+UpperCase(pc_name)+'"';
                PQuery(Query1,s,'o','');
                if Query1.FieldByName('estado3').AsInteger = 1 then begin
                     Application.Title:='METHODO S.A';
                     ShowMessage('El modulo REPORTES se ha cerrado de forma INCORRECTA.'
                                 +CHR(VK_RETURN)
                                 +'       Espere un minuto mientras se desbloquea su sesión.'
                                 +CHR(VK_RETURN)
                                 +CHR(VK_RETURN)
                                 +'                                  Intentelo más tarde.'
                                 +CHR(VK_RETURN));
                     Halt;
                end;

                s:='select campo1,campo4 from sesiones_abiertas';
                PQuery(Query1,s,'o','');
                if Query1.FieldByName('campo1').AsString = '' then begin //SE BORRO EL REGISTRO DE LICENCIAS
                          Application.Title:='METHODO S.A';
                          ShowMessage('Existe un error al cargar la aplicación, se ha intentado'
                                      +CHR(VK_RETURN)
                                      +'        vulnerar el registro de licencias del sistema.'
                                      +CHR(VK_RETURN)
                                      +'       Comuniquese con SOPORTE METHODO S.A.'
                                      +CHR(VK_RETURN)
                                      +CHR(VK_RETURN)
                                      + '                         Ejecución Finalizada');
                          Halt;
                end;

                if Query1.FieldByName('campo4').AsString = '' then begin //NO SE ESTA OCUPANDO EL REPORTES
                        EstadoRPT:=IntToStr(NumeroAleatorio)+'&'+'1';
                        Encriptador.Input:=EstadoRPT;
                        Encriptador.Action:=atEncryption;
                        Encriptador.Execute;
                        EstadoEncrip:=Encriptador.Output;

                        s:='update sesiones_abiertas set campo4 = "'+EstadoEncrip+'" ';
                        PQuery(Query1,s,'e','');
                        InsertaConeccion:=True;
                end
                else begin
                        Encriptador.Input:=Query1.FieldByName('campo1').AsString;
                        Encriptador.Action:=atDecryption;
                        Encriptador.Execute;
                        EstadoLIC:=Encriptador.Output;
                        Posicion:=AnsiPos('&',EstadoLIC);
                        Largo:=Length(EstadoLIC);
                        MaxLic:=StrToInt(Copy(EstadoLIC,Posicion+1,Largo-Posicion));

                        Encriptador.Input:=Query1.FieldByName('campo4').AsString;
                        Encriptador.Action:=atDecryption;
                        Encriptador.Execute;
                        EstadoRPT:=Encriptador.Output;
                        Posicion:=AnsiPos('&',EstadoRPT);
                        Largo:=Length(EstadoRPT);
                        RptEjecucion:=StrToInt(Copy(EstadoRPT,Posicion+1,Largo-Posicion));

                        if RptEjecucion < MaxLic then begin
                             //SUBIR EN 1 LA EJECUCION
                             RptEjecucion:=RptEjecucion + 1;
                             EstadoRPT:=IntToStr(NumeroAleatorio)+'&'+IntToStr(RptEjecucion);
                             Encriptador.Input:=EstadoRPT;
                             Encriptador.Action:=atEncryption;
                             Encriptador.Execute;
                             EstadoEncrip:=Encriptador.Output;

                             s:='update sesiones_abiertas set campo4 = "'+EstadoEncrip+'" ';
                             PQuery(Query1,s,'e','');
                             InsertaConeccion:=True;
                        end
                        else begin
                              Application.Title:='METHODO S.A';
                              ShowMessage('Lo sentimos, se ha excedido el máximo de licencias,'
                                          +CHR(VK_RETURN)
                                          +'      disponibles para el Sistema de Reportes.'
                                          +CHR(VK_RETURN)
                                          +'Favor, contacte al área comercial de METHODO S.A.'
                                          +CHR(VK_RETURN)
                                          +CHR(VK_RETURN)
                                          +' www.methodo.cl - info@methodo.cl - +56 2 5951967'
                                          +CHR(VK_RETURN)
                                          + '                         Ejecución Finalizada');
                              Halt;
                        end;
                end;
           end;


           TIPO_EASYPOS:=LlaveLic.Tipo;
       end
       else
         begin
          Application.Title:='METHODO S.A.';
          ShowMessage('                        Software No Licenciado'
          +CHR(VK_RETURN)
          +'Por Favor contáctese con un ejecutivo de ventas'
          +CHR(VK_RETURN)
          +'www.methodo.cl - info@methodo.cl - +56 2 5951967'
          +CHR(VK_RETURN)
          + '                         Ejecución Finalizada');
          Halt;
         end;
        CloseFile(ArchOculto);
    end;

    if InsertaConeccion then begin
        if producto = 'BACKOFFICE' then begin
             s:='select nombre_pc from conecciones where upper(nombre_pc) = "'+UpperCase(pc_name)+'"';
             PQuery(Query1,s,'o','');
             if Query1.FieldByName('nombre_pc').AsString = '' then begin //INSERTO EL NOMBRE DEL PC
                  s:='INSERT INTO conecciones (nombre_pc, ultima_revision_bo, estado2) VALUES ('
                       +'"'+pc_name+'",'
                       +'"'+TimeToStr(time)+'",'
                       +'1)';
                  PQuery(Query1,s,'e','');
             end
             else begin //actualizo el estado
                  s:='UPDATE conecciones SET ultima_revision_bo = "'+TimeToStr(time)+'",'
                       +'estado2=1 WHERE upper(nombre_pc) = "'+UpperCase(pc_name)+'"';
                  PQuery(Query1,s,'e','');
             end;
        end;

        if producto = 'REPORTES' then begin
             s:='select nombre_pc from conecciones where upper(nombre_pc) = "'+UpperCase(pc_name)+'"';
             PQuery(Query1,s,'o','');
             if Query1.FieldByName('nombre_pc').AsString = '' then begin //INSERTO EL NOMBRE DEL PC
                  s:='INSERT INTO conecciones (nombre_pc, ultima_revision_rpt, estado3) VALUES ('
                       +'"'+pc_name+'",'
                       +'"'+TimeToStr(time)+'",'
                       +'1)';
                  PQuery(Query1,s,'e','');
             end
             else begin //actualizo el estado
                  s:='UPDATE conecciones SET ultima_revision_rpt = "'+TimeToStr(time)+'",'
                       +'estado3=1 WHERE upper(nombre_pc) = "'+UpperCase(pc_name)+'"';
                  PQuery(Query1,s,'e','');
             end;
        end;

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
