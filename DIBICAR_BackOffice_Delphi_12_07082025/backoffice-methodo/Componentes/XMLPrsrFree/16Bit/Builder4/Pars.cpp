//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop
USERES("Pars.res");
USEUNIT("IcXMLStrings.pas");
USEUNIT("IcCodePages.pas");
USEUNIT("IcXMLParser.pas");
USERES("IcXMLParser.dcr");
USEPACKAGE("Vcl40.bpi");
//---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma link "inet.lib"
//---------------------------------------------------------------------------

//   Package source.
//---------------------------------------------------------------------------

#pragma argsused
int WINAPI DllEntryPoint(HINSTANCE hinst, unsigned long reason, void*)
{
        return 1;
}
//---------------------------------------------------------------------------
