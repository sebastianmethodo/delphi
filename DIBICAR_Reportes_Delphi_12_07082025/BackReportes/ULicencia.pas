unit ULicencia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, consts;
type registro = record
     molestia : 1..99999999;
     serie: string[25];
     end;
  archbin= file of registro;
const
  version=2000201;
var
   dia: registro;
  archivo : archbin;
  dir: text;
  linea:String;
function encriptar(S: string): string;
function HDSerie:string;
function ExecuteFile(const FileName, Params, DefaultDir: string;
  ShowCmd: Integer): THandle;
Function LicenciaSW:boolean;

implementation

uses SHELLAPI;

function encriptar(S: string): string;
var
  r: Integer;
  final: string;
begin
  final:='0';
  for r := 1 to Length(S) do
  begin
    final:=chr((ord(s[r])+ord(s[r+1])))+final;
  end;
  r:=length(s);
  final:=chr((ord(s[1])+ord(s[r])))+final;
  encriptar:=final;
end;

function ExecuteFile(const FileName, Params, DefaultDir: string;
  ShowCmd: Integer): THandle;
var
  zFileName, zParams, zDir: array[0..79] of Char;
begin
  Result := ShellExecute(Application.MainForm.Handle, nil,
    StrPCopy(zFileName, FileName), StrPCopy(zParams, Params),
    StrPCopy(zDir, DefaultDir), ShowCmd);
end;
function HDSerie:string;
var
i,resultado:integer;
p:pchar;
begin
resultado:=executefile('command.com','/C dir > c:\Vlanteshd.tmp','',SW_HIDE);
AssignFile(dir, 'c:\Vlanteshd.tmp');
reset(dir);
for i:=1 to 3 do
 readln(dir,linea);
p:=StrRScan(pchar(Linea), ' ');
HDSerie:=P;
//DeleteFile('c:\Vlanteshd.tmp');
end;


Function LicenciaSW:boolean;
var Serie,ESerie,RSerie:string;
    RCsum:integer;
    rescate : registro;
begin
  serie:=HDSerie;
  Eserie:=Encriptar(serie);
  //recupera licencia
  AssignFile(archivo, 'C:\Vlantereg.sys');
  try
   reset(archivo);
  except
    LicenciaSW:=false;
    exit;
  end;
  read(archivo,rescate);
  RSerie:=rescate.serie;
  RCSum:=rescate.molestia;
  closefile(archivo);
  //COMPARA LICENCIA
  if ((ESerie=RSerie) and (RCsum=Version)) then
    LicenciaSW:=true
  else
    LicenciaSW:=false;
end;

end.
