unit UFrmFiltroClientesDely;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, ComCtrls, ExtCtrls, DB, DBTables, Shared,
  Menus;

type
  TFrmRptClientesDely = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel8: TPanel;
    chk_comuna: TCheckBox;
    cbx_comuna: TDBLookupComboBox;
    Panel1: TPanel;
    chk_nombre: TCheckBox;
    Label3: TLabel;
    Label4: TLabel;
    Txt_Nombre: TEdit;
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    Query1: TQuery;
    Query2: TQuery;
    Query3: TQuery;
    Panel2: TPanel;
    Label6: TLabel;
    chk_todos: TCheckBox;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_comunaClick(Sender: TObject);
    procedure chk_nombreClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chk_todosClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptClientesDely: TFrmRptClientesDely;

implementation

uses UFrmRptQrpClientesDely;

{$R *.dfm}

procedure TFrmRptClientesDely.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmRptClientesDely.FormCreate(Sender: TObject);
var
  s:string;
  i:integer;
begin
    {Vacio y LLeno la tabla rptcomunas}
    s:='DELETE FROM rptcomunas';
    PQuery(Query3,s,'e','');

    s:='SELECT DISTINCT(upper(comuna)) as comuna FROM clientes order by comuna';
    PQuery(Query2,s,'o','');
    i:=1;
    while NOT(Query2.Eof) do begin
        s:='INSERT INTO rptcomunas(id_comuna,nombre) VALUES ('
            +IntToStr(i)+','
            +'"'+Query2.FieldByName('comuna').AsString+'")';
        PQuery(Query3,s,'e','');

        i:=i+1;
        Query2.Next;
    end;

    {Asigno los combo-box de fechas}
    desde.DateTime:=Date;
    hasta.DateTime:=Date;
end;

procedure TFrmRptClientesDely.chk_comunaClick(Sender: TObject);
begin
  if chk_comuna.Checked then begin
      cbx_comuna.Enabled:=True;
      chk_todos.Checked:=False;
  end
  else
      cbx_comuna.Enabled:=False;
end;

procedure TFrmRptClientesDely.chk_nombreClick(Sender: TObject);
begin
  if chk_nombre.Checked then begin
      chk_todos.Checked:=False;
      Txt_Nombre.Enabled:=True;
      Txt_Nombre.Text:='';
      Txt_Nombre.SetFocus;
  end
  else
      Txt_Nombre.Enabled:=False;
end;

procedure TFrmRptClientesDely.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFecha,FiltroCliente,FiltroComuna:string;
begin
  FiltroFecha:='';
  FiltroCliente:='';
  FiltroComuna:='';

  FormatSettings.DateSeparator:= '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if NOT(chk_fecha.Checked) and NOT(chk_comuna.Checked) and NOT(chk_nombre.Checked) and NOT(chk_todos.Checked) then begin
      ShowMessage('Debe seleccionar un criterio para el filtro');
      Exit;
  end;

  Application.CreateForm(TFrmRptQrpClientesDely, FrmRptQrpClientesDely);

  if chk_fecha.Checked then
      FiltroFecha:=' and c.fecha_ingreso >= "'+DateToStr(desde.DateTime)+'" and c.fecha_ingreso <= "'+DateToStr(hasta.DateTime)+'" ';

  if chk_comuna.Checked then
      FiltroComuna:=' and upper(c.comuna) = "'+cbx_comuna.Text+'" ';

  if chk_nombre.Checked then
      FiltroCliente:=' and upper(c.nombre) like "'+Trim(Txt_Nombre.Text)+'%" ';

  if chk_todos.Checked then begin
      FiltroFecha:='';
      FiltroCliente:='';
      FiltroComuna:='';
  end;

  s:='select c.id_cliente, c.rut, c.dv, c.codigo, c.nombre, c.direccion, c.comuna, c.ciudad, '
       +'c.telefono_casa, c.email, c.fecha_ingreso, '
       +'CONCAT(d.calle, " Nº",d.numero, " DEPTO:", d.depto) as Direccion2, '
       +'d.ciu_sec_codigo, u.ciu_sec_nombre '
       +'from clientes c, deli_destino d, ciudad u '
       +'where c.id_cliente = d.id_cliente '
       +'and d.ciu_sec_codigo = u.ciu_sec_codigo '
       +FiltroFecha
       +FiltroComuna
       +FiltroCliente
       +' order by c.nombre, c.id_cliente, d.id_destino';

  FrmRptQrpClientesDely.qCliente.Close;
  FrmRptQrpClientesDely.qCliente.SQL.Clear;
  FrmRptQrpClientesDely.qCliente.SQL.Add(s);
  FrmRptQrpClientesDely.qCliente.Open;

  If FrmRptQrpClientesDely.qCliente.Eof then
     ShowMessage('No existen datos que mostrar')
  else
     FrmRptQrpClientesDely.ListadoClientes.Preview;       

end;

procedure TFrmRptClientesDely.chk_todosClick(Sender: TObject);
begin
  if chk_todos.Checked then begin
      chk_fecha.Checked:=False;
      chk_comuna.Checked:=False;
      chk_nombre.Checked:=False;
  end;
end;

procedure TFrmRptClientesDely.chk_fechaClick(Sender: TObject);
begin
  if chk_fecha.Checked then
      chk_todos.Checked:=False; 
end;

end.
