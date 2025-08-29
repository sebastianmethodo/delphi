unit UFrmFiltroRebajesStock;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, Data.Win.ADODB,
  QuickRpt;

type
  TFrmFiltroRebajesStock = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel1: TPanel;
    Label3: TLabel;
    chk_bodega: TCheckBox;
    cbx_bodega: TDBLookupComboBox;
    Panel2: TPanel;
    Label4: TLabel;
    cbx_articulo: TDBLookupComboBox;
    chk_articulo: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    SS_Query: TADOQuery;
    SS_Query2: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRebajesStock: TFrmFiltroRebajesStock;

implementation

uses UFrmRptRebajeStock,UfrmFirma, DmBD;

{$R *.dfm}

procedure TFrmFiltroRebajesStock.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroRebajesStock.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmFiltroRebajesStock.chk_bodegaClick(Sender: TObject);
begin
  if chk_bodega.Checked then
      cbx_bodega.Enabled:=True
  else
      cbx_bodega.Enabled:=False;
end;

procedure TFrmFiltroRebajesStock.chk_articuloClick(Sender: TObject);
begin
  if chk_articulo.Checked then
      cbx_articulo.Enabled:=True
  else
      cbx_articulo.Enabled:=False;
end;

procedure TFrmFiltroRebajesStock.Button1Click(Sender: TObject);
var
    s:String;
    FiltroFecha,FiltroArt,FiltroBod:string;
begin
    FormatSettings.DateSeparator:= '-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    Application.CreateForm(TFrmRptRebajeStock,FrmRptRebajeStock);

    FiltroFecha:='';
    FiltroArt:='';
    FiltroBod:='';

    if chk_fecha.Checked then begin
        FiltroFecha:=' and  r.fecha>='''+DateToStr(Desde.DateTime)+''' and r.fecha <='''+DateToStr(Hasta.DateTime)+''' ';
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptRebajeStock.desde.Caption:=DateToStr(Desde.DateTime);
        FrmRptRebajeStock.hasta.Caption:=DateToStr(Hasta.DateTime);
    end;

    if chk_bodega.Checked then
        FiltroBod:=' and r.id_borigen='+IntToStr(cbx_bodega.KeyValue)+' ';

    if chk_articulo.Checked then
        FiltroArt:=' and r.id_articulo='+IntToStr(cbx_articulo.KeyValue)+' ';

    s:='select r.id_articulo, r.id_unid_inventario, r.cantidad, r.fecha, r.id_borigen,'
        +'a.nombre as ''nom_articulo'', b.nombre as ''nom_bodega'', u.nombre as ''nom_unidad'','
        +'s.cantidad as ''cant_bodega'' '
        +'from rebaje r, articulo a, bodega b, unidad u, stock_bodega s '
        +'where r.id_articulo=a.id_articulo and r.id_borigen=b.id_bodega and r.tipo_rebaje=10 '
        +'and r.id_unid_inventario=u.id_unidad and r.id_borigen=s.id_bodega and r.id_articulo=s.id_articulo '
        +FiltroFecha
        +FiltroBod
        +FiltroArt;

    FrmRptRebajeStock.ADOQuery1.Close;
    FrmRptRebajeStock.ADOQuery1.SQL.Clear;
    FrmRptRebajeStock.ADOQuery1.SQL.Add(s);
    FrmRptRebajeStock.ADOQuery1.Open;

    if FrmRptRebajeStock.ADOQuery1.Eof then
        ShowMessage('No existen datos para mostrar')
    else

//        qrc_RepRebajavsST.Preview;

        FrmRptRebajeStock.ListadoProd.Preview;

end;

end.
