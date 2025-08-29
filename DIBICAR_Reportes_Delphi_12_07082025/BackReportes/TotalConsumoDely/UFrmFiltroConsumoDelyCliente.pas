unit UFrmFiltroConsumoDelyCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Bde.DBTables, Vcl.StdCtrls,
  Vcl.DBCtrls, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TFrmFiltroConsumoDelyCliente = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel8: TPanel;
    Label3: TLabel;
    chk_comuna: TCheckBox;
    cbx_comuna: TDBLookupComboBox;
    Panel1: TPanel;
    Label4: TLabel;
    chk_nombre: TCheckBox;
    cbx_nombre: TDBLookupComboBox;
    Button1: TButton;
    Panel2: TPanel;
    Label6: TLabel;
    chk_todos: TCheckBox;
    DataSource1: TDataSource;
    Query1: TQuery;
    Query2: TQuery;
    DataSource2: TDataSource;
    Query4: TQuery;
    Button2: TButton;
    procedure chk_nombreClick(Sender: TObject);
    procedure chk_comunaClick(Sender: TObject);
    procedure chk_todosClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroConsumoDelyCliente: TFrmFiltroConsumoDelyCliente;

implementation

uses UFrmRptConsumoDelyCliente;

{$R *.dfm}



procedure TFrmFiltroConsumoDelyCliente.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFecha,FiltroNombre,FiltroComuna:string;
  IdMesa,Direccion,RutCliente:string;
  Ciudad,NombreRepartidor:string;
begin
    FormatSettings.DateSeparator:= '-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFecha:='';
    FiltroNombre:='';
    FiltroComuna:='';

    Application.CreateForm(TFrmRptConsumoDelyCliente, FrmRptConsumoDelyCliente);

    if chk_fecha.Checked then begin
        FiltroFecha:=' and d.fecha>="'+DateToStr(desde.DateTime)+'" and d.fecha<="'+DateToStr(hasta.DateTime)+'" ';
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptConsumoDelyCliente.fecha_filtro.Caption:='DESDE: '+DateToStr(desde.DateTime)+' HASTA: '+DateToStr(hasta.DateTime);
        FormatSettings.ShortDateFormat:='yyyy-mm-dd';
    end;

    if chk_nombre.Checked then
        FiltroNombre:=' and d.id_cliente='+IntToStr(cbx_nombre.KeyValue);

    if chk_comuna.Checked then
        FiltroComuna:=' and e.ciu_sec_codigo="'+cbx_comuna.KeyValue+'"';

    s:='select d.id_cliente,d.id_destino,d.id_mesa,d.fecha,d.consumo, c.nombre,'
        +'c.telefono_casa,lower(c.email) as email, e.calle,e.numero,e.depto,e.block,'
        +'e.ciu_sec_codigo, u.ciu_sec_nombre '
        +'from deli_orden d, clientes c, deli_destino e, ciudad u '
        +'where d.id_cliente=c.id_cliente and d.id_destino=e.id_destino '
        +'and d.id_cliente=e.id_cliente and e.ciu_sec_codigo=u.ciu_sec_codigo '
        +FiltroFecha
        +FiltroNombre
        +FiltroComuna
        +' order by d.fecha';

    FrmRptConsumoDelyCliente.Query1.Close;
    FrmRptConsumoDelyCliente.Query1.SQL.Clear;
    FrmRptConsumoDelyCliente.Query1.SQL.Add(s);
    FrmRptConsumoDelyCliente.Query1.Open;

    if FrmRptConsumoDelyCliente.Query1.Eof then
        ShowMessage('No existen datos a mostrar')
    else
        FrmRptConsumoDelyCliente.QuickRep1.Preview;
end;

procedure TFrmFiltroConsumoDelyCliente.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroConsumoDelyCliente.chk_comunaClick(Sender: TObject);
begin
  if chk_comuna.Checked then begin
      cbx_comuna.Enabled:=True;
      chk_todos.Checked:=False;
  end
  else
      cbx_comuna.Enabled:=False;
end;

procedure TFrmFiltroConsumoDelyCliente.chk_nombreClick(Sender: TObject);
begin
  if chk_nombre.Checked then begin
      cbx_nombre.Enabled:=True;
      chk_todos.Checked:=False;
  end
  else
      cbx_nombre.Enabled:=False;
end;

procedure TFrmFiltroConsumoDelyCliente.chk_todosClick(Sender: TObject);
begin
  if chk_todos.Checked then begin
      chk_fecha.Checked:=False;
      chk_nombre.Checked:=False;
      chk_comuna.Checked:=False;
  end;
end;

procedure TFrmFiltroConsumoDelyCliente.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

end.
