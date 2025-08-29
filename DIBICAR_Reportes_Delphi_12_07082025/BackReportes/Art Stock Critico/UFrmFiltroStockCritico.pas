unit UFrmFiltroStockCritico;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, DBCtrls, ExtCtrls, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroStockCritico = class(TForm)
    Panel1: TPanel;
    Label3: TLabel;
    chk_grupo: TCheckBox;
    cbx_grupo: TDBLookupComboBox;
    Panel2: TPanel;
    Label1: TLabel;
    chk_articulo: TCheckBox;
    cbx_articulo: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    Hola: TButton;
    Panel3: TPanel;
    Label2: TLabel;
    chk_bodega: TCheckBox;
    cbx_bodega: TDBLookupComboBox;
    Darticulo: TDataSource;
    DGrupo: TDataSource;
    DBodega: TDataSource;
    Panel4: TPanel;
    Label4: TLabel;
    chk_todos: TCheckBox;
    Qarticulo: TADOQuery;
    QGrupo: TADOQuery;
    QBodega: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chk_todosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroStockCritico: TFrmFiltroStockCritico;

implementation

uses UFrmAyuda, UFrmRptArticulosStockCritico, DmBD, UFrmFirma, FuncionesGenericasMethodo;

{$R *.dfm}

procedure TFrmFiltroStockCritico.Button2Click(Sender: TObject);
begin
   Close;
end;

procedure TFrmFiltroStockCritico.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

procedure TFrmFiltroStockCritico.chk_articuloClick(Sender: TObject);
begin
    if chk_articulo.Checked then begin
       QArticulo.Active:=True;
       cbx_articulo.Enabled:=True;
       chk_todos.Checked:=False;
    end
    else begin
       cbx_articulo.Enabled:=False;
       QArticulo.Active:=False;
    end;
end;

procedure TFrmFiltroStockCritico.chk_grupoClick(Sender: TObject);
begin
   if chk_grupo.Checked then begin
       QGrupo.Active:=True;
       cbx_grupo.Enabled:=True;
       chk_todos.Checked:=False;
   end
   else begin
       cbx_grupo.Enabled:=False;
       QGrupo.Active:=False;
   end;

end;

procedure TFrmFiltroStockCritico.chk_bodegaClick(Sender: TObject);
begin
     if chk_bodega.Checked then begin
          QBodega.Active:=True;
          cbx_bodega.Enabled:=True;
          chk_todos.Checked:=False;
     end
     else begin
          cbx_bodega.Enabled:=False;
          QBodega.Active:=False;
     end;
end;

procedure TFrmFiltroStockCritico.Button1Click(Sender: TObject);
var
    FiltroArticulo,FiltroGrupo,FiltroBodega:string;
    s:string;
    seleccione:integer;
begin
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';
    FormatSettings.DateSeparator:= '-';

    FiltroArticulo:=' ';
    FiltroGrupo:=' ';
    FiltroBodega:=' ';
    seleccione:=0;
    if chk_articulo.Checked then begin
        if cbx_articulo.Text = '' then begin
            ShowMessage('Debe seleccionar el artículo');
            Exit;
        end;
        FiltroArticulo:=' and a.id_articulo = '''+IntToStr(cbx_articulo.KeyValue)+''' ';
        seleccione:=1;
    end;

    if chk_grupo.Checked then begin
        if cbx_grupo.Text = '' then begin
            ShowMessage('Debe seleccionar el grupo articulo');
            Exit;
        end;
        FiltroGrupo:=' and g.id_grupo = '''+IntToStr(cbx_grupo.KeyValue)+''' ';
        seleccione:=1;
    end;

    if chk_bodega.Checked then begin
        if cbx_bodega.Text = '' then begin
            ShowMessage('Debe seleccionar la bodega');
            Exit;
        end;
        FiltroBodega:=' and b.id_bodega = '''+IntToStr(cbx_bodega.KeyValue)+''' ';
        seleccione:=1;
    end;

    if not(chk_todos.Checked) and (seleccione = 0) then begin
        ShowMessage('Debe seleccionar un criterio de busqueda');
        Exit;
    end;

    {
      Se modifica la query del reporte, por bug reportado por cliente Growler
      28/01/2020
      by A.N.
    }
    s:='select a.id_articulo, a.nombre as ''NomArticulo'', a.smin, a.id_bodega, sb.cantidad as ''hay'', '
         +'b.nombre as ''NomBodega'',(a.smin-sb.cantidad) as deficit, u.nombre as ''Unidad'', '
         +'g.nombre as ''NomGrupo'' '
         +'from articulo a, stock_bodega sb, bodega b, unidad u, '
         +'conversion_unid cu, grupo_articulos g '
         +'where a.id_bodega=sb.id_bodega and a.id_articulo=sb.id_articulo '
         +'and a.activo=1 and sb.id_bodega=b.id_bodega and b.merma<>1 '
         +'and sb.cantidad<a.smin and a.id_articulo=cu.id_articulo '
         +'and cu.id_unid_inventario=u.id_unidad and a.id_grupo=g.id_grupo '
         +FiltroArticulo
         +FiltroGrupo
         +'order by g.nombre, a.nombre ASC, b.nombre ASC';

    Application.CreateForm(TFrmRptArticulosStockCritico,FrmRptArticulosStockCritico);
    FrmRptArticulosStockCritico.ADOQuery1.Close;
    FrmRptArticulosStockCritico.ADOQuery1.SQL.Clear;
    FrmRptArticulosStockCritico.ADOQuery1.SQL.Add(s);
    FrmRptArticulosStockCritico.ADOQuery1.Open;
    if FrmRptArticulosStockCritico.ADOQuery1.Eof then
        ShowMessage('No existen datos para mostrar')
    else

        FrmRptArticulosStockCritico.StockCritico.Preview;

//        qrc_stockcritico.Preview;


end;

procedure TFrmFiltroStockCritico.chk_todosClick(Sender: TObject);
begin
   if chk_todos.Checked then begin
       chk_articulo.Checked:=False;
       chk_grupo.Checked:=False;
       chk_bodega.Checked:=False;

       cbx_articulo.Enabled:=False;
       cbx_grupo.Enabled:=False;
       cbx_bodega.Enabled:=False;
   end;
end;

end.
