unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type
  TOperatingSystem = (osUnknown, osWin95, osWin98, osWinNT, osWinXP, osWin2K);

var
  Form1: TForm1;


implementation

{$R *.DFM}

function WinOpSys : TOperatingSystem;
var
  Win95, Win98, WinNT, Win2K, WinXP : boolean; // all these for code clarity
begin
  Win95 := (Win32MajorVersion = 4) and (Win32MinorVersion = 0)
            and (Win32Platform = VER_PLATFORM_WIN32_WINDOWS);
  Win98 := (Win32MajorVersion = 4) and (Win32MinorVersion = 10)
            and (Win32Platform = VER_PLATFORM_WIN32_WINDOWS);
  WinNT := (Win32MajorVersion = 4) and (Win32MinorVersion = 0)
            and (Win32Platform = VER_PLATFORM_WIN32_NT);
  WinXP := (Win32MajorVersion = 5) and (Win32MinorVersion = 1)
            and (Win32Platform = VER_PLATFORM_WIN32_NT);
  Win2K := (Win32MajorVersion = 5) and (Win32MinorVersion = 0)
            and (Win32Platform = VER_PLATFORM_WIN32_NT);
  Result := osUnknown;  // default
  if Win95 then
    Result := osWin95
  else
    if Win98 then begin showmessage('98');
      Result := osWin98 end
    else
      if WinNT then
        Result := osWinNT
      else
        if WinXP then
          Result := osWinXP
        else
          if Win2k then
            Result := osWin2K;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  VolumeSerialNumber : DWORD;
  MaximumComponentLength : DWORD;
  FileSystemFlags : DWORD;
  SerialNumber : string;
begin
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
  showmessage(SerialNumber);
end;



procedure TForm1.Button2Click(Sender: TObject);
begin
  WinOpSys;
end;

end.
