unit UFrmFiltroUltimosConsumos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, Shared;

type
  TFrmFiltroUltimosConsumos = class(TForm)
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
    Button1: TButton;
    Button2: TButton;
    Panel2: TPanel;
    Label6: TLabel;
    chk_todos: TCheckBox;
    DataSource1: TDataSource;
    Query1: TQuery;
    Query2: TQuery;
    Query3: TQuery;
    DataSource2: TDataSource;
    cbx_nombre: TDBLookupComboBox;
    Query4: TQuery;
    Query5: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_nombreClick(Sender: TObject);
    procedure chk_comunaClick(Sender: TObject);
    procedure chk_todosClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroUltimosConsumos: TFrmFiltroUltimosConsumos;

implementation

uses UFrmRptUltimosConsumos;

{$R *.dfm}

procedure TFrmFiltroUltimosConsumos.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroUltimosConsumos.FormCreate(Sender: TObject);
begin
  desde.DateTime:=Date;
  hasta.DateTime:=Date;
end;

procedure TFrmFiltroUltimosConsumos.chk_nombreClick(Sender: TObject);
begin
  if chk_nombre.Checked then begin
      cbx_nombre.Enabled:=True;
      chk_todos.Checked:=False;
  end
  else
      cbx_nombre.Enabled:=False;
end;

procedure TFrmFiltroUltimosConsumos.chk_comunaClick(Sender: TObject);
begin
  if chk_comuna.Checked then begin
      cbx_comuna.Enabled:=True;
      chk_todos.Checked:=False;
  end
  else
      cbx_comuna.Enabled:=False;
end;

procedure TFrmFiltroUltimosConsumos.chk_todosClick(Sender: TObject);
begin
  if chk_todos.Checked then begin
      chk_fecha.Checked:=False;
      chk_nombre.Checked:=False;
      chk_comuna.Checked:=False;
  end;

end;

procedure TFrmFiltroUltimosConsumos.chk_fechaClick(Sender: TObject);
begin
  if chk_fecha.Checked then
      chk_todos.Checked:=False;
end;

procedure TFrmFiltroUltimosConsumos.Button1Click(Sender: TObject);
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

    {Limpiando la tabla del reporte}
    s:='delete from rptultimosconsumos';
    PQuery(Query2,s,'e','');

    Application.CreateForm(TFrmRptUltimosConsumos, FrmRptUltimosConsumos);

    if chk_fecha.Checked then begin
        FiltroFecha:=' and o.fecha>="'+DateToStr(desde.DateTime)+'" and o.fecha<="'+DateToStr(hasta.DateTime)+'" ';

        FormatSettings.ShortDateFormat:='yyyy-mm-dd';
        FrmRptUltimosConsumos.fecha.Caption:='DESDE: '+DateToStr(desde.DateTime)+' HASTA: '+DateToStr(hasta.DateTime);
    end;

    if chk_nombre.Checked then
        FiltroNombre:=' and o.id_cliente='+IntToStr(cbx_nombre.KeyValue);

    if chk_comuna.Checked then
        FiltroComuna:=' and d.ciu_sec_codigo="'+cbx_comuna.KeyValue+'"';

  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    s:='SELECT o.id_mesa, o.fecha, o.hora, o.reparto, o.finalizada, o.id_destino, o.id_cliente, '
          +'d.calle, d.numero, d.depto, d.ciu_sec_codigo, c.ciu_sec_nombre, s.nombre, s.rut, s.dv, '
          +'s.email, o.repartidor '
          +'FROM deli_orden o, deli_destino d, ciudad c, clientes s '
          +'WHERE o.id_mesa<>"" and o.id_destino=d.id_destino '
          +'and d.ciu_sec_codigo=c.ciu_sec_codigo '
          +'and s.id_cliente=o.id_cliente '
          +FiltroFecha
          +FiltroNombre
          +FiltroComuna;
    PQuery(Query2,s,'o','');
    while NOT(Query2.Eof) do begin
        if Query2.FieldByName('repartidor').AsString = '' then
            NombreRepartidor:=''
        else begin
              s:='select nombre from operador where id_operador='+Query2.FieldByName('repartidor').AsString;
              PQuery(Query3,s,'o','');
              NombreRepartidor:=Query3.FieldByName('nombre').AsString;
        end;



        IdMesa:=Query2.FieldByName('id_mesa').AsString;
        Direccion:=Query2.FieldByName('calle').AsString
                    +' Num.'+Query2.FieldByName('numero').AsString
                    +' DEPTO:'+Query2.FieldByName('depto').AsString;
        RutCliente:=Query2.FieldByName('rut').AsString+'-'
                    +Query2.FieldByName('dv').AsString;

        s:='select ciu_prin_nombre from ciudad where ciu_sec_codigo="'+Query2.FieldByName('ciu_sec_codigo').AsString+'"';
        PQuery(Query3,s,'o','');
        Ciudad:=Query3.FieldByName('ciu_prin_nombre').AsString;

        s:='SELECT producto.id_producto as codigo, producto.DESCRIPCION, pedido.cantidad, pedido.preciounit '
              +'FROM deli_orden '
              +'INNER JOIN pedido ON (deli_orden.ID_MESA=pedido.ID_MESA) '
              +'INNER JOIN producto ON (pedido.ID_PRODUCTO=producto.ID_PRODUCTO) '
              +'WHERE deli_orden.id_mesa='+IdMesa
              +' and pedido.id_menuespecial=0 '
              +'UNION '
              +'select p.id_menuespecial as codigo, m.descripcion, p.cantidad, p.preciounit '
              +'from deli_orden d, menu_especial m, pedido_menu_especial p '
              +'where d.id_mesa='+IdMesa
              +' and d.id_mesa=p.id_mesa and m.id_menuespecial=p.id_menuespecial '
              +'UNION '
              +'SELECT ventahist.id_producto as codigo, producto.DESCRIPCION, ventahist.cantidad, ventahist.preciounit '
              +'FROM deli_orden '
              +'INNER JOIN ventahist ON (deli_orden.ID_MESA=ventahist.ID_MESA) '
              +'INNER JOIN producto ON (ventahist.ID_PRODUCTO=producto.ID_PRODUCTO) '
              +'WHERE deli_orden.id_mesa='+IdMesa
              +' and ventahist.id_menuespecial=0 '
              +'UNION '
              +'select v.id_menuespecial as codigo, m.descripcion, v.cantidad, v.preciounit '
              +'from deli_orden d, menu_especial m, venta_menuespecial_hist v '
              +'where d.id_mesa='+IdMesa
              +' and d.id_mesa=v.id_mesa and m.id_menuespecial=v.id_menuespecial';
        PQuery(Query3,s,'o','');

        while NOT(Query3.Eof) do begin
            FormatSettings.ShortDateFormat:='yyyy-mm-dd';
            s:='INSERT INTO rptultimosconsumos (id_mesa,nombre_cliente,rut,fecha,hora,reparto,'
                  +'finalizada,direccion,comuna,ciudad,id_producto,descripcion,cantidad,'
                  +'preciounit,nombre_repartidor,email) '
                  +' VALUES ('
                  +IdMesa+','
                  +'"'+Query2.FieldByName('nombre').AsString+'",'
                  +'"'+RutCliente+'",'
                  +'"'+Query2.FieldByName('fecha').AsString+'",'
                  +'"'+Query2.FieldByName('hora').AsString+'",'
                  +'"'+Query2.FieldByName('reparto').AsString+'",'
                  +'"'+Query2.FieldByName('finalizada').AsString+'",'
                  //+'"'+AnsiToUtf8(Direccion)+'",'
                  +'"'+Direccion+'",'
                  +'"'+Query2.FieldByName('ciu_sec_nombre').AsString+'",'
                  +'"'+Ciudad+'",'
                  +Query3.FieldByName('codigo').AsString+','
                  +'"'+Query3.FieldByName('descripcion').AsString+'",'
                  +Query3.FieldByName('cantidad').AsString+','
                  +Query3.FieldByName('preciounit').AsString+','
                  +'"'+NombreRepartidor+'",'
                  +'"'+Query2.FieldByName('email').AsString+'")';
            PQuery(Query5,s,'e','');

            Query3.Next;
        end;

        Query2.Next;
    end;


    s:='select * from rptultimosconsumos';

    FrmRptUltimosConsumos.Query1.Close;
    FrmRptUltimosConsumos.Query1.SQL.Clear;
    FrmRptUltimosConsumos.Query1.SQL.Add(s);
    FrmRptUltimosConsumos.Query1.Open;

    if FrmRptUltimosConsumos.Query1.Eof then
        ShowMessage('No existen datos a mostrar')
    else
        FrmRptUltimosConsumos.QuickRep1.Preview;

end;



end.
