program Project1;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  UCierreCiego in '..\CierreCiego\UCierreCiego.pas' {frmCierreCiego},
  URptCierreCiego in '..\CierreCiego\URptCierreCiego.pas' {frmRptCierreCiego},
  UFormPrintHarticulo in '..\cuadrart diaria hist\UFormPrintHarticulo.pas' {FormPrintHarticulo},
  UFormprintHProv in '..\cuadrart diaria hist\UFormprintHProv.pas' {FormprintHProv},
  UFrmFDescuento in '..\cuadrart diaria hist\UFrmFDescuento.pas' {FrmRptFDescuento},
  UFrmFEgresos in '..\cuadrart diaria hist\UFrmFEgresos.pas' {FrmRptFEgresos},
  UFrmFPago in '..\cuadrart diaria hist\UFrmFPago.pas' {FrmRptFPago},
  UFrmRptCDiariaHist in '..\cuadrart diaria hist\UFrmRptCDiariaHist.pas' {FrmRptCDiariaHist},
  UFrmRptOtrosIngresos in '..\cuadrart diaria hist\UFrmRptOtrosIngresos.pas' {FrmRptOtrosIngresos},
  UFrmRptPropina in '..\cuadrart diaria hist\UFrmRptPropina.pas' {FrmRptPropina},
  UFrmRptResCD in '..\cuadrart diaria hist\UFrmRptResCD.pas' {FrmRptCD},
  UFrmRptResumenCD in '..\cuadrart diaria hist\UFrmRptResumenCD.pas' {FrmRptResumenCD},
  UFrmRptVtaOpResumen in '..\cuadrart diaria hist\UFrmRptVtaOpResumen.pas' {FrmRptVtaOperadorResumen},
  UFrmRptVtaResumen in '..\cuadrart diaria hist\UFrmRptVtaResumen.pas' {FrmRptVtaFamiliaResumen},
  DmBD in '..\..\shared\DmBD.pas' {ModuloBD: TDataModule},
  dotmatrx in '..\..\shared\dotmatrx.pas' {LX300},
  Shared con guia TR in '..\..\shared\Shared con guia TR.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TfrmCierreCiego, frmCierreCiego);
  Application.CreateForm(TfrmRptCierreCiego, frmRptCierreCiego);
  Application.CreateForm(TFormPrintHarticulo, FormPrintHarticulo);
  Application.CreateForm(TFormprintHProv, FormprintHProv);
  Application.CreateForm(TFrmRptFDescuento, FrmRptFDescuento);
  Application.CreateForm(TFrmRptFEgresos, FrmRptFEgresos);
  Application.CreateForm(TFrmRptFPago, FrmRptFPago);
  Application.CreateForm(TFrmRptCDiariaHist, FrmRptCDiariaHist);
  Application.CreateForm(TFrmRptOtrosIngresos, FrmRptOtrosIngresos);
  Application.CreateForm(TFrmRptPropina, FrmRptPropina);
  Application.CreateForm(TFrmRptCD, FrmRptCD);
  Application.CreateForm(TFrmRptResumenCD, FrmRptResumenCD);
  Application.CreateForm(TFrmRptVtaOperadorResumen, FrmRptVtaOperadorResumen);
  Application.CreateForm(TFrmRptVtaFamiliaResumen, FrmRptVtaFamiliaResumen);
  Application.CreateForm(TModuloBD, ModuloBD);
  Application.CreateForm(TLX300, LX300);
  Application.Run;
end.
