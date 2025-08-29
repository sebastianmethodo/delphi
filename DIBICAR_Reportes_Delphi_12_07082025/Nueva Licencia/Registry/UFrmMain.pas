unit UFrmMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,ExtCtrls, Db, DBTables, RegInfo, RegIxInf, SysInfo,Registry,
  jpeg;

type
  TFrmMain = class(TForm)
    Panel1: TPanel;
    BotonProc: TButton;
    Panel2: TPanel;
    Image1: TImage;
    BotonSalir: TButton;
    ConfigS: TTable;
    ConfigSId_Conf: TAutoIncField;
    ConfigSRut: TStringField;
    ConfigSNombre: TStringField;
    ConfigSDireccion: TStringField;
    ConfigSTelefono: TStringField;
    ConfigSFax: TStringField;
    ConfigSEmail: TStringField;
    ConfigSLogo: TGraphicField;
    ConfigSRutContacto: TStringField;
    ConfigSContacto: TStringField;
    ConfigSTel_contacto: TStringField;
    ConfigSObservacion: TStringField;
    ConfigSDiaFiscal: TDateField;
    ConfigSComision: TFloatField;
    SysInfo: TSysInfo;
    Image2: TImage;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    function NSerialHd(Texto:string):String;
    procedure BotonSalirClick(Sender: TObject);
    procedure BotonProcClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SerialEnc:String;
  end;

var
  FrmMain: TFrmMain;

implementation

{$R *.DFM}

function TFrmMain.NSerialHd(Texto:string):String;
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
  GetVolumeInformation('C:\',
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

procedure TFrmMain.BotonSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmMain.BotonProcClick(Sender: TObject);
var
  NumeroSerial,ProductoId:string;
  Unidad,CurDir,NombreOrg:string;
  ArchDat:TextFile;
begin
    ConfigS.Open;
    GetDir(0,CurDir);
    Unidad:='c:';
    NumeroSerial:=NSerialHd(Unidad); //Número Serial de Disco C:
    NombreOrg:=ConfigS.FieldValues['Nombre'];  //Nombre Organización
    ProductoId:=SysInfo.ProductId;            //ProductId de Windows
    //AssignFile(ArchDat,'c:\registro.txt');
    AssignFile(ArchDat,CurDir+'\registro.txt');
    {$I-}
    Rewrite(ArchDat);
    {$I+}
    //WriteLn(ArchDat,'La Organización es: '+NombreOrg);
    //WriteLn(ArchDat,'El ProductId de Windows es: '+ ProductoId);
    //WriteLn(ArchDat,'El Numero Serial de la Unidad C: es :'+NumeroSerial);
    WriteLn(ArchDat,NombreOrg);
    WriteLn(ArchDat,ProductoId);
    WriteLn(ArchDat,NumeroSerial);
    CloseFile(ArchDat);
    ShowMessage('El Archivo Registro.txt Ubicado en: '
               +CHR(VK_RETURN)
               +CurDir
               +CHR(VK_RETURN)
               +'debe ser enviado a Methodo Ltda '
               +CHR(VK_RETURN)
               +'info@methodo.cl');
    ConfigS.Close;
    Close;
end;

procedure TFrmMain.FormCreate(Sender: TObject);
begin
  Application.Title:='Methodo Ltda.'
end;

end.
