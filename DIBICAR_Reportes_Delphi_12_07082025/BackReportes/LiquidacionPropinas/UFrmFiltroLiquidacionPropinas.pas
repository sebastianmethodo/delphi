unit UFrmFiltroLiquidacionPropinas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Data.DB,
  Bde.DBTables, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TFrmFiltroLiquidacionPropinas = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fechas: TCheckBox;
    Panel5: TPanel;
    chk_tipoventa: TCheckBox;
    Hola: TButton;
    Button2: TButton;
    Panel2: TPanel;
    Label4: TLabel;
    cbx_tipopago: TDBLookupComboBox;
    chk_tipopago: TCheckBox;
    Panel1: TPanel;
    Label3: TLabel;
    cbx_operador: TDBLookupComboBox;
    chk_operador: TCheckBox;
    Button1: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Query1: TQuery;
    Query2: TQuery;
    cbx_tipoventa: TComboBox;
    Label6: TLabel;
    qPropina1: TQuery;
    qPropina2: TQuery;
    StatusBar1: TStatusBar;
    Panel4: TPanel;
    Label7: TLabel;
    chk_turno: TCheckBox;
    cbx_turno: TComboBox;
    Panel6: TPanel;
    Label8: TLabel;
    rdb_hist: TRadioButton;
    rdb_linea: TRadioButton;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure chk_tipopagoClick(Sender: TObject);
    procedure chk_tipoventaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure chk_turnoClick(Sender: TObject);
    procedure rdb_lineaClick(Sender: TObject);
    procedure chk_fechasClick(Sender: TObject);
    procedure rdb_histClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroLiquidacionPropinas: TFrmFiltroLiquidacionPropinas;

implementation

uses Shared, UFrmRptLiquidacionPropinas, UFrmAyuda;

{$R *.dfm}

procedure TFrmFiltroLiquidacionPropinas.Button1Click(Sender: TObject);
var
  s,s2:string;
  FiltroFecha,FiltroOperador,FiltroTipoPago:string;
  FiltroTipoVenta,FiltroFechaVenta:string;
  TipoVenta,FiltroTurno,IdTurno:string;
  SumaTotal:real;
  FiltroFechaVentaCP:string;
begin

    FormatSettings.ShortTimeFormat:='hh:mm:ss';
    FormatSettings.TimeSeparator:=':';

    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFecha:='';
    FiltroOperador:='';
    FiltroTipoPago:='';
    FiltroTipoVenta:='';
    FiltroFechaVenta:='';

    Application.CreateForm(TFrmRptLiquidacionPropinas,FrmRptLiquidacionPropinas);
    s:='delete from rptliquidacionpropina';
    PQuery(qPropina1,s,'e','');

    if chk_fechas.Checked then begin
        FiltroFecha:=' and f.fecha>="'+DateToStr(Desde.DateTime)+'" and f.fecha<="'+DateToStr(Hasta.DateTime)+'" ';
        FiltroFechaVenta:=' and fecha>="'+DateToStr(Desde.DateTime)+'" and fecha<="'+DateToStr(Hasta.DateTime)+'" ';
        FiltroFechaVentaCP:=' where fecha>="'+DateToStr(Desde.DateTime)+'" and fecha<="'+DateToStr(Hasta.DateTime)+'" ';
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptLiquidacionPropinas.fecha.Caption:='Desde: '+DateToStr(Desde.DateTime)+' Hasta: '+DateToStr(Hasta.DateTime);
    end;

    if chk_operador.Checked then
        FiltroOperador:=' and m.creador='+IntToStr(cbx_operador.KeyValue);

    if chk_tipopago.Checked then
        FiltroTipoPago:=' and f.id_tipopago='+IntToStr(cbx_tipopago.KeyValue)
    else
        FiltroTipoPago:=' and f.id_tipopago>=7000 and f.id_tipopago<=7999 ';

    if chk_tipoventa.Checked then
        case cbx_tipoventa.ItemIndex of
            0: FiltroTipoVenta:=' and m.numero = 999 ';
            1: FiltroTipoVenta:=' and m.numero = 99999 ';
            2: FiltroTipoVenta:=' and m.numero <> 999 and m.numero <> 9999 and m.numero <> 99999 ';
            3: FiltroTipoVenta:=' and m.numero = 9999 ';
        end;


    if rdb_hist.Checked then begin
        FiltroTurno:='';
        if chk_turno.Checked then
          if cbx_turno.Text<>'TODOS' then begin
            FiltroTurno:=' and m.id_turno='+cbx_turno.Text;
            FrmRptLiquidacionPropinas.Qrl_Turno.Caption:='Filtro Turno: '+cbx_turno.Text;
          end
          else begin
                FrmRptLiquidacionPropinas.Qrl_Turno.Caption:='Filtro Turno: TODOS';
          end;

        s:='select f.id_mesa, f.tipo_pago, f.monto, f.id_tipopago, m.creador, o.nombre, m.numero, m.id_turno '
          +'from fpago_mesahist f, mesahist m, operador o '
          +'where  f.id_mesa=m.id_mesa and m.creador=o.id_operador '
          +FiltroFecha
          +FiltroTipoPago
          +FiltroOperador
          +FiltroTipoVenta
          +FiltroTurno
          +' order by m.creador, m.id_mesa';
    end
    else begin
            FrmRptLiquidacionPropinas.Qrl_Turno.Caption:='Filtro Turno: EN LINEA';
            FormatSettings.ShortDateFormat:='dd-mm-yyyy';
            FrmRptLiquidacionPropinas.fecha.Caption:='Desde: '+DateToStr(Date)+' Hasta: '+DateToStr(Date);

            s:='select f.id_mesa, f.tipo_pago, f.monto, f.id_tipopago, m.creador, o.nombre, m.numero, "" as id_turno '
                  +'from fpago_mesa f, mesa m, operador o '
                  +'where f.id_mesa=m.id_mesa and m.creador=o.id_operador '
                  +FiltroTipoPago
                  +FiltroOperador
                  +FiltroTipoVenta
                  +' order by m.creador, m.id_mesa';
    end;
    PQuery(qPropina1,s,'o','');
    StatusBar1.SimpleText:='Generando la tabla del reporte, por favor espere...';
    while Not(qPropina1.Eof) do begin
        if qPropina1.FieldByName('numero').AsInteger = 999 then
            TipoVenta:='AUTOSERVICIO'
        else
            if qPropina1.FieldByName('numero').AsInteger = 99999 then
                TipoVenta:='DELIVERY'
            else
                if qPropina1.FieldByName('numero').AsInteger = 9999 then
                    TipoVenta:='VENTADIRECTA'
                else
                    TipoVenta:='SALON';

        if qPropina1.FieldByName('id_turno').AsString = '' then
            IdTurno:='0'
        else
            IdTurno:=qPropina1.FieldByName('id_turno').AsString;


        s:='insert into rptliquidacionpropina (id_mesa,tipo_pago,monto_propina,id_tipopago,'
              +'id_operador,nombre_operador,numero_mesa,tipo_venta,id_turno) VALUES ('
              +qPropina1.FieldByName('id_mesa').AsString+','
              +'"'+qPropina1.FieldByName('tipo_pago').AsString+'",'
              +qPropina1.FieldByName('monto').AsString+','
              +qPropina1.FieldByName('id_tipopago').AsString+','
              +qPropina1.FieldByName('creador').AsString+','
              +'"'+qPropina1.FieldByName('nombre').AsString+'",'
              +qPropina1.FieldByName('numero').AsString+','
              +'"'+TipoVenta+'",'
              +IdTurno+')';
        PQuery(qPropina2,s,'e','');

        qPropina1.Next;
    end;


    if rdb_hist.Checked then begin
        s:='select f.id_mesa, f.monto_propina, m.creador, o.nombre, m.numero, m.id_turno '
            +'from control_propinas_hist f, mesahist m, operador o '
            +'where f.id_mesa=m.id_mesa and m.creador=o.id_operador '
            +FiltroFecha
            +FiltroTurno
            +FiltroOperador
            +FiltroTipoVenta
            +FiltroTurno
            +' order by m.creador, m.id_mesa';
    end
    ELSE begin
            s:='select f.id_mesa, f.monto_propina, m.creador, o.nombre, m.numero, "" as id_turno '
                +'from control_propinas f, mesa m, operador o '
                +'where f.id_mesa=m.id_mesa and m.creador=o.id_operador '
                +FiltroOperador
                +FiltroTipoVenta
                +' order by m.creador, m.id_mesa';
    end;
    PQuery(qPropina1,s,'o','');
    while Not(qPropina1.Eof) do begin
        if qPropina1.FieldByName('numero').AsInteger = 999 then
            TipoVenta:='AUTOSERVICIO'
        else
            if qPropina1.FieldByName('numero').AsInteger = 99999 then
                TipoVenta:='DELIVERY'
            else
                if qPropina1.FieldByName('numero').AsInteger = 9999 then
                    TipoVenta:='VENTADIRECTA'
                else
                    TipoVenta:='SALON';

        if qPropina1.FieldByName('id_turno').AsString = '' then
            IdTurno:='0'
        else
            IdTurno:=qPropina1.FieldByName('id_turno').AsString;

        s:='insert into rptliquidacionpropina (id_mesa,tipo_pago,monto_propina,id_tipopago,'
              +'id_operador,nombre_operador,numero_mesa,tipo_venta,id_turno) VALUES ('
              +qPropina1.FieldByName('id_mesa').AsString+','
              +'"PROPINA EFECTIVO",'
              +qPropina1.FieldByName('monto_propina').AsString+','
              +'1000,'
              +qPropina1.FieldByName('creador').AsString+','
              +'"'+qPropina1.FieldByName('nombre').AsString+'",'
              +qPropina1.FieldByName('numero').AsString+','
              +'"'+TipoVenta+'",'
              +IdTurno+')';
        PQuery(qPropina2,s,'e','');

        qPropina1.Next;
    end;


    s:='select tipo_pago,SUM(monto_propina) as TotalPropina, id_tipopago,id_operador, nombre_operador, tipo_venta '
        +'from rptliquidacionpropina '
        +'group by tipo_pago, id_operador, tipo_venta '
        +'order by id_operador,id_tipopago';

    SumaTotal:=0;
    if rdb_hist.Checked then begin
        s2:='select SUM(monto) as Total from fpago_mesahist where id_tipopago>=7000 and id_tipopago<=7999 '+FiltroFechaVenta
            +' UNION '
            +'SELECT sum(monto_propina) as total from control_propinas_hist '+FiltroFechaVentaCP;
    end
    else begin
       s2:='select SUM(monto) as Total from fpago_mesa where id_tipopago>=7000 and id_tipopago<=7999 '
            +' UNION '
            +'SELECT sum(monto_propina) as total from control_propinas';
    end;
    PQuery(qPropina1,s2,'o','');
    while Not(qPropina1.Eof) do begin
         SumaTotal:=SumaTotal+qPropina1.FieldByName('total').AsFloat;

         qPropina1.Next;
    end;
    s2:='update rptliquidacionpropina set total_final='+FloatToStr(SumaTotal);
    PQuery(qPropina1,s2,'e','');

    s2:='select total_final as total from rptliquidacionpropina limit 1';

    StatusBar1.SimpleText:='Reporte generado.';
    FrmRptLiquidacionPropinas.Query1.SQL.Clear;
    FrmRptLiquidacionPropinas.Query1.SQL.Add(s);
    FrmRptLiquidacionPropinas.Query2.SQL.Clear;
    FrmRptLiquidacionPropinas.Query2.SQL.Add(s2);

    FrmRptLiquidacionPropinas.Query1.Open;
    FrmRptLiquidacionPropinas.Query2.Open;
    if FrmRptLiquidacionPropinas.Query1.Eof then
        ShowMessage('No hay datos que mostrar')
    else
        FrmRptLiquidacionPropinas.QuickRep1.Preview;





end;

procedure TFrmFiltroLiquidacionPropinas.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroLiquidacionPropinas.chk_fechasClick(Sender: TObject);
begin
    if chk_fechas.Checked then begin
        desde.Enabled:=True;
        hasta.Enabled:=True;
    end
    else begin
          desde.Enabled:=False;
          hasta.Enabled:=False;
    end;
end;

procedure TFrmFiltroLiquidacionPropinas.chk_operadorClick(Sender: TObject);
begin
  if chk_operador.Checked then
      cbx_operador.Enabled:=True
  else
      cbx_operador.Enabled:=False;

end;

procedure TFrmFiltroLiquidacionPropinas.chk_tipopagoClick(Sender: TObject);
begin
    if chk_tipopago.Checked then
        cbx_tipopago.Enabled:=True
    else
        cbx_tipopago.Enabled:=False;
end;

procedure TFrmFiltroLiquidacionPropinas.chk_tipoventaClick(Sender: TObject);
begin
    if chk_tipoventa.Checked then
        cbx_tipoventa.Enabled:=True
    else
        cbx_tipoventa.Enabled:=False;
end;

procedure TFrmFiltroLiquidacionPropinas.chk_turnoClick(Sender: TObject);
begin
  if chk_turno.Checked then
    cbx_turno.Enabled:=True
  else
    cbx_turno.Enabled:=False;
end;

procedure TFrmFiltroLiquidacionPropinas.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
  cbx_turno.ItemIndex:=-1;
end;

procedure TFrmFiltroLiquidacionPropinas.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;
end;

procedure TFrmFiltroLiquidacionPropinas.HolaClick(Sender: TObject);
begin
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFiltroLiquidacionPropinas.rdb_histClick(Sender: TObject);
begin
  if rdb_hist.Checked then begin
    chk_fechas.Enabled:=True;
    chk_fechas.Checked:=True;
  end;
end;

procedure TFrmFiltroLiquidacionPropinas.rdb_lineaClick(Sender: TObject);
begin
  if rdb_linea.Checked then begin
     chk_fechas.Enabled:=False;
     chk_fechas.Checked:=False;
  end;
end;

end.
