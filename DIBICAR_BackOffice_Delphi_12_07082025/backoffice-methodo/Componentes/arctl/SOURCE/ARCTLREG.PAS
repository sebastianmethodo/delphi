unit ArCtlReg;
{
  Controls implemented by Edison Mera M.
    28-06-1998
    14-08-1998
    02-03-1999

  TStrNumber:
    02-02-1999 by Oscar Parra.
    02-03-1999 Modifyed by Edison Mera.
}
interface

procedure Register;

implementation

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CharLed, DBPacker, DBPosLbl, DBDTPick, DBRcNLbl, DigClock, FileType, NetInfo,
  PCInfo, SysInfo, DescHint, DBChLsBx, StNumber, CmpRgtry;

procedure Register;
begin
  RegisterComponents('ArdaSoft', [TDBPacker, TDBPositionLabel, TDBRecNoLabel,
  TDBDateTimePicker, TDBCheckListBox, TCharLed, TDigitClock, TFileType,
  TNetInfo, TPCInfo, TSysInfo, TDescHint, TStrNumber, TComponentRegistry]);
end;

end.

