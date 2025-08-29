unit UFrmRegistra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, FileCtrl;

type
  TFrmRegistra = class(TForm)
    BotonGenLLave: TButton;
    BotonSave: TButton;
    BotonSalir: TButton;
    Edit4: TEdit;
    Edit2: TEdit;
    Label2: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    Edit1: TEdit;
    Label3: TLabel;
    Edit3: TEdit;
    OpenDialog: TOpenDialog;
    BotonCargar: TButton;
    function EncWin(Serial:String):Integer;//Función que entrega Asociación de Números y Letras en Sólo Números
    function EncOrga(Texto:String):String; //Función que entrega la Suma de los Caracteres del Num Serial
    function EncHd(Texto:String):Integer;  //Función que entrega la suma de los caracteres del Num Serial
    function NumOrga(NEnc:String):Integer; //Función que transforma caracteres de la funcion EncOrga a Numeros
    function LLave(NWindows,NORga,SerialHD:Integer):Integer; //Función que entrega la LLave o Password de 10 dígitos
    procedure CancelBtnClick(Sender: TObject);
    procedure BotonGenLLaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BotonSaveClick(Sender: TObject);
    procedure BotonSalirClick(Sender: TObject);
    procedure BotonCargarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRegistra: TFrmRegistra;
  ArchOculto,Registrar:TextFile;

implementation

{$R *.DFM}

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
         Val(Serial[Indice],Numero,Code);
         if Code <> 0 then
           begin
             Letras[IndiceL]:=Serial[Indice];
             Inc(IndiceL);
           end
         else
           begin
              Num[IndiceN]:=Numero;
              Inc(IndiceN);
           end;
      end;
    Numero2:='';
    for Indice2:=1 to IndiceL-1 do
     begin
        Paso:=Letras[Indice2];
        C:=Paso[1];
        Numero2:=Numero2+IntToStr((Ord(C)+23)*(Trunc(356869/69))-6);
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
    EncWin:=Num4;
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
   EncHD:=Num+Num2+62;
end;

function TFrmRegistra.NumOrga(NEnc:String):Integer;
var
  I,Num:Integer;

begin
  Num:=0;
  for I:=1 to Length(NEnc) do
     Num:=Num+Ord(NEnc[I]);
  NumOrga:=Num;
end;

function TFrmRegistra.LLave(NWindows,NORga,SerialHD:Integer):Integer;
var
  Clave:Integer;
begin
   LLave:=(NWindows+NORga+SerialHD)*397856;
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
  NWindows,SerialHD:Integer;
  NomLocal:integer;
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
        if Edit3.Text='' then
          begin
            ShowMessage('Ingrese Número Serial de Disco Duro Organización');
            Edit3.SetFocus;
          end
        else
           begin
             Organizacion:=EncOrga(Edit1.Text);
             NWindows:=EncWin(Edit2.Text);
             SerialHD:=EncHD(Edit3.Text);
             NomLocal:=EncHD(Edit1.Text);
             ShowMessage(IntToStr(NomLocal));
             //NOrga:=NumOrga(Organizacion);
             NOrga:=NumOrga(Edit1.Text);
             Edit4.Text:=IntToStr(LLave(NWindows,NORga,SerialHD));
           end;
end;

procedure TFrmRegistra.FormShow(Sender: TObject);
begin
   Edit1.SetFocus;
   Application.Title:='Methodo - Software Registrador';
end;

procedure TFrmRegistra.BotonSaveClick(Sender: TObject);
var
  i:integer;
  Arch:string;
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
        if Edit3.Text='' then
          begin
            ShowMessage('Ingrese Número Serial de Disco Duro Organización');
            Edit3.SetFocus;
          end
        else
          if Edit4.Text='' then
           begin
             ShowMessage('Haga click en Botón Generar LLave');
             BotonGenLLave.SetFocus;
           end
          else
             begin
                AssignFile(ArchOculto,'C:\Datos.txt');
                {$I-}
                //Rewrite(ArchOculto);
                Append(ArchOculto);   //Agregar Registros
                {$I+}
                WriteLn(ArchOculto,'Organización: '+ Edit1.Text);
                WriteLn(ArchOculto,'Número Serial de Windows Organización: '+ Edit2.Text);
                WriteLn(ArchOculto,'Número Serial Disco Duro Organización' + Edit3.Text);
                WriteLn(ArchOculto,'LLave: '+ Edit4.Text);
                WriteLn(' ');
                CloseFile(ArchOculto);
                ShowMessage('Archivo Datos.txt que contiene todos los datos'
                    +CHR(VK_RETURN)
                    +'de la Ventana ha sido creado con éxito en C:\');
                Close;
             end;
end;

procedure TFrmRegistra.BotonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmRegistra.BotonCargarClick(Sender: TObject);
var
  Archivo,Org,Id,Ser:String;
  Arch:TextFile;
begin
   If OpenDialog.Execute then
    Begin
      with OpenDialog do
        Archivo:=Filename;
        AssignFile(Arch,Archivo);
        {$I-}
        Reset(Arch);
        {$I+}
        ReadLn(Arch,Org);
        ReadLn(Arch,Id);
        ReadLn(Arch,Ser);
        CloseFile(Arch);
    end;
   Edit1.Text:=Org;
   Edit2.Text:=Id;
   Edit3.Text:=Ser;
end;

end.
