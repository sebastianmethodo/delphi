unit UFrmRegistra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, FileCtrl;

type
  TFrmRegistra = class(TForm)
    Edit3: TEdit;
    BotonGenSerial: TButton;
    BotonGenLLave: TButton;
    BotonEncriptar: TButton;
    Serial: TButton;
    Button1: TButton;
    Button2: TButton;
    Edit6: TEdit;
    Edit5: TEdit;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit4: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Drives: TDriveComboBox;
    function EncDec(LLave1,LLave2:String):String;
    procedure CancelBtnClick(Sender: TObject);
    procedure SerialClick(Sender: TObject);
    procedure BotonGenSerialClick(Sender: TObject);
    procedure BotonGenLLaveClick(Sender: TObject);
    procedure BotonEncriptarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure DrivesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    arrSBox,arrPW:Array[0..255] of Integer;
    Bi,Bj:Integer;
    SerialHDEnc:string;
    Unidad:string;
  end;

const
   //serialCodeLen1=8;
   serialCodeLen1=10; //cantidad de carateres antes de agregar numeros
   serialCodeLen2=17; //cantidad de carateres despues de agregarle los numeros, serial total
   //KeyCodeLen=8;
   KeyCodeLen=12;  //cantidad de digitos de LLave
   NomArchOculto:string = '¼¢¥¸®¨øùå¯§§'; {'winsec32.dll' xor $CB }

var
  FrmRegistra: TFrmRegistra;
  ArchOculto,Registrar:TextFile;

implementation

uses UFrmMain;

{$R *.DFM}

function TFrmRegistra.EncDec(LLave1,LLave2:String):String;
var
   arrSBox:array[0..255] of Integer;
   arrPW:array[0..255] of Integer;
   Bi, Bj,mKey,i,j,x:Integer;
   mCode:Byte;
   mCodeSeries:String;
   inData,inPW:String;
   tmpPw,tmpIn:char;
begin
     EncDec:='';
     InData:=LLave1;
     InPW:=LLave2;
     if inData <> '' then
       begin
         if inPW <> '' then
          begin
             j:=1;
             for i:= 0 to 255 do
              begin
                 tmpPw:=inPW[j];
                 //arrPW[i]:=Ord(tmpPw);
                 arrPW[i]:=Ord(tmpPw)*41; //41, puede ser cualquier entero
                 inc(j);
                 if j > Length(inPW) then
                      j:=1;
              end;
          end
         else
             for i:=0 to 255 do
                 arrPW[i]:=0;
         for i:= 0 to 255 do
             arrSBox[i]:=i;
         j:=0;
         for i:= 0 to 255 do
          begin
             j:=(arrSBox[i] + arrPW[i]) Mod 256;
             //cambio
             x:=arrSBox[i];
             arrSBox[i]:= arrSBox[j];
             arrSBox[j]:=x;
          end;
         mCodeSeries:='';
         Bi:=0;
         Bj:=0;
         for i:= 1 to Length(inData) do
          begin
             Bi:=(Bi + 1) Mod 256;
             Bj:=(Bj + arrSBox[Bi]) Mod 256;
             //Cambio
             x:=arrSBox[Bi];
             arrSBox[Bi]:=arrSBox[Bj];
             arrSBox[Bj]:=x;
             //Generando LLave
             mKey:=arrSBox[(arrSBox[Bi] + arrSBox[Bj]) Mod 256];
             tmpIn:=InData[i];
             mCode:=Ord(tmpIn) Xor mKey;
             mCodeSeries:=mCodeSeries + Chr(mCode);
          end;
         EncDec:=mCodeSeries;
       end;
end;

procedure TFrmRegistra.CancelBtnClick(Sender: TObject);
begin
  Close;
  Application.Terminate;
end;

procedure TFrmRegistra.SerialClick(Sender: TObject);
var
  VolumeSerialNumber : DWORD;
  MaximumComponentLength : DWORD;
  FileSystemFlags : DWORD;
  SerialNumber: string;
  Volumen:PChar;
begin
  Volumen:=PCHAR(Unidad+':\');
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
  Edit3.Text:=SerialNumber;
end;

procedure TFrmRegistra.BotonGenSerialClick(Sender: TObject);
var
  alphas:String;
  StartingPos:Integer;
  primary,serials:String;
  caracter:char;
  i,j:Integer;
  low,High,num:Integer;
begin
    alphas:='';
    Randomize;
    for i:=1 to 26 do
     begin
        alphas:=alphas + Chr(trunc(25 * Random) + 65);
     end;
    startingPos:=random(18);
    Primary:= copy(alphas, startingPos, serialCodeLen1);
    //Genera un numero serial de 5 digitos, de 3 a 7 posiciones de alfanumerico
    serials:='';
    low:=0;
    High:=0;
    num:=random(3)+1;   //nº al azar que sirve para determinar a partir de que posicion dentro
    case num of         //del string alphas se tomarán los datos 
     1:begin
         low:=3;
         High:=7;
       end;
     2:begin
         low:=1;
         High:=5;
       end;
     3:begin
        low:=20;
        High:=24;
      end;
    end;
    //for i:=3 to 7 do
    for i:=low to High do
     begin
        caracter:=alphas[i];
        j:=ord(caracter) Mod 10;
        serials:=serials + IntToStr(j);
     end;
     Edit4.Text:= Primary[1] + Primary[2] + Primary[3] + Primary[4] + Primary[5] + '-' + Primary[10] + Primary[9]
       + Primary[8] + Primary[7] + Primary[6]+ '-' + serials;
end;

procedure TFrmRegistra.BotonGenLLaveClick(Sender: TObject);
var
  tmp:string;
  Paso:String;
  i:Integer;
  strTmp:String;
  intTmp:Integer;
  lngTmp:Extended;
  sumTmp:Integer;
  checkDigit:String;
  mSerial:Extended;
begin
    if Length(Edit4.Text) <> serialCodeLen2 then
       ShowMessage('No se generó codigo serial de unidade de Disco')
    else
      begin
         Paso:=Copy(Edit4.Text,13,5);
         mSerial:=StrToFloat(Paso);
         lngTmp:=Trunc(123456789 * Sqrt(mSerial));
         strTmp:=FloatToStr(lngTmp);
         while (Length(strTmp) < 7)  do
            strTmp:='0' + strTmp;
         sumTmp:=0;
         for i:= Length(strTmp) downto 1 do
          begin
              tmp:= copy(strTmp, i, 1);
              if (tmp <> ',') then
               begin
                intTmp:=StrToInt(tmp) * i;
                sumTmp:= sumTmp + intTmp;
               end;
          end;
         i:=sumTmp Mod 7;
         checkDigit:=IntToStr(i);
         Edit5.Text:=strTmp + checkDigit;
      end;
end;

procedure TFrmRegistra.BotonEncriptarClick(Sender: TObject);
begin
  if Edit4.Text = '' then
       ShowMessage('No se generó codigo serial o codigo serial invalido')
  else
    if Edit3.Text = '' then
         ShowMessage('Error No se generó LLave');
  Edit6.Text:= EncDec(Edit5.Text, Edit5.Text)
end;

procedure TFrmRegistra.FormShow(Sender: TObject);
begin
   Edit1.SetFocus;
   Drives.Drive:='c';
   Unidad:='c';
   Application.Title:='Methodo - Software Registrador';
end;

procedure TFrmRegistra.Button1Click(Sender: TObject);
var
  i:integer;
  Arch:string;
begin
   if Edit1.Text='' then
     begin
       ShowMessage('Ingrese Nombre');
       Edit1.SetFocus;
     end
   else
     if Edit2.Text='' then
       begin
         ShowMessage('Ingrese Organización');
         Edit2.SetFocus;
       end
     else
        if Edit3.Text='' then
          begin
            ShowMessage('Haga click en Botón Número Serial HDD');
            Serial.SetFocus;
          end
        else
          if Edit4.Text='' then
           begin
             ShowMessage('Haga click en Botón Generar Serial');
             BotonGenSerial.SetFocus;
           end
          else
            if Edit5.Text='' then
              begin
               ShowMessage('Haga click en Botón Generar LLave');
               BotonGenLLave.SetFocus;
              end
            else
               if Edit6.Text='' then
                 begin
                   ShowMessage('Haga click en Botón Encriptar LLave');
                   BotonEncriptar.SetFocus;
                 end
                else
                  begin
                      SerialHDEnc:='';
                      for i:=0 to Length(Edit3.Text) do
                         SerialHDEnc:=SerialHDEnc+chr(byte(Edit3.Text[i]) xor $CB);
                      Arch:='c:\windows\'+ 'winsec32.dll'; //Nombre de Archivo a Contener Licencia
                      AssignFile(ArchOculto,Arch);
                      {$I-}
                      Rewrite(ArchOculto);
                      {$I+}
                      WriteLn(ArchOculto, Edit1.Text);
                      WriteLn(ArchOculto, Edit2.Text);
                      WriteLn(ArchOculto, SerialHDEnc);
                      WriteLn(ArchOculto, Edit4.Text);
                      WriteLn(ArchOculto, Edit6.Text);
                      WriteLn(ArchOculto, Unidad);
                      CloseFile(ArchOculto);
                      ShowMessage('Archivo winsec32.dll ha sido creado con éxito en C:\windows\');
                      AssignFile(Registrar,'c:\registro.txt');
                      {$I-}
                      Rewrite(Registrar);
                      {$I+}
                      WriteLn(Registrar, 'Nombre:  '+Edit1.Text);
                      WriteLn(Registrar, 'Organización:  '+Edit2.Text);
                      WriteLn(Registrar, 'Número Serial Disco duro:  '+Edit3.Text);
                      WriteLn(Registrar, 'Número Serial Disco duro Encriptado:  '+SerialHDEnc);
                      WriteLn(Registrar, 'Número serial del Producto:  '+Edit4.Text);
                      WriteLn(Registrar, 'LLave o Password:  '+Edit5.Text);
                      WriteLn(Registrar, 'LLave Encriptada:  '+Edit6.Text);
                      WriteLn(Registrar, 'Unidad de Disco al cual se le determinó el Nº Serial:  '+Uppercase(Unidad));
                      CloseFile(Registrar);
                      ShowMessage('Archivo Registro.txt que contiene todos los datos'
                          +CHR(VK_RETURN)
                          +'de la Ventana ha sido creado con éxito en C:\');
                      FrmMain.Cerrar:=True;
                      Close;
                  end;
end;

procedure TFrmRegistra.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmRegistra.DrivesChange(Sender: TObject);
begin
  Unidad:=Drives.Drive;
  Label3.Caption:= 'Número Serial de Disco Duro '+ Drives.Drive+':';
end;

end.
