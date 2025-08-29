unit UFrmFiltroRankingCompras;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, Vcl.DBCtrls, cxCheckBox, cxRadioGroup,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Data.DB, Data.Win.ADODB,
  Vcl.Menus, cxButtons, System.ImageList, Vcl.ImgList, cxImageList, DateUtils;

type
  TFrmFiltroRankingCompras = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    fechadesde: TcxDateEdit;
    fechahasta: TcxDateEdit;
    Panel4: TPanel;
    Panel7: TPanel;
    Label10: TLabel;
    cxb_anios: TcxComboBox;
    Label6: TLabel;
    rdb_uno: TcxRadioButton;
    chk_fecha: TcxCheckBox;
    chk_anio: TcxCheckBox;
    rdb_dos: TcxRadioButton;
    rdb_tres: TcxRadioButton;
    rdb_cuatro: TcxRadioButton;
    chk_periodo: TcxCheckBox;
    QryGrupo: TADOQuery;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    QryProveedor: TADOQuery;
    Panel1: TPanel;
    chk_grupo: TcxCheckBox;
    cbxgrupo: TcxLookupComboBox;
    Panel2: TPanel;
    chk_proveedor: TcxCheckBox;
    cbxproveedor: TcxLookupComboBox;
    cbx_periodo: TcxLookupComboBox;
    Txt_Periodo: TcxTextEdit;
    dsPeriodo: TDataSource;
    qPeriodo: TADOQuery;
    bntconsulta: TcxButton;
    btnsalir: TcxButton;
    ilMedium: TcxImageList;
    Panel5: TPanel;
    chk_top: TcxCheckBox;
    rdb_topcompras: TcxRadioButton;
    rdb_topmoneda: TcxRadioButton;
    procedure btnsalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);
    procedure chk_anioClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
    procedure bntconsultaClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure chk_topClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRankingCompras: TFrmFiltroRankingCompras;

implementation

uses UFrmRankingCompras, shared, DmBD;

{$R *.dfm}

procedure TFrmFiltroRankingCompras.bntconsultaClick(Sender: TObject);
var

   s, dia, mes, anio, fecha1, fecha2 : string;

   IdMovAnt, IdMovActual, IdPeriodoAnt : integer;

   FInicio, FTermino : TDate;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   Application.CreateForm(TFrmRankingCompra, FrmRankingCompra);

   if chk_fecha.Checked then begin

      FrmRankingCompra.FiltroFechasFact := ' and f.fecha>=' + QuotedStr(DateToStr(fechadesde.Date))
                                          +' and f.fecha<=' + QuotedStr(DateToStr(fechahasta.Date));

      FrmRankingCompra.FiltroFechasGuia := ' and g.fecha>=' + QuotedStr(DateToStr(fechadesde.Date))
                                          +' and g.fecha<=' + QuotedStr(DateToStr(fechahasta.Date));

      FrmRankingCompra.FiltroFechasBole := ' and bc.fecha_compra>=' + QuotedStr(DateToStr(fechadesde.Date))
                                          +' and bc.fecha_compra<=' + QuotedStr(DateToStr(fechahasta.Date));

      FrmRankingCompra.FiltroFechasNC   := ' AND nc.nc_fecha>=' + QuotedStr(DateToStr(fechadesde.Date))
                                          +' and nc.nc_fecha<=' + QuotedStr(DateToStr(fechahasta.Date));

      FrmRankingCompra.fdesde := DateToStr(fechadesde.Date);
      FrmRankingCompra.fhasta := DateToStr(fechahasta.Date);

      FrmRankingCompra.f_desde := fechadesde.Date;
      FrmRankingCompra.f_hasta := fechahasta.Date;

      FrmRankingCompra.FiltroPeriodoFact := '';
      FrmRankingCompra.FiltroPeriodoGuia := '';
      FrmRankingCompra.FiltroPeriodoBole := '';
      FrmRankingCompra.FiltroPeriodoNC   := '';

   end;

   if chk_anio.Checked then begin

      dia   := '01';
      mes   := '01';
      anio  := cxb_anios.Text;
      fecha1 := anio+'-'+mes+'-'+dia;

      dia   := '31';
      mes   := '12';
      anio  := cxb_anios.Text;
      fecha2 := anio+'-'+mes+'-'+dia;

      if rdb_uno.Checked then begin

         dia   := '01';
         mes   := '01';
         anio  := cxb_anios.Text;
         fecha1 := anio+'-'+mes+'-'+dia;

         dia   := '31';
         mes   := '03';
         anio  := cxb_anios.Text;
         fecha2 := anio+'-'+mes+'-'+dia;

      end
      else
      if rdb_dos.Checked then begin

         dia   := '01';
         mes   := '04';
         anio  := cxb_anios.Text;
         fecha1 := anio+'-'+mes+'-'+dia;

         dia   := '30';
         mes   := '06';
         anio  := cxb_anios.Text;
         fecha2 := anio+'-'+mes+'-'+dia;

      end
      else
      if rdb_tres.Checked then begin

         dia   := '01';
         mes   := '07';
         anio  := cxb_anios.Text;
         fecha1 := anio+'-'+mes+'-'+dia;

         dia   := '30';
         mes   := '09';
         anio  := cxb_anios.Text;
         fecha2 := anio+'-'+mes+'-'+dia;

      end
      else
      if rdb_cuatro.Checked then begin

         dia   := '01';
         mes   := '10';
         anio  := cxb_anios.Text;
         fecha1 := anio+'-'+mes+'-'+dia;

         dia   := '31';
         mes   := '12';
         anio  := cxb_anios.Text;
         fecha2 := anio+'-'+mes+'-'+dia;

      end;

      FrmRankingCompra.FiltroFechasFact := ' and f.fecha>=' + QuotedStr(fecha1)
                                          +' and f.fecha<=' + QuotedStr(fecha2);

      FrmRankingCompra.FiltroFechasGuia := ' and g.fecha>=' + QuotedStr(fecha1)
                                          +' and g.fecha<=' + QuotedStr(fecha2);

      FrmRankingCompra.FiltroFechasBole := ' and bc.fecha_compra>=' + QuotedStr(fecha1)
                                          +' and bc.fecha_compra<=' + QuotedStr(fecha2);

      FrmRankingCompra.FiltroFechasNC   := ' AND nc.nc_fecha>=' + QuotedStr(fecha1)
                                          +' and nc.nc_fecha<=' + QuotedStr(fecha2);

      FrmRankingCompra.fdesde := fecha1;
      FrmRankingCompra.fhasta := fecha2;

      FrmRankingCompra.f_desde := StrToDate(fecha1);
      FrmRankingCompra.f_hasta := StrToDate(fecha2);

      FrmRankingCompra.FiltroPeriodoFact := '';
      FrmRankingCompra.FiltroPeriodoGuia := '';
      FrmRankingCompra.FiltroPeriodoBole := '';
      FrmRankingCompra.FiltroPeriodoNC   := '';

   end;

   if   chk_grupo.Checked
   then FrmRankingCompra.fgrupo := ' AND ga.id_grupo =' + FloatToStr(cbxgrupo.EditValue) + ' '
   else FrmRankingCompra.fgrupo := ' ';

   if chk_proveedor.Checked then begin

      FrmRankingCompra.fproveedor1       := ' AND f.id_proveedor=' + FloatToStr(cbxproveedor.EditValue) + ' ';
      FrmRankingCompra.fproveedor2       := ' AND g.id_proveedor=' + FloatToStr(cbxproveedor.EditValue) + ' ';
      FrmRankingCompra.fproveedor3       := ' AND bc.id_proveedor=' + FloatToStr(cbxproveedor.EditValue) + ' ';
      FrmRankingCompra.FiltroProveedorNC := ' AND nc.id_proveedor=' + FloatToStr(cbxproveedor.EditValue) + ' ';

   end
   else begin

      FrmRankingCompra.fproveedor1       := ' ';
      FrmRankingCompra.fproveedor2       := ' ';
      FrmRankingCompra.fproveedor3       := ' ';
      FrmRankingCompra.FiltroProveedorNC := ' ';

   end;

   if chk_periodo.Checked then begin

      if Trim(Txt_Periodo.Text) = '' then begin

         ShowMessage('Debe seleccionar un periodo.');

         Exit;

      end;

      FormatSettings.DateSeparator   := '-';
      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      s:='select finicio, ftermino, id_mov from periodo where id_periodo='+Txt_Periodo.Text;
      PQueryADO(ModuloBD.qSS, s, 'o', '');

      FInicio      := ModuloBD.qSS.FieldByName('finicio').AsDateTime;
      FTermino     := ModuloBD.qSS.FieldByName('ftermino').AsDateTime;
      IdMovActual  := ModuloBD.qSS.FieldByName('id_mov').AsInteger;
      IdPeriodoAnt := StrToInt(Txt_Periodo.Text) - 1;

      if IdPeriodoAnt = 0 then begin

         IdPeriodoAnt := 1;
         IdMovAnt     := 0;

      end
      else begin

         s := 'select id_mov from periodo where id_periodo='+IntToStr(IdPeriodoAnt);

         PQueryADO(ModuloBD.qSS, s, 'o', '');

         IdMovAnt := ModuloBD.qSS.FieldByName('id_mov').AsInteger;

      end;

      FrmRankingCompra.fdesde := DateToStr(FInicio);
      FrmRankingCompra.fhasta := DateToStr(FTermino);

      FrmRankingCompra.f_desde := FInicio;
      FrmRankingCompra.f_hasta := FTermino;

      FrmRankingCompra.FiltroFechasFact := '';
      FrmRankingCompra.FiltroFechasGuia := '';
      FrmRankingCompra.FiltroFechasBole := '';
      FrmRankingCompra.FiltroFechasNC   := '';

      FrmRankingCompra.FiltroPeriodoFact := ' and f.id_periodo='+Txt_Periodo.Text;
      FrmRankingCompra.FiltroPeriodoGuia := ' and g.id_mov>'+IntToStr(IdMovAnt)+' and g.id_mov<'+IntToStr(IdMovActual);
      FrmRankingCompra.FiltroPeriodoBole := ' and bc.id_mov>'+IntToStr(IdMovAnt)+' and bc.id_mov<'+IntToStr(IdMovActual);
      FrmRankingCompra.FiltroPeriodoNC   := ' AND nc.id_mov>'+IntToStr(IdMovAnt)+' AND nc.id_mov<'+IntToStr(IdMovActual);

   end;

   if chk_top.Checked then begin

      if rdb_topcompras.Checked then begin

         FrmRankingCompra.OrdenTop := ' ORDER BY N_Compras DESC';

         FrmRankingCompra.Lbl_Orden.Caption := 'Orden del reporte: Total de facturas compradas';


      end
      else begin

         FrmRankingCompra.OrdenTop := ' ORDER BY Total DESC';

         FrmRankingCompra.Lbl_Orden.Caption := 'Orden del reporte: Total de compras';

      end;

   end;

   //FrmRankingCompra.topvalor := ' 100 ';

   FrmRankingCompra.consulta;

   if FrmRankingCompra.QryRankingcompra.RecordCount = 0 then begin

      ShowMessage('No existen datos para mostrar.');

      FrmRankingCompra.Release;

      Exit;

   end;

   FrmRankingCompra.bntconsulta.Click;

   FrmRankingCompra.ShowModal;

   FrmRankingCompra.Release;

end;

procedure TFrmFiltroRankingCompras.btnsalirClick(Sender: TObject);
begin

   Close;

end;

procedure TFrmFiltroRankingCompras.cbx_periodoClick(Sender: TObject);
begin

   Txt_Periodo.Text := IntToStr(cbx_periodo.EditValue);

end;

procedure TFrmFiltroRankingCompras.chk_anioClick(Sender: TObject);
begin

   if chk_anio.Checked then begin

      cxb_anios.Enabled  := True;

      rdb_uno.Enabled    := True;

      rdb_dos.Enabled    := True;

      rdb_tres.Enabled   := True;

      rdb_cuatro.Enabled := True;

      chk_fecha.Checked  := False;

      chk_fecha.Enabled  := False;

   end
   else
   begin

      cxb_anios.ItemIndex := -1;

      rdb_uno.Checked     := False;

      rdb_dos.Checked     := False;

      rdb_tres.Checked    := False;

      rdb_cuatro.Checked  := False;

      cxb_anios.Enabled   := False;

      rdb_uno.Enabled     := False;

      rdb_dos.Enabled     := False;

      rdb_tres.Enabled    := False;

      rdb_cuatro.Enabled  := False;

      chk_fecha.Enabled   := True;

      chk_fecha.Checked   := True;

   end;

end;

procedure TFrmFiltroRankingCompras.chk_fechaClick(Sender: TObject);
begin

   if chk_fecha.Checked then begin

      fechadesde.Enabled := True;

      fechahasta.Enabled := True;

   end
   else
   begin

      fechadesde.Enabled := False;

      fechahasta.Enabled := False;

   end;

end;

procedure TFrmFiltroRankingCompras.chk_grupoClick(Sender: TObject);
begin

   if   chk_grupo.Checked
   then cbxgrupo.Enabled := True
   else
   begin

      cbxgrupo.EditValue := -1;

      cbxgrupo.Enabled   := False;

   end;

end;

procedure TFrmFiltroRankingCompras.chk_periodoClick(Sender: TObject);
begin

   if chk_periodo.Checked then begin

      cbx_periodo.Enabled := True;

      Txt_Periodo.Enabled := True;

      chk_fecha.Checked   := False;

      chk_fecha.Enabled   := False;

      chk_anio.Enabled    := False;

   end
   else
   begin

      cbx_periodo.EditValue := -1;

      Txt_Periodo.Text      := '';

      cbx_periodo.Enabled   := False;

      Txt_Periodo.Enabled   := False;

      chk_fecha.Enabled     := True;

      chk_fecha.Checked     := True;

      chk_anio.Enabled      := True;

      chk_anio.Checked      := False;

   end;

end;

procedure TFrmFiltroRankingCompras.chk_proveedorClick(Sender: TObject);
begin

   if   chk_proveedor.Checked
   then cbxproveedor.Enabled := True
   else
   begin

      cbxproveedor.EditValue := -1;

      cbxproveedor.Enabled   := False;

   end;

end;

procedure TFrmFiltroRankingCompras.chk_topClick(Sender: TObject);
begin

   if chk_top.Checked then begin

      rdb_topcompras.Enabled := True;

      rdb_topmoneda.Enabled  := True;

   end
   else begin

      rdb_topcompras.Enabled := False;

      rdb_topmoneda.Enabled  := False;

      rdb_topcompras.Checked := False;

      rdb_topmoneda.Checked  := False;

   end;

end;

procedure TFrmFiltroRankingCompras.FormCreate(Sender: TObject);
var

   NumAnio : integer;

begin

   fechadesde.date := date - 30;
   fechahasta.date := date;

   for NumAnio := YearOf(Now) downto 2010 do

      cxb_anios.Properties.Items.Add(IntToStr(NumAnio));

end;

end.
