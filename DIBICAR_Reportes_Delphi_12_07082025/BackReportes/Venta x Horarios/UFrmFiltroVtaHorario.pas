unit UFrmFiltroVtaHorario;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Db, Data.Win.ADODB, QuickRpt, Vcl.DBCtrls, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxTL, cxClasses, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid;

type
  TFrmFiltroVtaHorario = class(TForm)
    GroupBox1: TGroupBox;
    FechaDesde: TDateTimePicker;
    Label1: TLabel;
    FechaHasta: TDateTimePicker;
    label2: TLabel;
    chkFecha: TCheckBox;
    GroupBox2: TGroupBox;
    chkHora: TCheckBox;
    GroupBox3: TGroupBox;
    chkFamilia: TCheckBox;
    DataSource1: TDataSource;
    Button1: TButton;
    GroupBox4: TGroupBox;
    chkProducto: TCheckBox;
    DataSource2: TDataSource;
    PB: TProgressBar;
    cbFamilia: TDBLookupComboBox;
    cbProducto: TDBLookupComboBox;
    Button2: TButton;
    cbHoraDesde: TComboBox;
    cbHoraHasta: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    chkColor: TRadioButton;
    chkByN: TRadioButton;
    Q1: TADOQuery;
    Q2: TADOQuery;
    Q1id_familia: TIntegerField;
    Q1descripcion: TWideStringField;
    Q2id_producto: TIntegerField;
    Q2id_familia: TIntegerField;
    Q2descripcion: TWideStringField;
    cxgrilla_VentaPorHorario: TcxGrid;
    cxgrilla_VentaPorHorarioDBTableView1: TcxGridDBTableView;
    cxgrilla_VentaPorHorarioDBTableView1ID_MENUESPECIAL: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioDBTableView1DESCRIPCION: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioDBTableView1OPERADOR: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioDBTableView1FECHA: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioDBTableView1ID_MESA: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioDBTableView1CANTIDAD: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioDBTableView1PRECIO: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioDBTableView1DIFERENCIA: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioDBTableView1TOTAL: TcxGridDBColumn;
    cxgrilla_VentaPorHorarioLevel1: TcxGridLevel;
    SaveDialog1: TSaveDialog;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    cxStyle11: TcxStyle;
    cxStyle12: TcxStyle;
    TreeListStyleSheetEggplant: TcxTreeListStyleSheet;
    ds_VentaPorHorario: TDataSource;
    SaveDialog2: TSaveDialog;
    procedure Button1Click(Sender: TObject);
    procedure cbFamiliaExit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure chkHoraClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chkFechaClick(Sender: TObject);
    procedure chkProductoClick(Sender: TObject);
    procedure chkFamiliaClick(Sender: TObject);
    //Function Periodo(hora:ttime):String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVtaHorario: TFrmFiltroVtaHorario;

implementation

uses Shared, DmBD, UFrmFirma, UFrmGraficosVtaHorario;

{$R *.DFM}

function Periodo(CB:TComboBox):String;
var

   s : String;

begin

   if trim(CB.Text)='' then begin

      Showmessage('Período no válido');

      Result:='00';

      Exit;

   end;

   s := trim(copy(CB.text,1,2));

   if   s = '06'
   then Result:='6';

   if   s = '07'
   then Result:='7';

   if   s = '08'
   then Result:='8';

   if   s = '09'
   then Result:='9';

   if   s = '10'
   then Result:='10';

   if   s = '11'
   then Result:='11';

   if   s = '12'
   then Result:='12';

   if   s = '13'
   then Result:='13';

   if   s = '14'
   then Result:='14';

   if   s = '15'
   then Result:='15';

   if   s = '16'
   then Result:='16';

   if   s = '17'
   then Result:='17';

   if   s = '18'
   then Result:='18';

   if   s = '19'
   then Result:='19';

   if   s = '20'
   then Result:='20';

   if   s = '21'
   then Result:='21';

   if   s = '22'
   then Result:='22';

   if   s = '23'
   then Result:='23';

   if   s = '00'
   then Result:='24';

   if   s = '01'
   then Result:='25';

   if   s = '02'
   then Result:='26';

   if   s = '03'
   then Result:='27';

   if   s = '04'
   then Result:='28';

   if   s = '05'
   then Result:='29';

end;

procedure TFrmFiltroVtaHorario.Button1Click(Sender: TObject);
var

   s , FiltroFecha, FiltroFecha2, FiltroPeriodoHoras, FiltroFamilia, FiltroProducto : string;

   Total1 : Real;

begin

   if not chkFecha.Checked then

   if Application.messagebox('No especificar un rango de fecha puede '+chr(13)
                           + 'hacer que el informe tarde varios minutos aparecer.'+chr(13)+chr(13)
                           + '¿ Desea ejecutar el informe de todas maneras?','Advertencia',MB_YESNO)=IDNO
   then Exit;

   SetFormats;

   Application.CreateForm(TFrmGraficoVtaHorario, FrmGraficoVtaHorario);

   FrmGraficoVtaHorario.lblfecha.caption := 'Dia Reporte: '+FormatDateTime('dd/mm/yyyy',date);

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   FiltroFecha        := '';
   FiltroFecha2       := '';
   FiltroPeriodoHoras := '';
   FiltroFamilia      := '';
   FiltroProducto     := '';

   if chkFecha.Checked then begin

      FiltroFecha  := ' AND fecha >= '''+DateToStr(FechaDesde.date)+''' AND fecha <= '''+DateToStr(FechaHasta.date)+'''';

      FiltroFecha2 := ' AND v.fecha >= '''+DateToStr(FechaDesde.date)+''' AND v.fecha <= '''+DateToStr(FechaHasta.date)+'''';


      FrmGraficoVtaHorario.lblfecha.Caption:='Desde el '+trim(FormatDateTime('dd-mm-yyyy',FechaDesde.date))+'  Hasta el '+trim(FormatDateTime('dd-mm-yyyy',FechaHasta.date));

   end;

   s := 'select sum(preciounit*cantidad) as total from ventahist WHERE cantidad IS NOT NULL ' + FiltroFecha;

   PQueryADO(ModuloBD.qSS, s, 'o', 'Reporte Venta Horaria');

   FrmGraficoVtaHorario.lbltotal.Caption := Format('%0.0n', [ModuloBD.qSS.fieldbyname('total').asFloat]);

   Total1 := ModuloBD.qSS.fieldbyname('total').asFloat;

   FrmGraficoVtaHorario.TOTAL_PERIODO := ModuloBD.qSS.fieldbyname('total').AsFloat;

   s := 'SELECT sum(v.preciounit*v.cantidad) AS total, v.fecha, v.id_producto, v.id_familia, p.descripcion producto, f.descripcion familia, '
      + 'CASE '
      + 'WHEN LEFT(cast(v.hora as char),2)=''06'' THEN ''6'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''07'' THEN ''7'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''08'' THEN ''8'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''09'' THEN ''9'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''10'' THEN ''10'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''11'' THEN ''11'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''12'' THEN ''12'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''13'' THEN ''13'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''14'' THEN ''14'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''15'' THEN ''15'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''16'' THEN ''16'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''17'' THEN ''17'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''18'' THEN ''18'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''19'' THEN ''19'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''20'' THEN ''20'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''21'' THEN ''21'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''22'' THEN ''22'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''23'' THEN ''23'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''00'' THEN ''24'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''01'' THEN ''25'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''02'' THEN ''26'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''03'' THEN ''27'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''04'' THEN ''28'' '
      + 'WHEN LEFT(cast(v.hora as char),2)=''05'' THEN ''29'' '
      + 'END AS periodo '
      + 'FROM ventahist v, producto p, familia f WHERE p.id_familia=f.id_familia AND v.id_familia=f.id_familia AND v.id_producto=p.id_producto '
      + FiltroFecha2
      + ' GROUP BY v.fecha, v.id_producto, v.id_familia, p.descripcion,f.descripcion, v.hora ';

   PQueryADO(ModuloBD.qSS, s, 'o', 'Reporte venta horaria');

   s := 'Delete from rptVentaHorario';

   PQueryADO(ModuloBD.qSS2,s,'e','Reporte venta horaria');

   PB.Position := 0;

   PB.Max := ModuloBD.qSS.RecordCount;

   ModuloBD.qSS.First;

   While not ModuloBD.qSS.eof do begin

      s := 'INSERT INTO rptVentaHorario (Total, Fecha, id_producto, id_familia, producto, familia, periodo) VALUES ( '
         + ModuloBD.qSS.fieldbyname('Total').asstring + ','
         + '''' + DateToStr(ModuloBD.qSS.fieldbyname('Fecha').asdatetime) + ''','
         + ModuloBD.qSS.fieldbyname('id_producto').asstring + ','
         + ModuloBD.qSS.fieldbyname('id_familia').asstring + ','
         + '''' + ModuloBD.qSS.fieldbyname('producto').asstring + ''','
         + '''' + ModuloBD.qSS.fieldbyname('familia').asstring + ''','
         + ModuloBD.qSS.fieldbyname('periodo').asstring + ')';

      PQueryADO(ModuloBD.qSS2,s,'e','Reporte venta horaria');

      ModuloBD.qSS.Next;

      PB.StepIt;

   end;

   ModuloBD.qSS.close;

   s := 'SELECT distinct(periodo) FROM rptVentaHorario';

   PQueryADO(ModuloBD.qSS,s,'o','Reporte venta horaria');

   PB.Position := 0;

   PB.Max := ModuloBD.qSS.RecordCount;

   ModuloBD.qSS.First;

   while not ModuloBD.qSS.eof do begin

      s := 'SELECT sum(total) as SumaPeriodo,periodo FROM rptventahorario WHERE periodo='+ModuloBD.qSS.FieldByName('periodo').AsString+' GROUP BY periodo';

      PQueryADO(ModuloBD.qSS2,s,'o','Reporte venta horaria');

      s := 'UPDATE rptVentaHorario SET TotalPeriodo='+ModuloBD.qSS2.FieldByName('SumaPeriodo').AsString+' WHERE periodo='+ModuloBD.qSS.FieldByName('periodo').AsString;

      PQueryADO(ModuloBD.qSS2,s,'e','Reporte venta horaria');

      ModuloBD.qSS.Next;

      PB.StepIt;

   end;

   if chkHora.Checked then begin

      FrmGraficoVtaHorario.LblHora.Caption := 'Desde las ' + cbHoraDesde.text + ' hrs. Hasta las ' + cbHoraHasta.text + ' hrs.';

      FiltroPeriodoHoras := ' AND periodo BETWEEN '+Periodo(cbHoraDesde)+' AND '+IntToStr(StrToInt(Periodo(cbHoraHasta))-1);

   end
   else FrmGraficoVtaHorario.LblHora.Caption := '';

   If (chkFamilia.Checked) and (trim(Q1id_familia.AsString) <> '') then begin

      FiltroFamilia := ' AND id_familia='+Q1id_familia.AsString;

      FrmGraficoVtaHorario.LblFam.Caption:='Familia: '+trim(Q1descripcion.AsString);

   end
   else FrmGraficoVtaHorario.LblFam.Caption:='';


   If (chkProducto.Checked) and (trim(Q2id_producto.AsString) <> '') then begin

      FiltroProducto := ' AND id_producto='+Q2id_producto.AsString;

      FrmGraficoVtaHorario.lbLProd.Caption:='Producto: '+trim(Q2descripcion.AsString);

   end
   else FrmGraficoVtaHorario.lbLProd.Caption:='';


   s := 'SELECT periodo, '
      + 'CASE '
      + 'WHEN periodo=6 THEN ''De 06:00 a 07:00'' '
      + 'WHEN periodo=7 THEN ''De 07:00 a 08:00'' '
      + 'WHEN periodo=8 THEN ''De 08:00 a 09:00'' '
      + 'WHEN periodo=9 THEN ''De 09:00 a 10:00'' '
      + 'WHEN periodo=10 THEN ''De 10:00 a 11:00'' '
      + 'WHEN periodo=11 THEN ''De 11:00 a 12:00'' '
      + 'WHEN periodo=12 THEN ''De 12:00 a 13:00'' '
      + 'WHEN periodo=13 THEN ''De 13:00 a 14:00'' '
      + 'WHEN periodo=14 THEN ''De 14:00 a 15:00'' '
      + 'WHEN periodo=15 THEN ''De 15:00 a 16:00'' '
      + 'WHEN periodo=16 THEN ''De 16:00 a 17:00'' '
      + 'WHEN periodo=17 THEN ''De 17:00 a 18:00'' '
      + 'WHEN periodo=18 THEN ''De 18:00 a 19:00'' '
      + 'WHEN periodo=19 THEN ''De 19:00 a 20:00'' '
      + 'WHEN periodo=20 THEN ''De 20:00 a 21:00'' '
      + 'WHEN periodo=21 THEN ''De 21:00 a 22:00'' '
      + 'WHEN periodo=22 THEN ''De 22:00 a 23:00'' '
      + 'WHEN periodo=23 THEN ''De 23:00 a 00:00'' '
      + 'WHEN periodo=24 THEN ''De 00:00 a 01:00'' '
      + 'WHEN periodo=25 THEN ''De 01:00 a 02:00'' '
      + 'WHEN periodo=26 THEN ''De 02:00 a 03:00'' '
      + 'WHEN periodo=27 THEN ''De 03:00 a 04:00'' '
      + 'WHEN periodo=28 THEN ''De 04:00 a 05:00'' '
      + 'WHEN periodo=29 THEN ''De 05:00 a 06:00'' '
      + 'END '
      + 'AS PeriodoGlosa, SUM(total) as Totalito, TotalPeriodo '
      + 'FROM rptventahorario WHERE periodo IS NOT NULL '
      + FiltroPeriodoHoras
      + FiltroFamilia
      + FiltroProducto
      + ' GROUP BY periodo, totalperiodo';

   {
   FrmRptVtaHorario.ADOQuery1.close;

   FrmRptVtaHorario.ADOQuery1.SQL.clear;

   FrmRptVtaHorario.ADOQuery1.SQL.Add(s);

   FrmRptVtaHorario.ADOQuery1.Open;

   if   chkColor.checked
   then FrmRptVtaHorario.Grafico.Chart.SeriesList[0].ColorEachPoint := true
   else FrmRptVtaHorario.Grafico.Chart.SeriesList[0].ColorEachPoint := false;
   }

   FrmGraficoVtaHorario.Q1.Close;

   FrmGraficoVtaHorario.Q1.SQL.Clear;

   FrmGraficoVtaHorario.Q1.SQL.Add(s);

   FrmGraficoVtaHorario.Q1.Open;

   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

   FrmGraficoVtaHorario.ShowModal;

   LiberarMemoria;

   //qrc_ventahorario.Preview;

   FrmGraficoVtaHorario.Free;

end;

procedure TFrmFiltroVtaHorario.cbFamiliaExit(Sender: TObject);
begin

  If Q1id_familia.AsString <> '' then begin
    Q2.close;
    Q2.SQL.clear;
    Q2.SQL.Add('select id_producto,id_familia,descripcion from producto WHERE id_familia = '+Q1id_familia.AsString);
    Q2.open;
  end;

end;


procedure TFrmFiltroVtaHorario.Button2Click(Sender: TObject);
begin
  FrmFiltroVtaHorario.Close;
end;

procedure TFrmFiltroVtaHorario.chkHoraClick(Sender: TObject);
begin
  If chkHora.Checked then Begin
    cbHoraDesde.Enabled:=true;
    cbHoraHasta.Enabled:=true;
  end else begin
    cbHoraDesde.Enabled:=false;
    cbHoraHasta.Enabled:=false;
  end;
end;

procedure TFrmFiltroVtaHorario.FormCreate(Sender: TObject);
begin
  chkHora.Checked:=false;
  chkFamilia.checked:=false;
  chkProducto.checked:=false;
  chkHoraClick(sender);
  chkFamiliaClick(sender);
  chkProductoClick(sender);
  FechaDesde.date:=Date();
  Fechahasta.date:=Date();

end;

procedure TFrmFiltroVtaHorario.chkFechaClick(Sender: TObject);
begin
  If chkFecha.Checked then Begin
    FechaDesde.Enabled:=true;
    FechaHasta.Enabled:=true;
  end else begin
    FechaDesde.Enabled:=false;
    FechaHasta.Enabled:=false;
  end;
end;

procedure TFrmFiltroVtaHorario.chkProductoClick(Sender: TObject);
begin
  If chkProducto.Checked then Begin
    cbProducto.enabled:=true;
  end else begin
    cbProducto.Enabled:=false;
  end;
end;

procedure TFrmFiltroVtaHorario.chkFamiliaClick(Sender: TObject);
begin
  If chkFamilia.Checked then Begin
    cbFamilia.Enabled:=true;
  end else begin
    cbFamilia.Enabled:=false;
  end;
end;

end.
