unit UFrmFiltroVtaHorario;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Db, DBTables;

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
    Query1: TQuery;
    Query2: TQuery;
    PB: TProgressBar;
    cbFamilia: TDBLookupComboBox;
    cbProducto: TDBLookupComboBox;
    Query1id_familia: TIntegerField;
    Query1descripcion: TStringField;
    Query2id_producto: TIntegerField;
    Query2id_familia: TIntegerField;
    Query2descripcion: TStringField;
    Button2: TButton;
    cbHoraDesde: TComboBox;
    cbHoraHasta: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    chkColor: TRadioButton;
    chkByN: TRadioButton;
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

uses Shared, DmBD, UFrmRptVtaHorario;

{$R *.DFM}

Function Periodo(CB:TComboBox):String;
Var s:String;
Begin
  If trim(CB.Text)='' then Begin
    Showmessage('Período no válido');
    Result:='00';
    Exit;
  end;

  s:=trim(copy(CB.text,1,2));

  If s = '06' then Result:='6';
  If s = '07' then Result:='7';
  If s = '08' then Result:='8';
  If s = '09' then Result:='9';
  If s = '10' then Result:='10';
  If s = '11' then Result:='11';
  If s = '12' then Result:='12';
  If s = '13' then Result:='13';
  If s = '14' then Result:='14';
  If s = '15' then Result:='15';
  If s = '16' then Result:='16';
  If s = '17' then Result:='17';
  If s = '18' then Result:='18';
  If s = '19' then Result:='19';
  If s = '20' then Result:='20';
  If s = '21' then Result:='21';
  If s = '22' then Result:='22';
  If s = '23' then Result:='23';
  If s = '00' then Result:='24';
  If s = '01' then Result:='25';
  If s = '02' then Result:='26';
  If s = '03' then Result:='27';
  If s = '04' then Result:='28';
  If s = '05' then Result:='29';

end;

procedure TFrmFiltroVtaHorario.Button1Click(Sender: TObject);
var s: string;
    Total1: Real;

begin

  If not chkFecha.Checked then
    If Application.messagebox('No especificar un rango de fecha puede '+chr(13)+'hacer que el informe tarde varios minutos aparecer.'+chr(13)+chr(13)+'¿ Desea ejecutar el informe de todas maneras?','Advertencia',MB_YESNO)=IDNO then Exit;
  
  SetFormats;
  ShortDateFormat:='DD/MM/YYYY';

  application.createform(tFrmRptVtaHorario,FrmRptVtaHorario);
  FrmRptVtaHorario.fecha.caption:='Dia Reporte:'+FormatDateTime('dd/mm/yyyy',date);
  ShortDateFormat:=VSDFBD;

  s:='select sum(preciounit*cantidad) as total from ventahist WHERE cantidad IS NOT NULL';

  If chkFecha.Checked then
    s := s + ' AND fecha between '''+fechaBD(FechaDesde.date)+''' AND '''+fechaBD(FechaHasta.date)+'''';

  PQuery(ModuloBd.QVacia,s,'o','Reporte Venta Horaria');

  FrmRptVtaHorario.LTotal.Caption:=Format('%0.0n',[ModuloBd.QVacia.fieldbyname('total').asFloat]);

  Total1:=ModuloBd.QVacia.fieldbyname('total').asFloat;
  //FrmRptVtaHorario.TOTAL_PERIODO:=;
 // FrmRptVtaHorario.Rep.Functions.SetFloatConstant('TOTAL_PERIODO',);
  FrmRptVtaHorario.Rep.functions.AddFunction('TOTAL_PERIODO',ModuloBd.QVacia.fieldbyname('total').asString);


  s := 'SELECT sum(v.preciounit*v.cantidad) AS total, v.fecha, v.id_producto, v.id_familia,'
      +' p.descripcion producto, f.descripcion familia,'
      +' CASE left(hora,2)'
      +'  WHEN  "06" THEN "6"'
      +'  WHEN  "07" THEN "7"'
      +'  WHEN  "08" THEN "8"'
      +'  WHEN  "09" THEN "9"'
      +'  WHEN  "10" THEN "10"'
      +'  WHEN  "11" THEN "11"'
      +'  WHEN  "12" THEN "12"'
      +'  WHEN  "13" THEN "13"'
      +'  WHEN  "14" THEN "14"'
      +'  WHEN  "15" THEN "15"'
      +'  WHEN  "16" THEN "16"'
      +'  WHEN  "17" THEN "17"'
      +'  WHEN  "18" THEN "18"'
      +'  WHEN  "19" THEN "19"'
      +'  WHEN  "20" THEN "20"'
      +'  WHEN  "21" THEN "21"'
      +'  WHEN  "22" THEN "22"'
      +'  WHEN  "23" THEN "23"'
      +'  WHEN  "00" THEN "24"'
      +'  WHEN  "01" THEN "25"'
      +'  WHEN  "02" THEN "26"'
      +'  WHEN  "03" THEN "27"'
      +'  WHEN  "04" THEN "28"'
      +'  WHEN  "05" THEN "29"'
      +' END AS periodo'
      +' FROM ventahist v, producto p, familia f'
      +' WHERE'
      +' p.id_familia=f.id_familia'
      +' AND v.id_familia=f.id_familia'
      +' AND v.id_producto=p.id_producto';

    If chkFecha.Checked then begin
       s := s + ' AND v.fecha between '''+fechaBD(FechaDesde.date)+''' AND '''+fechaBD(FechaHasta.date)+'''';
       FrmRptVtaHorario.LFecha.Caption:='Desde el '+trim(FormatDateTime('dd/mm/yyyy',FechaDesde.date))+'  Hasta el '+trim(FormatDateTime('dd/mm/yyyy',FechaHasta.date));
    end else
       FrmRptVtaHorario.LFecha.Caption:='';


  s:=s +' GROUP BY v.fecha, v.id_producto, v.id_familia,'
       +' p.descripcion, producto, f.descripcion, familia, periodo';
       // +' order by fecha,periodo';


  PQuery(ModuloBd.qvacia,s,'o','Reporte venta horaria');

  s:='Delete from rptVentaHorario';
  PQuery(ModuloBd.qvacia2,s,'e','Reporte venta horaria');

  PB.Position:=0;
  PB.Max:=ModuloBd.qvacia.RecordCount;
  ModuloBd.qvacia.First;
  While not ModuloBd.qvacia.eof do begin
    s:=' INSERT INTO rptVentaHorario (Total,Fecha,id_producto,id_familia,producto,familia,periodo) VALUES ( '
      + ModuloBd.qvacia.fieldbyname('Total').asstring + ','
      + '"'+ fechaBD(ModuloBd.qvacia.fieldbyname('Fecha').asdatetime) + '",'
      + ModuloBd.qvacia.fieldbyname('id_producto').asstring + ','
      + ModuloBd.qvacia.fieldbyname('id_familia').asstring + ','
      + '"'+ ModuloBd.qvacia.fieldbyname('producto').asstring + '",'
      + '"'+ ModuloBd.qvacia.fieldbyname('familia').asstring + '",'
      + ModuloBd.qvacia.fieldbyname('periodo').asstring + ')';

    PQuery(ModuloBd.qvacia2,s,'e','Reporte venta horaria');

    ModuloBd.qvacia.Next;
    PB.StepIt;
  end;

  ModuloBd.qvacia.close;  

  s:='SELECT distinct(periodo) FROM rptVentaHorario';
  PQuery(ModuloBd.qvacia,s,'o','Reporte venta horaria');
  PB.Position:=0;
  PB.Max:=ModuloBd.qvacia.RecordCount;
  ModuloBd.qvacia.First;
  while not ModuloBd.qvacia.eof do begin
    s:='SELECT sum(total) as SumaPeriodo,periodo FROM rptventahorario WHERE periodo='+ModuloBd.qvacia.FieldByName('periodo').AsString+' GROUP BY periodo';
    PQuery(ModuloBd.qvacia2,s,'o','Reporte venta horaria');

    s:='UPDATE rptVentaHorario SET TotalPeriodo='+ModuloBd.qvacia2.FieldByName('SumaPeriodo').AsString+' WHERE periodo='+ModuloBd.qvacia.FieldByName('periodo').AsString;
    PQuery(ModuloBd.qvacia2,s,'e','Reporte venta horaria');

    ModuloBd.qvacia.Next;
    PB.StepIt;
  end;

  s:=' SELECT periodo, CASE periodo '
    + ' WHEN "6" THEN "De 06:00 a 07:00" '
    + ' WHEN "7" THEN "De 07:00 a 08:00" '
    + ' WHEN "8" THEN "De 08:00 a 09:00" '
    + ' WHEN "9" THEN "De 09:00 a 10:00" '
    + ' WHEN "10" THEN "De 10:00 a 11:00" '
    + ' WHEN "11" THEN "De 11:00 a 12:00" '
    + ' WHEN "12" THEN "De 12:00 a 13:00" '
    + ' WHEN "13" THEN "De 13:00 a 14:00" '
    + ' WHEN "14" THEN "De 14:00 a 15:00" '
    + ' WHEN "15" THEN "De 15:00 a 16:00" '
    + ' WHEN "16" THEN "De 16:00 a 17:00" '
    + ' WHEN "17" THEN "De 17:00 a 18:00" '
    + ' WHEN "18" THEN "De 18:00 a 19:00" '
    + ' WHEN "19" THEN "De 19:00 a 20:00" '
    + ' WHEN "20" THEN "De 20:00 a 21:00" '
    + ' WHEN "21" THEN "De 21:00 a 22:00" '
    + ' WHEN "22" THEN "De 22:00 a 23:00" '
    + ' WHEN "23" THEN "De 23:00 a 00:00" '
    + ' WHEN "24" THEN "De 00:00 a 01:00" '
    + ' WHEN "25" THEN "De 01:00 a 02:00" '
    + ' WHEN "26" THEN "De 02:00 a 03:00" '
    + ' WHEN "27" THEN "De 03:00 a 04:00" '
    + ' WHEN "28" THEN "De 04:00 a 05:00" '
    + ' WHEN "29" THEN "De 05:00 a 06:00" END AS PeriodoGlosa,'
    + ' SUM(total) as Totalito,TotalPeriodo'
    + ' FROM rptventahorario WHERE periodo IS NOT NULL ';

    If chkHora.Checked then begin
      FrmRptVtaHorario.LHora.Caption:='Desde las '+cbHoraDesde.text+' hrs. Hasta las '+cbHoraHasta.text+' hrs.';
      s := s + ' AND periodo BETWEEN '+Periodo(cbHoraDesde)+' AND '+IntToStr(StrToInt(Periodo(cbHoraHasta))-1);
    end else begin
      FrmRptVtaHorario.LHora.Caption:='';
    end;

    If (chkFamilia.Checked=true) and (trim(Query1id_familia.AsString)<>'') then begin
       s := s + ' AND id_familia='+Query1id_familia.AsString;
       FrmRptVtaHorario.LFam.Caption:='Familia: '+trim(Query1descripcion.AsString);
    end else
       FrmRptVtaHorario.LFam.Caption:='';


    If (chkProducto.Checked=true) and (trim(Query2id_producto.AsString)<>'') then begin
       s := s + ' AND id_producto='+Query2id_producto.AsString;
       FrmRptVtaHorario.LProd.Caption:='Producto: '+trim(Query2descripcion.AsString);
    end else
       FrmRptVtaHorario.LProd.Caption:='';

    s := s + ' GROUP BY periodo';

  FrmRptVtaHorario.Q1.close;
  FrmRptVtaHorario.Q1.SQL.clear;
  FrmRptVtaHorario.Q1.SQL.Add(s);
  FrmRptVtaHorario.Q1.Open;

  If chkColor.checked then
    FrmRptVtaHorario.Grafico.Chart.SeriesList[0].ColorEachPoint:=true
  else
    FrmRptVtaHorario.Grafico.Chart.SeriesList[0].ColorEachPoint:=false;


  LiberarMemoria;

  FrmRptVtaHorario.Rep.Preview;

  FrmRptVtaHorario.Destroy;
end;

procedure TFrmFiltroVtaHorario.cbFamiliaExit(Sender: TObject);
begin

  If Query1id_familia.AsString <> '' then begin
    query2.close;
    query2.SQL.clear;
    query2.SQL.Add('select id_producto,id_familia,descripcion from producto WHERE id_familia = '+Query1id_familia.AsString);
    query2.open;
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
