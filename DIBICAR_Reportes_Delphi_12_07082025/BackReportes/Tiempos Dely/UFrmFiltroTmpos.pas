unit UFrmFiltroTmpos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, DB, DBTables;

type
  TFrmFiltroTmpos = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    cbx_repartidor: TDBLookupComboBox;
    chk_repartidor: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    Query1: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure chk_repartidorClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTmpos: TFrmFiltroTmpos;

implementation

uses UFrmRptTmpos;

{$R *.dfm}

procedure TFrmFiltroTmpos.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroTmpos.chk_repartidorClick(Sender: TObject);
begin
    if chk_repartidor.Checked then
        cbx_repartidor.Enabled:=True
    else
        cbx_repartidor.Enabled:=False;
end;

procedure TFrmFiltroTmpos.FormCreate(Sender: TObject);
begin
    desde.DateTime:=Date;
    hasta.DateTime:=Date;
end;

procedure TFrmFiltroTmpos.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFecha,FiltroRepartidor:string;
begin
    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFecha:='';
    FiltroRepartidor:='';

    Application.CreateForm(TFrmRptTmpos, FrmRptTmpos);

    if chk_fecha.Checked then begin
        FiltroFecha:=' and o.fecha >= "'+DateToStr(desde.DateTime)+'" and o.fecha <= "'+DateToStr(hasta.DateTime)+'" ';

        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptTmpos.Qrl_Fecha.Caption:='Desde: '+DateToStr(desde.DateTime)+' - Hasta: '+DateToStr(hasta.DateTime);
    end;

    if chk_repartidor.Checked then
        FiltroRepartidor:=' and o.repartidor='+IntToStr(cbx_repartidor.KeyValue);

    s:='select o.id_cliente, o.id_destino, o.id_mesa, o.fecha, o.hora, o.reparto, o.finalizada, c.nombre, '
       +'d.calle, d.numero, d.depto, d.ciu_sec_codigo, u.ciu_sec_nombre, r.nombre as "nom_repartidor", o.repartidor '
       +'from deli_orden o, clientes c, deli_destino d, ciudad u, operador r '
       +'where o.id_cliente=c.id_cliente '
       +FiltroFecha
       +FiltroRepartidor
       +' and o.id_destino=d.id_destino '
       +'and d.ciu_sec_codigo=u.ciu_sec_codigo '
       +'and o.repartidor=r.id_operador';

    FrmRptTmpos.Query1.Close;
    FrmRptTmpos.Query1.SQL.Clear;
    FrmRptTmpos.Query1.SQL.Add(s);
    FrmRptTmpos.Query1.Open;

    if FrmRptTmpos.Query1.Eof then
        ShowMessage('No existen datos para mostrar')
    else
        FrmRptTmpos.Rpt.Preview;       
end;

end.
