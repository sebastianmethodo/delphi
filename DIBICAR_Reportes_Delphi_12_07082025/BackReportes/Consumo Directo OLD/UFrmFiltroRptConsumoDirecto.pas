unit UFrmFiltroRptConsumoDirecto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, ComCtrls, DB, DBTables;

type
  TFrmFiltroRptConsumoDirecto = class(TForm)
    Hola: TButton;
    Button1: TButton;
    Button2: TButton;
    Panel3: TPanel;
    Label2: TLabel;
    chk_bodega: TCheckBox;
    cbx_bodega: TDBLookupComboBox;
    Panel1: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    GroupBox1: TGroupBox;
    rd_actual: TRadioButton;
    rd_historico: TRadioButton;
    Panel2: TPanel;
    Label4: TLabel;
    chk_operador: TCheckBox;
    cbx_operador: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    chk_centroingreso: TCheckBox;
    cbx_centroingreso: TDBLookupComboBox;
    QBodega: TQuery;
    DBodega: TDataSource;
    QOperador: TQuery;
    DOperador: TDataSource;
    QCentroIngreso: TQuery;
    DCentroIngreso: TDataSource;
    procedure Button2Click(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure Chk_FechaClick(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure chk_centroingresoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRptConsumoDirecto: TFrmFiltroRptConsumoDirecto;

implementation

uses UFrmAyuda, UfrmRepConsumo;

{$R *.dfm}

procedure TFrmFiltroRptConsumoDirecto.Button2Click(Sender: TObject);
begin
   close;
end;

procedure TFrmFiltroRptConsumoDirecto.HolaClick(Sender: TObject);
begin
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFiltroRptConsumoDirecto.Button1Click(Sender: TObject);
var
    s, consumo:string;
    FiltroFechas,FiltroBodega,FiltroCentroIngreso,FiltroOperador:String;
begin
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';
    FormatSettings.DateSeparator:= '-';

    FiltroFechas:=' ';
    FiltroBodega:=' ';
    FiltroCentroIngreso:=' ';
    FiltroOperador:=' ';

    if chk_fecha.Checked then
        FiltroFechas:=' and c.fecha >= "'+DateToStr(desde.DateTime)+'" and c.fecha <= "'+DateToStr(hasta.DateTime)+'" ';

    if chk_bodega.Checked then begin
         if cbx_bodega.Text = '' then begin
             ShowMessage('Debe seleccionar la bodega de su interés');
             Exit;
         end;
         FiltroBodega:=' and c.id_bodega = "'+IntToStr(cbx_bodega.KeyValue)+'" ';
    end;

    if chk_centroingreso.Checked then begin
         if cbx_centroingreso.Text = '' then begin
             ShowMessage('Debe seleccionar el centro de ingreso de su interés');
             Exit;
         end;
         FiltroCentroIngreso:=' and c.id_centroingreso = "'+IntToStr(cbx_centroingreso.KeyValue)+'" ';
    end;

    if chk_operador.Checked then begin
         if cbx_operador.Text = '' then begin
             ShowMessage('Debe seleccionar el operador de su interés');
             Exit;
         end;
         FiltroOperador:=' and t.id_operador = "'+IntToStr(cbx_operador.KeyValue)+'" ';
    end;


    if rd_actual.Checked then
        consumo:='consumo_directo c, detalle_consumo_directo d, '
    else
        consumo:='consumo_directo_hist c, detalle_consumo_directo_hist d, ';

    s:='select c.id_mov,c.id_bodega, c.id_centroingreso, c.fecha, b.nombre as NomBodega, '
         +'i.nombre as NomCentroIngreso, d.id_articulo, a.nombre as NomArticulo, '
         +'d.cantidad, d.costo, d.nombre_unidad, d.total, t.hora, o.nombre as NomOperador '
         +'from '
         +consumo
         +'bodega b, centro_ingreso i, articulo a, operador_transaccion t, operador o '
         +'where c.id_bodega = b.id_bodega and c.id_centroingreso = i.id_centroingreso '
         +'and c.id_consumodirecto = d.id_consumodirecto and d.id_articulo = a.id_articulo '
         +'and (t.id_tipo_registro = 42 or t.id_tipo_registro = 43) '
         +'and t.n_registro = c.id_mov and t.id_operador = o.id_operador '
         +FiltroFechas
         +FiltroBodega
         +FiltroCentroIngreso
         +FiltroOperador;

    Application.CreateForm(TFrmRepConsumo, FrmRepConsumo);
    FrmRepConsumo.Query1.sql.clear;
    FrmRepConsumo.Query1.sql.add(s);
    FrmRepConsumo.Query1.open;

    if FrmRepConsumo.Query1.Eof then
        ShowMessage('No existen datos disponibles para mostrar')
    else begin
        FrmRepConsumo.ReporteConsumo.preview;
    end;
end;

procedure TFrmFiltroRptConsumoDirecto.FormActivate(Sender: TObject);
begin
    desde.DateTime:=Date;
    hasta.DateTime:=Date;
end;

procedure TFrmFiltroRptConsumoDirecto.hastaExit(Sender: TObject);
Var
   fecha_1,fecha_2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha_1:=DateToStr(Desde.DateTime);
   Fecha_2:=DateToStr(Hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha_1,1,4)),
                                    strtoint(copy(Fecha_1,6,2)),
                                    strtoint(copy(Fecha_1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha_2,1,4)),
                                    strtoint(copy(Fecha_2,6,2)),
                                    strtoint(copy(Fecha_2,9,2)));

   if dia2<dia1 then begin
       ShowMessage('La fecha "Hasta" debe ser mayor que la fecha "Desde"');
       hasta.SetFocus;
   end;
end;

procedure TFrmFiltroRptConsumoDirecto.Chk_FechaClick(Sender: TObject);
begin
   if chk_fecha.Checked then begin
       desde.Enabled:=True;
       hasta.Enabled:=True;
   end
   else begin
       desde.Enabled:=False;
       hasta.Enabled:=False;
   end;

end;

procedure TFrmFiltroRptConsumoDirecto.chk_bodegaClick(Sender: TObject);
begin
   if chk_bodega.Checked then begin
       QBodega.Active:=True;
       cbx_bodega.Enabled:=True;
   end
   else begin
       cbx_bodega.Enabled:=False;
       QBodega.Active:=False;
   end;
end;

procedure TFrmFiltroRptConsumoDirecto.chk_operadorClick(Sender: TObject);
begin
     if chk_operador.Checked then begin
         QOperador.Active:=True;
         cbx_operador.Enabled:=True;
     end
     else begin
         cbx_operador.Enabled:=False;
         QOperador.Active:=False;
     end;
end;

procedure TFrmFiltroRptConsumoDirecto.chk_centroingresoClick(
  Sender: TObject);
begin
     if chk_centroingreso.Checked then begin
         QCentroIngreso.Active:=True;
         cbx_centroingreso.Enabled:=True;
     end
     else begin
         cbx_centroingreso.Enabled:=False;
         QCentroIngreso.Active:=False;
     end;
end;

end.
