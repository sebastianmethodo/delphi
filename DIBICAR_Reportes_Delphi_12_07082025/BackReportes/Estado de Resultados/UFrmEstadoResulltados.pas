unit UFrmEstadoResulltados;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, Mask, DB, DBTables, DBCtrls, Shared, QuickRpt;

type
  IngresoManual = Record
     Sueldo:real;
     Bonos:real;
     HorasExtras:real;
     Beneficios:real;
     Vajilla:real;
     Aseo:real;
     SinCobro:real;
     Decoraciones:real;
     Cubiertos:real;
     Cristaleria:real;
     Gas:real;
     Patentes:real;
     Karaoke:real;
     Papeleria:real;
     Comunicaciones:real;
     Uniformes:real;
     Utensilios:real;
     OtrosIngresos:real;
     Ajustes:real;
     ArriendoLocal:real;
     Reparaciones:real;
  end;

  TFrmEstadoResultados = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Txt_Sueldo: TEdit;
    Txt_Bonos: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Lbl_TotalSalarios: TLabel;
    Label6: TLabel;
    Txt_HorasExtras: TEdit;
    Label7: TLabel;
    Txt_Beneficios: TEdit;
    Label8: TLabel;
    Lbl_TotalImpuestos: TLabel;
    Label10: TLabel;
    Lbl_TotalGastos: TLabel;
    GroupBox2: TGroupBox;
    Label12: TLabel;
    Txt_Vajilla: TEdit;
    Label13: TLabel;
    Txt_Aseo: TEdit;
    Label14: TLabel;
    Txt_SinCobro: TEdit;
    Label15: TLabel;
    Txt_Decoraciones: TEdit;
    Label16: TLabel;
    Txt_Cubiertos: TEdit;
    Label17: TLabel;
    Txt_Cristaleria: TEdit;
    Label18: TLabel;
    Txt_Gas: TEdit;
    Label19: TLabel;
    Txt_Patentes: TEdit;
    Label20: TLabel;
    Txt_Karaoke: TEdit;
    Label21: TLabel;
    Txt_Papeleria: TEdit;
    Label22: TLabel;
    Txt_Comunicaciones: TEdit;
    Label23: TLabel;
    Txt_Uniformes: TEdit;
    Label24: TLabel;
    Txt_Utensilios: TEdit;
    Label25: TLabel;
    Lbl_TotalOtrosGastos: TLabel;
    Button1: TButton;
    Button2: TButton;
    Label4: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label26: TLabel;
    GroupBox3: TGroupBox;
    Label27: TLabel;
    Label28: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    GroupBox4: TGroupBox;
    Label29: TLabel;
    Label30: TLabel;
    AlmuerzoDesde: TMaskEdit;
    AlmuerzoHasta: TMaskEdit;
    Label31: TLabel;
    CenaDesde: TMaskEdit;
    CenaHasta: TMaskEdit;
    GroupBox5: TGroupBox;
    Label32: TLabel;
    Txt_Ajustes: TEdit;
    Label33: TLabel;
    Label34: TLabel;
    Lbl_TotalAjustes: TLabel;
    Q1: TQuery;
    Label35: TLabel;
    DbCbx_Periodo: TDBLookupComboBox;
    Query1: TQuery;
    DataSource1: TDataSource;
    Txt_IdPeriodo: TEdit;
    StatusBar1: TStatusBar;
    GroupBox6: TGroupBox;
    Label5: TLabel;
    Txt_OtrosIngresos: TEdit;
    Label36: TLabel;
    Label37: TLabel;
    Lbl_OtrosIngresos: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    GroupBox7: TGroupBox;
    Label40: TLabel;
    Txt_CubCenaSemana: TEdit;
    Txt_CubCenaFDS: TEdit;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Txt_CubAlmSemana: TEdit;
    Txt_CubAlmFDS: TEdit;
    Txt_Arriendo: TEdit;
    Txt_Reparaciones: TEdit;
    Q2: TQuery;
    Button3: TButton;
    TrasnocheDesde: TMaskEdit;
    TrasnocheHasta: TMaskEdit;
    Label44: TLabel;
    Txt_CubNocheSem: TEdit;
    Txt_CubNocheFDS: TEdit;
    Label45: TLabel;
    Label46: TLabel;
    Composite: TQRCompositeReport;
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Txt_SueldoKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_SueldoExit(Sender: TObject);
    procedure Txt_BonosKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_PersonalKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_HorasExtrasKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_BeneficiosKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_VajillaKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_AseoKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_SinCobroKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_DecoracionesKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_CubiertosKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_CristaleriaKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_GasKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_PatentesKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_KaraokeKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_PapeleriaKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_ComunicacionesKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_UniformesKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_UtensiliosKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_BonosExit(Sender: TObject);
    procedure Txt_SueldoEnter(Sender: TObject);
    procedure Txt_BonosEnter(Sender: TObject);
    procedure Txt_HorasExtrasEnter(Sender: TObject);
    procedure Txt_BeneficiosEnter(Sender: TObject);
    procedure Txt_VajillaEnter(Sender: TObject);
    procedure Txt_AseoEnter(Sender: TObject);
    procedure Txt_SinCobroEnter(Sender: TObject);
    procedure Txt_DecoracionesEnter(Sender: TObject);
    procedure Txt_CubiertosEnter(Sender: TObject);
    procedure Txt_CristaleriaEnter(Sender: TObject);
    procedure Txt_GasEnter(Sender: TObject);
    procedure Txt_PatentesEnter(Sender: TObject);
    procedure Txt_KaraokeEnter(Sender: TObject);
    procedure Txt_PapeleriaEnter(Sender: TObject);
    procedure Txt_ComunicacionesEnter(Sender: TObject);
    procedure Txt_UniformesEnter(Sender: TObject);
    procedure Txt_UtensiliosEnter(Sender: TObject);
    procedure Txt_HorasExtrasExit(Sender: TObject);
    procedure Txt_BeneficiosExit(Sender: TObject);
    procedure Txt_VajillaExit(Sender: TObject);
    procedure Txt_AseoExit(Sender: TObject);
    procedure Txt_SinCobroExit(Sender: TObject);
    procedure Txt_DecoracionesExit(Sender: TObject);
    procedure Txt_CubiertosExit(Sender: TObject);
    procedure Txt_CristaleriaExit(Sender: TObject);
    procedure Txt_GasExit(Sender: TObject);
    procedure Txt_PatentesExit(Sender: TObject);
    procedure Txt_KaraokeExit(Sender: TObject);
    procedure Txt_PapeleriaExit(Sender: TObject);
    procedure Txt_ComunicacionesExit(Sender: TObject);
    procedure Txt_UniformesExit(Sender: TObject);
    procedure Txt_UtensiliosExit(Sender: TObject);
    procedure Txt_AjustesKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_AjustesEnter(Sender: TObject);
    procedure Txt_AjustesExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DbCbx_PeriodoClick(Sender: TObject);
    procedure Txt_OtrosIngresosEnter(Sender: TObject);
    procedure Txt_OtrosIngresosExit(Sender: TObject);
    procedure Txt_CubAlmSemanaKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_CubAlmFDSKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_CubCenaSemanaKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_CubCenaFDSKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_ReparacionesKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_ReparacionesEnter(Sender: TObject);
    procedure Txt_ReparacionesExit(Sender: TObject);
    procedure Txt_ArriendoEnter(Sender: TObject);
    procedure Txt_ArriendoExit(Sender: TObject);
    procedure Txt_ArriendoKeyPress(Sender: TObject; var Key: Char);
    procedure Button3Click(Sender: TObject);
    procedure Txt_CubAlmSemanaEnter(Sender: TObject);
    procedure Txt_CubAlmFDSEnter(Sender: TObject);
    procedure Txt_CubCenaSemanaEnter(Sender: TObject);
    procedure Txt_CubCenaFDSEnter(Sender: TObject);
    procedure Txt_CubAlmSemanaExit(Sender: TObject);
    procedure Txt_CubAlmFDSExit(Sender: TObject);
    procedure Txt_CubCenaSemanaExit(Sender: TObject);
    procedure Txt_CubCenaFDSExit(Sender: TObject);
    procedure CompositeAddReports(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmEstadoResultados: TFrmEstadoResultados;
  Valores:IngresoManual;
  ID_ALIMENTOS,ID_LIQUIDOS:String;

implementation

uses UFrmRptEstadoResultados;

{$R *.dfm}

{
Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
var
arch:textfile;
q:TQuery;
begin
  Query.SQL.Clear;
  Query.SQL.Add(sql);
  PQuery:=true;
  try
    if tipo='o' then
      Query.Open;
    if tipo='e' then
      Query.ExecSQL;
  except
  end;
end;
}

Procedure ShowCReport(Rpt:TQRCompositeReport);
begin
 FormatSettings.ShortDateformat:=VSDFRPT;
 rpt.preview;
 FormatSettings.ShortDateFormat:=VSDFBD;
end;

procedure TFrmEstadoResultados.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmEstadoResultados.FormShow(Sender: TObject);
begin
    Lbl_TotalSalarios.Caption:='0';
    Lbl_TotalImpuestos.Caption:='0';
    Lbl_TotalGastos.Caption:='0';
    Lbl_TotalOtrosGastos.Caption:='0';
    Lbl_OtrosIngresos.Caption:='0';
    Lbl_TotalAjustes.Caption:='0';    

    Valores.Sueldo:=0;
    Valores.Bonos:=0;
    Valores.HorasExtras:=0;
    Valores.Beneficios:=0;
    Valores.Vajilla:=0;
    Valores.Aseo:=0;
    Valores.SinCobro:=0;
    Valores.Decoraciones:=0;
    Valores.Cubiertos:=0;
    Valores.Cubiertos:=0;
    Valores.Cristaleria:=0;
    Valores.Gas:=0;
    Valores.Patentes:=0;
    Valores.Karaoke:=0;
    Valores.Papeleria:=0;
    Valores.Comunicaciones:=0;
    Valores.Uniformes:=0;
    Valores.Utensilios:=0;
    Valores.OtrosIngresos:=0;
    Valores.Ajustes:=0;
    Valores.ArriendoLocal:=0;
    Valores.Reparaciones:=0;

    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;

end;

procedure TFrmEstadoResultados.Txt_SueldoKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_SueldoExit(Sender: TObject);
begin
  if Trim(Txt_Sueldo.Text) = '' then
      Txt_Sueldo.Text:='0';

  Valores.Sueldo:=StrToFloat(Txt_Sueldo.text);
  Txt_Sueldo.Text:=Format('%29.0m',[StrToFloat(Txt_Sueldo.text)])
end;

procedure TFrmEstadoResultados.Txt_BonosKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_PersonalKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_HorasExtrasKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_BeneficiosKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_VajillaKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_AseoKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_SinCobroKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_DecoracionesKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_CubiertosKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_CristaleriaKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_GasKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_PatentesKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_KaraokeKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_PapeleriaKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_ComunicacionesKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_UniformesKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_UtensiliosKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_BonosExit(Sender: TObject);
begin
  if Trim(Txt_Bonos.Text) = '' then
      Txt_Bonos.Text:='0';

  Valores.Bonos:=StrToFloat(Txt_Bonos.text);
  Txt_Bonos.Text:=Format('%29.0m',[StrToFloat(Txt_Bonos.text)]);

  Lbl_TotalSalarios.Caption:=Format('%12.0m',[Valores.Sueldo + Valores.Bonos]);
end;

procedure TFrmEstadoResultados.Txt_SueldoEnter(Sender: TObject);
begin
    if Txt_Sueldo.Text <> '' then begin
        Txt_Sueldo.Text:=Trim(Txt_Sueldo.Text);
        Txt_Sueldo.Text:=StringReplace(Txt_Sueldo.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_BonosEnter(Sender: TObject);
begin
    if Txt_Bonos.Text <> '' then begin
        Txt_Bonos.Text:=Trim(Txt_Bonos.Text);
        Txt_Bonos.Text:=StringReplace(Txt_Bonos.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_HorasExtrasEnter(Sender: TObject);
begin
    if Txt_HorasExtras.Text <> '' then begin
        Txt_HorasExtras.Text:=Trim(Txt_HorasExtras.Text);
        Txt_HorasExtras.Text:=StringReplace(Txt_HorasExtras.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_BeneficiosEnter(Sender: TObject);
begin
    if Txt_Beneficios.Text <> '' then begin
        Txt_Beneficios.Text:=Trim(Txt_Beneficios.Text);
        Txt_Beneficios.Text:=StringReplace(Txt_Beneficios.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_VajillaEnter(Sender: TObject);
begin
    if Txt_Vajilla.Text <> '' then begin
        Txt_Vajilla.Text:=Trim(Txt_Vajilla.Text);
        Txt_Vajilla.Text:=StringReplace(Txt_Vajilla.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_AseoEnter(Sender: TObject);
begin
    if Txt_Aseo.Text <> '' then begin
        Txt_Aseo.Text:=Trim(Txt_Aseo.Text);
        Txt_Aseo.Text:=StringReplace(Txt_Aseo.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_SinCobroEnter(Sender: TObject);
begin
    if Txt_SinCobro.Text <> '' then begin
        Txt_SinCobro.Text:=Trim(Txt_SinCobro.Text);
        Txt_SinCobro.Text:=StringReplace(Txt_SinCobro.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_DecoracionesEnter(Sender: TObject);
begin
    if Txt_Decoraciones.Text <> '' then begin
        Txt_Decoraciones.Text:=Trim(Txt_Decoraciones.Text);
        Txt_Decoraciones.Text:=StringReplace(Txt_Decoraciones.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_CubiertosEnter(Sender: TObject);
begin
    if Txt_Cubiertos.Text <> '' then begin
        Txt_Cubiertos.Text:=Trim(Txt_Cubiertos.Text);
        Txt_Cubiertos.Text:=StringReplace(Txt_Cubiertos.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_CristaleriaEnter(Sender: TObject);
begin
    if Txt_Cristaleria.Text <> '' then begin
        Txt_Cristaleria.Text:=Trim(Txt_Cristaleria.Text);
        Txt_Cristaleria.Text:=StringReplace(Txt_Cristaleria.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_GasEnter(Sender: TObject);
begin
    if Txt_Gas.Text <> '' then begin
        Txt_Gas.Text:=Trim(Txt_Gas.Text);
        Txt_Gas.Text:=StringReplace(Txt_Gas.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_PatentesEnter(Sender: TObject);
begin
    if Txt_Patentes.Text <> '' then begin
        Txt_Patentes.Text:=Trim(Txt_Patentes.Text);
        Txt_Patentes.Text:=StringReplace(Txt_Patentes.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_KaraokeEnter(Sender: TObject);
begin
    if Txt_Karaoke.Text <> '' then begin
        Txt_Karaoke.Text:=Trim(Txt_Karaoke.Text);
        Txt_Karaoke.Text:=StringReplace(Txt_Karaoke.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_PapeleriaEnter(Sender: TObject);
begin
    if Txt_Papeleria.Text <> '' then begin
        Txt_Papeleria.Text:=Trim(Txt_Papeleria.Text);
        Txt_Papeleria.Text:=StringReplace(Txt_Papeleria.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_ComunicacionesEnter(Sender: TObject);
begin
    if Txt_Comunicaciones.Text <> '' then begin
        Txt_Comunicaciones.Text:=Trim(Txt_Comunicaciones.Text);
        Txt_Comunicaciones.Text:=StringReplace(Txt_Comunicaciones.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_UniformesEnter(Sender: TObject);
begin
    if Txt_Uniformes.Text <> '' then begin
        Txt_Uniformes.Text:=Trim(Txt_Uniformes.Text);
        Txt_Uniformes.Text:=StringReplace(Txt_Uniformes.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_UtensiliosEnter(Sender: TObject);
begin
    if Txt_Utensilios.Text <> '' then begin
        Txt_Utensilios.Text:=Trim(Txt_Utensilios.Text);
        Txt_Utensilios.Text:=StringReplace(Txt_Utensilios.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_HorasExtrasExit(Sender: TObject);
begin
  if Trim(Txt_HorasExtras.Text) = '' then
      Txt_HorasExtras.Text:='0';

  Valores.HorasExtras:=StrToFloat(Txt_HorasExtras.text);
  Txt_HorasExtras.Text:=Format('%29.0m',[StrToFloat(Txt_HorasExtras.text)]);
end;

procedure TFrmEstadoResultados.Txt_BeneficiosExit(Sender: TObject);
var
  Total:real;
begin
  if Trim(Txt_Beneficios.Text) = '' then
      Txt_Beneficios.Text:='0';

  Valores.Beneficios:=StrToFloat(Txt_Beneficios.text);
  Txt_Beneficios.Text:=Format('%29.0m',[StrToFloat(Txt_Beneficios.text)]);

  Total:=Valores.HorasExtras+Valores.Beneficios;
  Lbl_TotalImpuestos.Caption:=Format('%12.0m',[Total]);

  Total:=Total+Valores.Sueldo+Valores.Bonos;
  Lbl_TotalGastos.Caption:=Format('%12.0m',[Total]);
end;

procedure TFrmEstadoResultados.Txt_VajillaExit(Sender: TObject);
begin
  if Trim(Txt_Vajilla.Text) = '' then
      Txt_Vajilla.Text:='0';

  Valores.Vajilla:=StrToFloat(Txt_Vajilla.text);
  Txt_Vajilla.Text:=Format('%29.0m',[StrToFloat(Txt_Vajilla.text)]);
end;

procedure TFrmEstadoResultados.Txt_AseoExit(Sender: TObject);
begin
  if Trim(Txt_Aseo.Text) = '' then
      Txt_Aseo.Text:='0';

  Valores.Aseo:=StrToFloat(Txt_Aseo.text);
  Txt_Aseo.Text:=Format('%29.0m',[StrToFloat(Txt_Aseo.text)]);
end;

procedure TFrmEstadoResultados.Txt_SinCobroExit(Sender: TObject);
begin
  if Trim(Txt_SinCobro.Text) = '' then
      Txt_SinCobro.Text:='0';

  Valores.SinCobro:=StrToFloat(Txt_SinCobro.text);
  Txt_SinCobro.Text:=Format('%29.0m',[StrToFloat(Txt_SinCobro.text)]);
end;

procedure TFrmEstadoResultados.Txt_DecoracionesExit(Sender: TObject);
begin
  if Trim(Txt_Decoraciones.Text) = '' then
      Txt_Decoraciones.Text:='0';

  Valores.Decoraciones:=StrToFloat(Txt_Decoraciones.text);
  Txt_Decoraciones.Text:=Format('%29.0m',[StrToFloat(Txt_Decoraciones.text)]);
end;

procedure TFrmEstadoResultados.Txt_CubiertosExit(Sender: TObject);
begin
  if Trim(Txt_Cubiertos.Text) = '' then
      Txt_Cubiertos.Text:='0';

  Valores.Cubiertos:=StrToFloat(Txt_Cubiertos.text);
  Txt_Cubiertos.Text:=Format('%29.0m',[StrToFloat(Txt_Cubiertos.text)]);
end;

procedure TFrmEstadoResultados.Txt_CristaleriaExit(Sender: TObject);
begin
  if Trim(Txt_Cristaleria.Text) = '' then
      Txt_Cristaleria.Text:='0';

  Valores.Cristaleria:=StrToFloat(Txt_Cristaleria.text);
  Txt_Cristaleria.Text:=Format('%29.0m',[StrToFloat(Txt_Cristaleria.text)]);
end;

procedure TFrmEstadoResultados.Txt_GasExit(Sender: TObject);
begin
  if Trim(Txt_Gas.Text) = '' then
      Txt_Gas.Text:='0';

  Valores.Gas:=StrToFloat(Txt_Gas.text);
  Txt_Gas.Text:=Format('%29.0m',[StrToFloat(Txt_Gas.text)]);
end;

procedure TFrmEstadoResultados.Txt_PatentesExit(Sender: TObject);
begin
  if Trim(Txt_Patentes.Text) = '' then
      Txt_Patentes.Text:='0';

  Valores.Patentes:=StrToFloat(Txt_Patentes.text);
  Txt_Patentes.Text:=Format('%29.0m',[StrToFloat(Txt_Patentes.text)]);
end;

procedure TFrmEstadoResultados.Txt_KaraokeExit(Sender: TObject);
begin
  if Trim(Txt_Karaoke.Text) = '' then
      Txt_Karaoke.Text:='0';

  Valores.Karaoke:=StrToFloat(Txt_Karaoke.text);
  Txt_Karaoke.Text:=Format('%29.0m',[StrToFloat(Txt_Karaoke.text)]);
end;

procedure TFrmEstadoResultados.Txt_PapeleriaExit(Sender: TObject);
begin
  if Trim(Txt_Papeleria.Text) = '' then
      Txt_Papeleria.Text:='0';

  Valores.Papeleria:=StrToFloat(Txt_Papeleria.text);
  Txt_Papeleria.Text:=Format('%29.0m',[StrToFloat(Txt_Papeleria.text)]);
end;

procedure TFrmEstadoResultados.Txt_ComunicacionesExit(Sender: TObject);
begin
  if Trim(Txt_Comunicaciones.Text) = '' then
      Txt_Comunicaciones.Text:='0';

  Valores.Comunicaciones:=StrToFloat(Txt_Comunicaciones.text);
  Txt_Comunicaciones.Text:=Format('%29.0m',[StrToFloat(Txt_Comunicaciones.text)]);
end;

procedure TFrmEstadoResultados.Txt_UniformesExit(Sender: TObject);
begin
  if Trim(Txt_Uniformes.Text) = '' then
      Txt_Uniformes.Text:='0';

  Valores.Uniformes:=StrToFloat(Txt_Uniformes.text);
  Txt_Uniformes.Text:=Format('%29.0m',[StrToFloat(Txt_Uniformes.text)]);
end;

procedure TFrmEstadoResultados.Txt_UtensiliosExit(Sender: TObject);
begin
  if Trim(Txt_Utensilios.Text) = '' then
      Txt_Utensilios.Text:='0';

  Valores.Utensilios:=StrToFloat(Txt_Utensilios.text);
  Txt_Utensilios.Text:=Format('%29.0m',[StrToFloat(Txt_Utensilios.text)]);
end;

procedure TFrmEstadoResultados.Txt_AjustesKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_AjustesEnter(Sender: TObject);
begin
    if Txt_Ajustes.Text <> '' then begin
        Txt_Ajustes.Text:=Trim(Txt_Ajustes.Text);
        Txt_Ajustes.Text:=StringReplace(Txt_Ajustes.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_AjustesExit(Sender: TObject);
begin
  if Trim(Txt_Ajustes.Text) = '' then
      Txt_Ajustes.Text:='0';

  Valores.Ajustes:=StrToFloat(Txt_Ajustes.text);
  Txt_Ajustes.Text:=Format('%29.0m',[StrToFloat(Txt_Ajustes.text)]);

  Lbl_TotalAjustes.Caption:=Format('%12.0m',[Valores.Ajustes]);
end;

procedure TFrmEstadoResultados.Button1Click(Sender: TObject);
var
  s:string;
  VentaSemanaAlmuerzo,VentaFDSAlmuerzo:real;
  VentaSemanaCena,VentaFDSCena,VentaSemanaTrasnoche,VentaFDSTrasnoche:real;
  IdEstadoResultado,GrupoArticulos:string;
  CostoAlimentos,CostoArticulo,CostoLiquidos:real;
  TotalGRPAlimentos,TotalGRPLiquidos:real;
  TotalCostosGrps,TotalOtrosCostos:real;
  TotalSalarios,TotalBeneficios:real;
  Alimentos,Liquidos:real;
  TotalCubiertosAlmuerzo,TotalCubiertosCena:real;
  TotalCubiertosCenaSemana,TotalCubiertosCenaFDS:real;
  IdTipoPago,IdMesa:string;
begin
  StatusBar1.SimpleText:='Realizando validaciones...';

  FormatSettings.DateSeparator:= '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  TotalGRPAlimentos:=0;
  TotalGRPLiquidos:=0;


  if Txt_IdPeriodo.Text = '' then begin
      ShowMessage('Debe seleccionar un PERIODO valido');
      StatusBar1.SimpleText:='';
      Exit;
  end;

  s:='select id_grupomayor from grupomayor where upper(nombre)="ALIMENTOS"';
  PQuery(Q1,s,'o','');
  if Q1.FieldByName('id_grupomayor').AsString = '' then begin
      ShowMessage('Falta el identificador del GRUPO MAYOR "ALIMENTOS"');
      StatusBar1.SimpleText:='';
      Exit;
  end;
  ID_ALIMENTOS:=Q1.FieldByName('id_grupomayor').AsString;

  s:='select id_grupomayor from grupomayor where upper(nombre)="LIQUIDOS"';
  PQuery(Q1,s,'o','');
  if Q1.FieldByName('id_grupomayor').AsString = '' then begin
      ShowMessage('Falta el identificador del GRUPO MAYOR "LIQUIDOS"');
      StatusBar1.SimpleText:='';
      Exit;
  end;
  ID_LIQUIDOS:=Q1.FieldByName('id_grupomayor').AsString;

  {Saco el ID_TIPOPAGO DE CONVENIO SIN DOCUMENTO}
  s:='select id_tipopago from tipo_pago where factor=7';
  PQuery(Q1,s,'o','');
  IdTipoPago:=Q1.FieldByName('id_tipopago').AsString;

  {Dejo todos las mesas que se hayan pagado con este convenio}
  s:='select id_mesa from fpago_mesahist where fecha>="'+DateToStr(desde.DateTime)+'" and fecha<"'+DateToStr(hasta.DateTime)+'" and id_tipopago='+IdTipoPago;
  PQuery(Q1,s,'o','');
  IdMesa:=' (0,';
  while Not(Q1.Eof) do begin
      IdMesa:=IdMesa+Q1.FieldByName('id_mesa').AsString+',';

      Q1.Next;
  end;
  IdMesa:=Copy(IdMesa,1,Length(IdMesa)-1)+') ';


  StatusBar1.SimpleText:='Calculando los ingresos de Almuerzos del grupo Alimentos...';
  s:='select v.id_producto, v.desc_prod, v.preciounitneto, v.cantidad, v.hora, v.fecha, v.numero_dia, v.id_familia '
       +'from  ventahist v, familia f '
       +'where v.fecha>="'+DateToStr(desde.DateTime)+'" and v.fecha<"'+DateToStr(hasta.DateTime)+'" and v.id_familia=f.id_familia and f.id_grupomayor='+ID_ALIMENTOS
       +' and v.hora>="'+AlmuerzoDesde.Text+':00" and v.hora<="'+AlmuerzoHasta.Text+':59" and v.id_mesa NOT IN '+IdMesa;
  PQuery(Q1,s,'o','');
  VentaSemanaAlmuerzo:=0;
  VentaFDSAlmuerzo:=0;
  Alimentos:=0;
  while Not(Q1.Eof) do begin
    Alimentos:=RoundN(Q1.FieldByName('preciounitneto').AsFloat*Q1.FieldByName('cantidad').AsFloat);
    case Q1.FieldByName('numero_dia').AsInteger of
          1:VentaFDSAlmuerzo:=VentaFDSAlmuerzo+Alimentos;
          2:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Alimentos;
          3:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Alimentos;
          4:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Alimentos;
          5:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Alimentos;
          6:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Alimentos;
          7:VentaFDSAlmuerzo:=VentaFDSAlmuerzo+Alimentos;
    end;

    Q1.Next;
  end;

  StatusBar1.SimpleText:='Calculando los ingresos de Cenas del grupo Alimentos...';
  s:='select v.id_producto, v.desc_prod, v.preciounitneto, v.cantidad, v.hora, v.fecha, v.numero_dia, v.id_familia '
       +'from  ventahist v, familia f '
       +'where v.fecha>="'+DateToStr(desde.DateTime)+'" and v.fecha<"'+DateToStr(hasta.DateTime)+'" and v.id_familia=f.id_familia and f.id_grupomayor='+ID_ALIMENTOS
       +' and v.hora>="'+CenaDesde.Text+':00" and v.hora<="'+CenaHasta.Text+':59" and v.id_mesa NOT IN '+IdMesa;
  PQuery(Q1,s,'o','');
  VentaSemanaCena:=0;
  VentaFDSCena:=0;
  Alimentos:=0;
  while Not(Q1.Eof) do begin
    Alimentos:=RoundN(Q1.FieldByName('preciounitneto').AsFloat*Q1.FieldByName('cantidad').AsFloat);
    case Q1.FieldByName('numero_dia').AsInteger of
          1:VentaFDSCena:=VentaFDSCena+Alimentos;
          2:VentaSemanaCena:=VentaSemanaCena+Alimentos;
          3:VentaSemanaCena:=VentaSemanaCena+Alimentos;
          4:VentaSemanaCena:=VentaSemanaCena+Alimentos;
          5:VentaSemanaCena:=VentaSemanaCena+Alimentos;
          6:VentaSemanaCena:=VentaSemanaCena+Alimentos;
          7:VentaFDSCena:=VentaFDSCena+Alimentos;
    end;

    Q1.Next;
  end;

  StatusBar1.SimpleText:='Calculando los ingresos de Trasnoche del grupo Alimentos...';
  s:='select v.id_producto, v.desc_prod, v.preciounitneto, v.cantidad, v.hora, v.fecha, v.numero_dia, v.id_familia '
       +'from  ventahist v, familia f '
       +'where v.fecha>="'+DateToStr(desde.DateTime)+'" and v.fecha<"'+DateToStr(hasta.DateTime)+'" and v.id_familia=f.id_familia and f.id_grupomayor='+ID_ALIMENTOS
       +' and v.hora>="'+TrasnocheDesde.Text+':00" and v.hora<="'+TrasnocheHasta.Text+':59" and v.id_mesa NOT IN '+IdMesa;
  PQuery(Q1,s,'o','');
  VentaSemanaTrasnoche:=0;
  VentaFDSTrasnoche:=0;
  Alimentos:=0;
  while Not(Q1.Eof) do begin
    Alimentos:=RoundN(Q1.FieldByName('preciounitneto').AsFloat*Q1.FieldByName('cantidad').AsFloat);
    case Q1.FieldByName('numero_dia').AsInteger of
          1:VentaFDSTrasnoche:=VentaFDSTrasnoche+Alimentos;
          2:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Alimentos;
          3:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Alimentos;
          4:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Alimentos;
          5:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Alimentos;
          6:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Alimentos;
          7:VentaFDSTrasnoche:=VentaFDSTrasnoche+Alimentos;
    end;

    Q1.Next;
  end;


  TotalGRPAlimentos:=VentaSemanaAlmuerzo+VentaFDSAlmuerzo+VentaSemanaCena+VentaFDSCena+VentaSemanaTrasnoche+VentaFDSTrasnoche;
  s:='INSERT INTO rptestado_resultado (alimentos_almuerzo_semana,alimentos_almuerzo_fds,alimentos_cena_semana,'
       +'alimentos_cena_fds,alimentos_trasnoche_semana,alimentos_trasnoche_fds,total_grp_alimentos) values ('
       +FloatToStr(VentaSemanaAlmuerzo)+','
       +FloatToStr(VentaFDSAlmuerzo)+','
       +FloatToStr(VentaSemanaCena)+','
       +FloatToStr(VentaFDSCena)+','
       +FloatToStr(VentaSemanaTrasnoche)+','
       +FloatToStr(VentaFDSTrasnoche)+','
       +FloatToStr(TotalGRPAlimentos)+')';
  PQuery(Q1,s,'e','');

  s:='select last_insert_id() as ultimo';
  Pquery(Q1,s,'o','');
  IdEstadoResultado:=Q1.FieldByName('ultimo').AsString;

  StatusBar1.SimpleText:='Calculando los ingresos de Almuerzo del grupo Liquidos...';
  s:='select v.id_producto, v.desc_prod, v.preciounitneto, v.cantidad, v.hora, v.fecha, v.numero_dia, v.id_familia '
       +'from  ventahist v, familia f '
       +'where v.fecha>="'+DateToStr(desde.DateTime)+'" and v.fecha<"'+DateToStr(hasta.DateTime)+'" and v.id_familia=f.id_familia and f.id_grupomayor='+ID_LIQUIDOS
       +' and v.hora>="'+AlmuerzoDesde.Text+':00" and v.hora<="'+AlmuerzoHasta.Text+':59" and v.id_mesa NOT IN '+IdMesa;
  PQuery(Q1,s,'o','');
  VentaSemanaAlmuerzo:=0;
  VentaFDSAlmuerzo:=0;
  Liquidos:=0;
  while Not(Q1.Eof) do begin
    Liquidos:=RoundN(Q1.FieldByName('preciounitneto').AsFloat*Q1.FieldByName('cantidad').AsFloat);
    case Q1.FieldByName('numero_dia').AsInteger of
          1:VentaFDSAlmuerzo:=VentaFDSAlmuerzo+Liquidos;
          2:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Liquidos;
          3:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Liquidos;
          4:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Liquidos;
          5:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Liquidos;
          6:VentaSemanaAlmuerzo:=VentaSemanaAlmuerzo+Liquidos;
          7:VentaFDSAlmuerzo:=VentaFDSAlmuerzo+Liquidos;
    end;

    Q1.Next;
  end;

  StatusBar1.SimpleText:='Calculando los ingresos de Cenas del grupo Liquidos...';
  s:='select v.id_producto, v.desc_prod, v.preciounitneto, v.cantidad, v.hora, v.fecha, v.numero_dia, v.id_familia '
       +'from  ventahist v, familia f '
       +'where v.fecha>="'+DateToStr(desde.DateTime)+'" and v.fecha<"'+DateToStr(hasta.DateTime)+'" and v.id_familia=f.id_familia and f.id_grupomayor='+ID_LIQUIDOS
       +' and v.hora>="'+CenaDesde.Text+':00" and v.hora<="'+CenaHasta.Text+':59" and v.id_mesa NOT IN '+IdMesa;
  PQuery(Q1,s,'o','');
  VentaSemanaCena:=0;
  VentaFDSCena:=0;
  Liquidos:=0;
  while Not(Q1.Eof) do begin
    Liquidos:=RoundN(Q1.FieldByName('preciounitneto').AsFloat*Q1.FieldByName('cantidad').AsFloat);
    case Q1.FieldByName('numero_dia').AsInteger of
          1:VentaFDSCena:=VentaFDSCena+Liquidos;
          2:VentaSemanaCena:=VentaSemanaCena+Liquidos;
          3:VentaSemanaCena:=VentaSemanaCena+Liquidos;
          4:VentaSemanaCena:=VentaSemanaCena+Liquidos;
          5:VentaSemanaCena:=VentaSemanaCena+Liquidos;
          6:VentaSemanaCena:=VentaSemanaCena+Liquidos;
          7:VentaFDSCena:=VentaFDSCena+Liquidos;
    end;

    Q1.Next;
  end;

  StatusBar1.SimpleText:='Calculando los ingresos de Trasnoche del grupo Liquidos...';
  s:='select v.id_producto, v.desc_prod, v.preciounitneto, v.cantidad, v.hora, v.fecha, v.numero_dia, v.id_familia '
       +'from  ventahist v, familia f '
       +'where v.fecha>="'+DateToStr(desde.DateTime)+'" and v.fecha<"'+DateToStr(hasta.DateTime)+'" and v.id_familia=f.id_familia and f.id_grupomayor='+ID_LIQUIDOS
       +' and v.hora>="'+TrasnocheDesde.Text+':00" and v.hora<="'+TrasnocheHasta.Text+':59" and v.id_mesa NOT IN '+IdMesa;
  PQuery(Q1,s,'o','');
  VentaSemanaTrasnoche:=0;
  VentaFDSTrasnoche:=0;
  Liquidos:=0;
  while Not(Q1.Eof) do begin
    Liquidos:=RoundN(Q1.FieldByName('preciounitneto').AsFloat*Q1.FieldByName('cantidad').AsFloat);
    case Q1.FieldByName('numero_dia').AsInteger of
          1:VentaFDSTrasnoche:=VentaFDSTrasnoche+Liquidos;
          2:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Liquidos;
          3:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Liquidos;
          4:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Liquidos;
          5:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Liquidos;
          6:VentaSemanaTrasnoche:=VentaSemanaTrasnoche+Liquidos;
          7:VentaFDSTrasnoche:=VentaFDSTrasnoche+Liquidos;
    end;

    Q1.Next;
  end;

  TotalGRPLiquidos:=VentaSemanaAlmuerzo+VentaFDSAlmuerzo+VentaSemanaCena+VentaFDSCena+VentaSemanaTrasnoche+VentaFDSTrasnoche;
  s:='Update rptestado_resultado set liquidos_almuerzo_semana='+FloatToStr(VentaSemanaAlmuerzo)+','
        +'liquidos_almuerzo_fds='+FloatToStr(VentaFDSAlmuerzo)+','
        +'liquidos_cena_semana='+FloatToStr(VentaSemanaCena)+','
        +'liquidos_cena_fds='+FloatToStr(VentaFDSCena)+','
        +'liquidos_trasnoche_semana='+FloatToStr(VentaSemanaTrasnoche)+','
        +'liquidos_trasnoche_fds='+FloatToStr(VentaFDSTrasnoche)+','
        +'total_grp_liquidos='+FloatToStr(TotalGRPLiquidos)
        +' where id_estadoresultado='+IdEstadoResultado;
  PQuery(Q1,s,'e','');

  {Costos Alimentos}
  s:='select id_grupo from grupo_articulos where id_grupomayor='+ID_ALIMENTOS;
  PQuery(Q1,s,'o','');
  GrupoArticulos:=' (0,';
  while Not(Q1.Eof) do begin
      GrupoArticulos:=GrupoArticulos+Q1.FieldByName('id_grupo').AsString+',';

      Q1.Next;
  end;
  GrupoArticulos:=Copy(GrupoArticulos,1,Length(GrupoArticulos)-1)+') ';

  StatusBar1.SimpleText:='Calculando los costos del grupo Alimentos...';
  s:='select r.id_articulo, r.sinicial, r.sfinal, r.scompras, r.costo, a.nombre, a.id_grupo '
        +'from rptstockper r, articulo a where r.id_periodo='+Txt_IdPeriodo.Text
        +' and r.id_articulo=a.id_articulo and a.id_grupo in '+GrupoArticulos;
  PQuery(Q1,s,'o','');
  CostoAlimentos:=0;
  while Not(Q1.Eof) do begin
      CostoArticulo:=(Q1.FieldByName('sinicial').AsFloat+Q1.FieldByName('scompras').AsFloat-Q1.FieldByName('sfinal').AsFloat) * Q1.FieldByName('costo').AsFloat;
      CostoAlimentos:=CostoAlimentos+CostoArticulo;

      Q1.Next;
  end;

  s:='update rptestado_resultado set costos_alimentos='+FloatToStr(RoundN(CostoAlimentos))
        +' where id_estadoresultado='+IdEstadoResultado;
  PQuery(Q1,s,'e','');

  {Costos Liquidos}
  s:='select id_grupo from grupo_articulos where id_grupomayor='+ID_LIQUIDOS;
  PQuery(Q1,s,'o','');
  GrupoArticulos:=' (0,';
  while Not(Q1.Eof) do begin
      GrupoArticulos:=GrupoArticulos+Q1.FieldByName('id_grupo').AsString+',';

      Q1.Next;
  end;
  GrupoArticulos:=Copy(GrupoArticulos,1,Length(GrupoArticulos)-1)+') ';

  StatusBar1.SimpleText:='Calculando los costos del grupo Liquidos...';
  s:='select r.id_articulo, r.sinicial, r.sfinal, r.scompras, r.costo, a.nombre, a.id_grupo '
        +'from rptstockper r, articulo a where r.id_periodo='+Txt_IdPeriodo.Text
        +' and r.id_articulo=a.id_articulo and a.id_grupo in '+GrupoArticulos;
  PQuery(Q1,s,'o','');
  CostoLiquidos:=0;
  while Not(Q1.Eof) do begin
      CostoArticulo:=(Q1.FieldByName('sinicial').AsFloat+Q1.FieldByName('scompras').AsFloat-Q1.FieldByName('sfinal').AsFloat) * Q1.FieldByName('costo').AsFloat;
      CostoLiquidos:=CostoLiquidos+CostoArticulo;

      Q1.Next;
  end;

  TotalCostosGrps:=RoundN(CostoAlimentos)+RoundN(CostoLiquidos);
  s:='update rptestado_resultado set costos_liquidos='+FloatToStr(RoundN(CostoLiquidos))+','
        +'total_costos_grp='+FloatToStr(TotalCostosGrps)
        +' where id_estadoresultado='+IdEstadoResultado;
  PQuery(Q1,s,'e','');

  {Se ingresan los campos de llanado manual}
  TotalOtrosCostos:=0;
  TotalSalarios:=0;
  TotalBeneficios:=0;

  Txt_CubAlmSemana.Text:=StringReplace(Txt_CubAlmSemana.Text,',','',[rfReplaceAll]);
  Txt_CubAlmFDS.Text:=StringReplace(Txt_CubAlmFDS.Text,',','',[rfReplaceAll]);
  Txt_CubCenaSemana.Text:=StringReplace(Txt_CubCenaSemana.Text,',','',[rfReplaceAll]);
  Txt_CubCenaFDS.Text:=StringReplace(Txt_CubCenaFDS.Text,',','',[rfReplaceAll]);
  Txt_CubNocheSem.Text:=StringReplace(Txt_CubNocheSem.Text,',','',[rfReplaceAll]);
  Txt_CubNocheFDS.Text:=StringReplace(Txt_CubNocheFDS.Text,',','',[rfReplaceAll]);

  TotalCubiertosAlmuerzo:=StrToFloat(Txt_CubAlmSemana.Text) + StrToFloat(Txt_CubAlmFDS.Text);
  TotalCubiertosCena:=StrToFloat(Txt_CubCenaSemana.Text) + StrToFloat(Txt_CubCenaFDS.Text)
                      +StrToFloat(Txt_CubNocheSem.Text) + StrToFloat(Txt_CubNocheFDS.Text);

  TotalCubiertosCenaSemana:=StrToFloat(Txt_CubCenaSemana.Text)+StrToFloat(Txt_CubNocheSem.Text);
  TotalCubiertosCenaFDS:=StrToFloat(Txt_CubCenaFDS.Text)+StrToFloat(Txt_CubNocheFDS.Text);

  TotalOtrosCostos:=Valores.Vajilla+Valores.Aseo+Valores.SinCobro+Valores.Decoraciones+Valores.Cubiertos;
  TotalOtrosCostos:=TotalOtrosCostos+Valores.Cristaleria+Valores.Gas+Valores.Patentes+Valores.Karaoke;
  TotalOtrosCostos:=TotalOtrosCostos+Valores.Papeleria+Valores.Comunicaciones+Valores.Uniformes+Valores.Utensilios;
  TotalOtrosCostos:=TotalOtrosCostos+Valores.ArriendoLocal+Valores.Reparaciones;
  TotalSalarios:=Valores.Sueldo+Valores.Bonos;
  TotalBeneficios:=Valores.HorasExtras+Valores.Beneficios;

  s:='update rptestado_resultado set otros_ingresos='+FloatToStr(Valores.OtrosIngresos)+','
        +'sueldos='+FloatToStr(Valores.Sueldo)+','
        +'bonos='+FloatToStr(Valores.Bonos)+','
        +'horas_extras='+FloatToStr(Valores.HorasExtras)+','
        +'beneficios='+FloatToStr(Valores.Beneficios)+','
        +'vajilla='+FloatToStr(Valores.Vajilla)+','
        +'productos_aseo='+FloatToStr(Valores.Aseo)+','
        +'regalos_clientes='+FloatToStr(Valores.SinCobro)+','
        +'decoraciones='+FloatToStr(Valores.Decoraciones)+','
        +'cubiertos_mesa_cocina='+FloatToStr(Valores.Cubiertos)+','
        +'cristaleria='+FloatToStr(Valores.Cristaleria)+','
        +'gas='+FloatToStr(Valores.Gas)+','
        +'licencias_patentes='+FloatToStr(Valores.Patentes)+','
        +'entretencion='+FloatToStr(Valores.Karaoke)+','
        +'papeleria='+FloatToStr(Valores.Papeleria)+','
        +'comunicaciones='+FloatToStr(Valores.Comunicaciones)+','
        +'uniformes='+FloatToStr(Valores.Uniformes)+','
        +'utensilios='+FloatToStr(Valores.Utensilios)+','
        +'total_salarios='+FloatToStr(TotalSalarios)+','
        +'total_beneficios='+FloatToStr(TotalBeneficios)+','
        +'total_otros_gastos='+FloatToStr(TotalOtrosCostos)+','
        +'ajuste_caja='+FloatToStr(Valores.Ajustes)+','
        +'arriendo_local='+FloatToStr(Valores.ArriendoLocal)+','
        +'reparaciones='+FloatToStr(Valores.Reparaciones)+','
        +'cubiertos_almuerzo_semana='+Txt_CubAlmSemana.Text+','
        +'cubiertos_almuerzo_fds='+Txt_CubAlmFDS.Text+','
        {
          se sumar los cubuiertos del trasnoche_semana a cena_semana;
          y el trasnoche_fds a la cena_fds
          20/02/2017
          by Alex
        }
        +'cubiertos_cena_semana='+FloatToStr(TotalCubiertosCenaSemana)+','
        +'cubiertos_cena_fds='+FloatToStr(TotalCubiertosCenaFDS)+','
        +'total_cubiertos_almuerzo='+FloatToStr(TotalCubiertosAlmuerzo)+','
        +'total_cubiertos_cena='+FloatToStr(TotalCubiertosCena)
        +' where id_estadoresultado='+IdEstadoResultado;
  PQuery(Q1,s,'e','');

  StatusBar1.SimpleText:='';

  s:='select * from rptestado_resultado where id_estadoresultado='+IdEstadoResultado;
  Application.CreateForm(TFrmRptEstadoResultados,FrmRptEstadoResultados);
  FrmRptEstadoResultados.Lbl_Periodo.Caption:=DBCbx_Periodo.Text;
  FrmRptEstadoResultados.Lbl_Horas.Caption:='Almuerzo '+AlmuerzoDesde.Text+' - '+AlmuerzoHasta.Text+' / Cena '+CenaDesde.Text+' - '+CenaHasta.Text;
  FrmRptEstadoResultados.Query1.Close;
  FrmRptEstadoResultados.Query1.SQL.Clear;
  FrmRptEstadoResultados.Query1.SQL.Add(s);
  FrmRptEstadoResultados.Query1.Open;
  if FrmRptEstadoResultados.Query1.Eof then
      ShowMessage('No existen datos para mostrar')
  else
      //ShowCReport(composite);
      FrmRptEstadoResultados.QR1.Preview;

end;

procedure TFrmEstadoResultados.DbCbx_PeriodoClick(Sender: TObject);
var
  s:string;
begin
 if DbCbx_Periodo.Text <> '' then begin
     s:='select finicio, ftermino from periodo where id_periodo='+IntToStr(DbCbx_Periodo.KeyValue);
     PQuery(Q1,s,'o','');
     Txt_IdPeriodo.Text:=IntToStr(DbCbx_Periodo.KeyValue);
     desde.DateTime:=Q1.FieldByName('finicio').AsDateTime;
     hasta.DateTime:=Q1.FieldByName('ftermino').AsDateTime;     
 end;
end;

procedure TFrmEstadoResultados.Txt_OtrosIngresosEnter(Sender: TObject);
begin
    if Txt_OtrosIngresos.Text <> '' then begin
        Txt_OtrosIngresos.Text:=Trim(Txt_OtrosIngresos.Text);
        Txt_OtrosIngresos.Text:=StringReplace(Txt_OtrosIngresos.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_OtrosIngresosExit(Sender: TObject);
begin
  if Trim(Txt_OtrosIngresos.Text) = '' then
      Txt_OtrosIngresos.Text:='0';

  Valores.OtrosIngresos:=StrToFloat(Txt_OtrosIngresos.text);
  Txt_OtrosIngresos.Text:=Format('%29.0m',[StrToFloat(Txt_OtrosIngresos.text)]);

  Lbl_OtrosIngresos.Caption:=Format('%12.0m',[Valores.OtrosIngresos]);
end;

procedure TFrmEstadoResultados.Txt_CubAlmSemanaKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_CubAlmFDSKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_CubCenaSemanaKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_CubCenaFDSKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;


procedure TFrmEstadoResultados.Txt_ReparacionesKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Txt_ReparacionesEnter(Sender: TObject);
begin
    if Txt_Reparaciones.Text <> '' then begin
        Txt_Reparaciones.Text:=Trim(Txt_Reparaciones.Text);
        Txt_Reparaciones.Text:=StringReplace(Txt_Reparaciones.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_ReparacionesExit(Sender: TObject);
var
  Total:real;
begin
  if Trim(Txt_Reparaciones.Text) = '' then
      Txt_Reparaciones.Text:='0';

  Valores.Reparaciones:=StrToFloat(Txt_Reparaciones.text);
  Txt_Reparaciones.Text:=Format('%29.0m',[StrToFloat(Txt_Reparaciones.text)]);

  Total:=Valores.Vajilla+Valores.Aseo+Valores.SinCobro+Valores.Decoraciones+Valores.Cubiertos;
  Total:=Total+Valores.Cristaleria+Valores.Gas+Valores.Patentes+Valores.Karaoke+Valores.Papeleria;
  Total:=Total+Valores.Comunicaciones+Valores.Uniformes+Valores.Utensilios+Valores.ArriendoLocal;
  Total:=Total+Valores.Reparaciones;

  Lbl_TotalOtrosGastos.Caption:=Format('%12.0m',[Total]);
end;

procedure TFrmEstadoResultados.Txt_ArriendoEnter(Sender: TObject);
begin
    if Txt_Arriendo.Text <> '' then begin
        Txt_Arriendo.Text:=Trim(Txt_Arriendo.Text);
        Txt_Arriendo.Text:=StringReplace(Txt_Arriendo.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_ArriendoExit(Sender: TObject);
begin
  if Trim(Txt_Arriendo.Text) = '' then
      Txt_Arriendo.Text:='0';

  Valores.ArriendoLocal:=StrToFloat(Txt_Arriendo.text);
  Txt_Arriendo.Text:=Format('%29.0m',[StrToFloat(Txt_Arriendo.text)]);
end;

procedure TFrmEstadoResultados.Txt_ArriendoKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),chr(46)]) then
       key:=chr(0);
end;

procedure TFrmEstadoResultados.Button3Click(Sender: TObject);
var
  s:string;
  NumeroDia:integer;
  AlmuerzoSemana,AlmuerzoFDS:real;
  CenaSemana,CenaFDS,Comensales:real;
  TrasnocheSemana,TrasnocheFDS:real;
begin
   if Txt_IdPeriodo.Text = '' then begin
        ShowMessage('Debe seleccionar un PERIODO valido');
        StatusBar1.SimpleText:='';
        Exit;
   end;

   StatusBar1.SimpleText:='Calculando comensales periodo Almuerzo...';
   s:='select fecha, invitados from mesahist where fecha>="'+DateToStr(desde.DateTime)+'" and fecha<"'+DateToStr(hasta.DateTime)+'"'
        +' and abierta>="'+AlmuerzoDesde.Text+':00" and abierta<="'+AlmuerzoHasta.Text+':59"';
   PQuery(Q2,s,'o','');
   Comensales:=0;
   AlmuerzoSemana:=0;
   AlmuerzoFDS:=0;
   while Not(Q2.Eof) do begin
      NumeroDia:=DayOfWeek(Q2.FieldByName('fecha').AsDateTime);
      Comensales:=Q2.FieldByName('invitados').AsFloat;
      case NumeroDia of
           1: AlmuerzoFDS:=AlmuerzoFDS+Comensales;
           2: AlmuerzoSemana:=AlmuerzoSemana+Comensales;
           3: AlmuerzoSemana:=AlmuerzoSemana+Comensales;
           4: AlmuerzoSemana:=AlmuerzoSemana+Comensales;
           5: AlmuerzoSemana:=AlmuerzoSemana+Comensales;
           6: AlmuerzoSemana:=AlmuerzoSemana+Comensales;
           7: AlmuerzoFDS:=AlmuerzoFDS+Comensales;
      end;

      Q2.Next;
   end;

   Txt_CubAlmSemana.Text:=FloatToStr(AlmuerzoSemana);
   Txt_CubAlmFDS.Text:=FloatToStr(AlmuerzoFDS);


   StatusBar1.SimpleText:='Calculando comensales periodo Cena...';
   s:='select fecha, invitados from mesahist where fecha>="'+DateToStr(desde.DateTime)+'" and fecha<"'+DateToStr(hasta.DateTime)+'"'
        +' and abierta>="'+CenaDesde.Text+':00" and abierta<="'+CenaHasta.Text+':59"';
   PQuery(Q2,s,'o','');
   Comensales:=0;
   CenaSemana:=0;
   CenaFDS:=0;
   while Not(Q2.Eof) do begin
      NumeroDia:=DayOfWeek(Q2.FieldByName('fecha').AsDateTime);
      Comensales:=Q2.FieldByName('invitados').AsFloat;
      case NumeroDia of
           1: CenaFDS:=CenaFDS+Comensales;
           2: CenaSemana:=CenaSemana+Comensales;
           3: CenaSemana:=CenaSemana+Comensales;
           4: CenaSemana:=CenaSemana+Comensales;
           5: CenaSemana:=CenaSemana+Comensales;
           6: CenaSemana:=CenaSemana+Comensales;
           7: CenaFDS:=CenaFDS+Comensales;
      end;

      Q2.Next;
   end;

   Txt_CubCenaSemana.Text:=FloatToStr(CenaSemana);
   Txt_CubCenaFDS.Text:=FloatToStr(CenaFDS);


   StatusBar1.SimpleText:='Calculando comensales periodo Trasnoche...';
   s:='select fecha, invitados from mesahist where fecha>="'+DateToStr(desde.DateTime)+'" and fecha<"'+DateToStr(hasta.DateTime)+'"'
        +' and abierta>="'+TrasnocheDesde.Text+':00" and abierta<="'+TrasnocheHasta.Text+':59"';
   PQuery(Q2,s,'o','');
   Comensales:=0;
   TrasnocheSemana:=0;
   TrasnocheFDS:=0;
   while Not(Q2.Eof) do begin
      NumeroDia:=DayOfWeek(Q2.FieldByName('fecha').AsDateTime);
      Comensales:=Q2.FieldByName('invitados').AsFloat;
      case NumeroDia of
           1: TrasnocheFDS:=TrasnocheFDS+Comensales;
           2: TrasnocheSemana:=TrasnocheSemana+Comensales;
           3: TrasnocheSemana:=TrasnocheSemana+Comensales;
           4: TrasnocheSemana:=TrasnocheSemana+Comensales;
           5: TrasnocheSemana:=TrasnocheSemana+Comensales;
           6: TrasnocheSemana:=TrasnocheSemana+Comensales;
           7: TrasnocheFDS:=TrasnocheFDS+Comensales;
      end;

      Q2.Next;
   end;

   Txt_CubNocheSem.Text:=FloatToStr(TrasnocheSemana);
   Txt_CubNocheFDS.Text:=FloatToStr(TrasnocheFDS);

   Txt_CubAlmSemana.Text:=Format('%18.0m',[StrToFloat(Txt_CubAlmSemana.text)]);
   Txt_CubAlmFDS.Text:=Format('%18.0m',[StrToFloat(Txt_CubAlmFDS.text)]);
   Txt_CubCenaSemana.Text:=Format('%18.0m',[StrToFloat(Txt_CubCenaSemana.text)]);
   Txt_CubCenaFDS.Text:=Format('%18.0m',[StrToFloat(Txt_CubCenaFDS.text)]);
   Txt_CubNocheSem.Text:=Format('%18.0m',[StrToFloat(Txt_CubNocheSem.text)]);
   Txt_CubNocheFDS.Text:=Format('%18.0m',[StrToFloat(Txt_CubNocheFDS.text)]);

   StatusBar1.SimpleText:='Cantidad de comensales por periodos OK!.';
end;

procedure TFrmEstadoResultados.CompositeAddReports(Sender: TObject);
begin
    composite.Reports.Add(FrmRptEstadoResultados.QR1);
    //composite.Reports.Add( FrmRptEstadoResultados.QR2);
end;

procedure TFrmEstadoResultados.Txt_CubAlmSemanaEnter(Sender: TObject);
begin
    if Txt_CubAlmSemana.Text <> '' then begin
        Txt_CubAlmSemana.Text:=Trim(Txt_CubAlmSemana.Text);
        Txt_CubAlmSemana.Text:=StringReplace(Txt_CubAlmSemana.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_CubAlmFDSEnter(Sender: TObject);
begin
    if Txt_CubAlmFDS.Text <> '' then begin
        Txt_CubAlmFDS.Text:=Trim(Txt_CubAlmFDS.Text);
        Txt_CubAlmFDS.Text:=StringReplace(Txt_CubAlmFDS.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_CubCenaSemanaEnter(Sender: TObject);
begin
    if Txt_CubCenaSemana.Text <> '' then begin
        Txt_CubCenaSemana.Text:=Trim(Txt_CubCenaSemana.Text);
        Txt_CubCenaSemana.Text:=StringReplace(Txt_CubCenaSemana.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_CubCenaFDSEnter(Sender: TObject);
begin
    if Txt_CubCenaFDS.Text <> '' then begin
        Txt_CubCenaFDS.Text:=Trim(Txt_CubCenaFDS.Text);
        Txt_CubCenaFDS.Text:=StringReplace(Txt_CubCenaFDS.Text,',','',[rfReplaceAll]);
    end;
end;

procedure TFrmEstadoResultados.Txt_CubAlmSemanaExit(Sender: TObject);
begin
  if Trim(Txt_CubAlmSemana.Text) = '' then
      Txt_CubAlmSemana.Text:='0';

  Txt_CubAlmSemana.Text:=Format('%18.0m',[StrToFloat(Txt_CubAlmSemana.text)]);
end;

procedure TFrmEstadoResultados.Txt_CubAlmFDSExit(Sender: TObject);
begin
  if Trim(Txt_CubAlmFDS.Text) = '' then
      Txt_CubAlmFDS.Text:='0';

  Txt_CubAlmFDS.Text:=Format('%18.0m',[StrToFloat(Txt_CubAlmFDS.text)]);
end;

procedure TFrmEstadoResultados.Txt_CubCenaSemanaExit(Sender: TObject);
begin
  if Trim(Txt_CubCenaSemana.Text) = '' then
      Txt_CubCenaSemana.Text:='0';

  Txt_CubCenaSemana.Text:=Format('%18.0m',[StrToFloat(Txt_CubCenaSemana.text)]);
end;

procedure TFrmEstadoResultados.Txt_CubCenaFDSExit(Sender: TObject);
begin
  if Trim(Txt_CubCenaFDS.Text) = '' then
      Txt_CubCenaFDS.Text:='0';

  Txt_CubCenaFDS.Text:=Format('%18.0m',[StrToFloat(Txt_CubCenaFDS.text)]);
end;

end.
