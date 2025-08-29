//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("TeeQR4C.res");
USEPACKAGE("tee4C.bpi");
USEPACKAGE("teeDB4C.bpi");
USEPACKAGE("teeUI4C.bpi");
USEPACKAGE("QRPT35.bpi");
USEUNIT("QRTee.pas");
USEUNIT("QRTeeReg.pas");
USEPACKAGE("VCL35.bpi");
USEPACKAGE("VCLDB35.bpi");
USEPACKAGE("VCLX35.bpi");
//---------------------------------------------------------------------------
#pragma package(smart_init)
//---------------------------------------------------------------------------
//   Package source.
//---------------------------------------------------------------------------
int WINAPI DllEntryPoint(HINSTANCE hinst, unsigned long reason, void*)
{
        return 1;
}
//---------------------------------------------------------------------------
