unit UFrmDetMovArtCorregido;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, DBCtrls, ComCtrls, ExtCtrls,SHARED;

type
  TFrmFiltroMovArtCorregido = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    cbfecha: TCheckBox;
    Panel5: TPanel;
    Label7: TLabel;
    cbbodega: TCheckBox;
    bodega: TDBLookupComboBox;
    Panel2: TPanel;
    Label3: TLabel;
    cbarticulo: TCheckBox;
    articulo: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    Ayuda: TButton;
    Panel1: TPanel;
    Label4: TLabel;
    chkgm: TCheckBox;
    cbgm: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    chksgm: TCheckBox;
    cbsgm: TDBLookupComboBox;
    Qarticulo: TQuery;
    DSbodega: TDataSource;
    Qgmayor: TQuery;
    Qgmayor_art: TQuery;
    Qbodega: TQuery;
    DSarticulo: TDataSource;
    DSgmayor: TDataSource;
    DSgmayor_art: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure cbbodegaClick(Sender: TObject);
    procedure cbarticuloClick(Sender: TObject);
    procedure chkgmClick(Sender: TObject);
    procedure chksgmClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure AyudaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroMovArtCorregido: TFrmFiltroMovArtCorregido;

implementation

uses UFrmRptDetMovArtOK,UFrmAyuda;

{$R *.dfm}

procedure TFrmFiltroMovArtCorregido.FormCreate(Sender: TObject);
begin
    desde.date:=date;
    hasta.date:=date;
end;

procedure TFrmFiltroMovArtCorregido.cbbodegaClick(Sender: TObject);
begin
    if cbbodega.Checked then
       bodega.Enabled:=True
    else
       bodega.Enabled:=False;
end;

procedure TFrmFiltroMovArtCorregido.cbarticuloClick(Sender: TObject);
begin
    if cbarticulo.Checked then
       articulo.Enabled:=True
    else
       articulo.Enabled:=False;
end;

procedure TFrmFiltroMovArtCorregido.chkgmClick(Sender: TObject);
begin
   if chkgm.Checked then
      cbgm.Enabled:=True
   else
      cbgm.Enabled:=False;
end;

procedure TFrmFiltroMovArtCorregido.chksgmClick(Sender: TObject);
begin
   if chksgm.Checked then
      cbsgm.Enabled:=True
   else
      cbsgm.Enabled:=False;
end;

procedure TFrmFiltroMovArtCorregido.Button2Click(Sender: TObject);
begin
     Close;
end;

procedure TFrmFiltroMovArtCorregido.Button1Click(Sender: TObject);
var
    s,FiltroBodega,FiltroArticulo,FiltroGrupo,FiltroSubGrupo:string;
    FiltroFecha:string;
begin

    Application.CreateForm(TFrmRptDetMovArtOK,FrmRptDetMovArtOK);
    
    FiltroBodega:='';
    FiltroArticulo:='';
    FiltroGrupo:=''; //Tabla GrupoMayor
    FiltroSubGrupo:=''; //Tabla GMayor_Arr
    FiltroFecha:='';
    FrmRptDetMovArtOK.fl.Caption:='';
    FrmRptDetMovArtOK.fecha.Caption:='';
    if cbfecha.Checked then begin
       FiltroFecha:=' and M.fecha>="'+FechaBD(desde.date)+'" and M.fecha <="'+FechaBD(hasta.date)+'" ';
       FrmRptDetMovArtOK.fecha.Caption:='Desde: '+FechaCH(desde.date)+' - Hasta: '+FechaCH(hasta.date);
    end;

    if cbbodega.Checked then begin
       FiltroBodega:=' and B.id_bodega='+IntToStr(bodega.KeyValue)+' ';
       FrmRptDetMovArtOK.lbod.Caption:=' Bodega: '+uppercase(bodega.text);
    end
    else
       FrmRptDetMovArtOK.lbod.Caption:=' Bodega: TODAS ';
       

    if cbarticulo.Checked then
       FiltroArticulo:=' and DM.id_articulo='+IntToStr(articulo.KeyValue)+' ';

    if chkgm.Checked then begin
       FiltroGrupo:=' and GM.id_grupomayor='+IntToStr(cbgm.KeyValue)+' ';
       FrmRptDetMovArtOK.fl.Caption:=FrmRptDetMovArtOK.fl.Caption+' G.Mayor: '+uppercase(cbgm.text);
    end;

    if chksgm.Checked then begin
       FiltroSubGrupo:=' and GMA.id_gmayor_art='+IntToStr(cbsgm.KeyValue)+' ';
       FrmRptDetMovArtOK.fl.Caption:=FrmRptDetMovArtOK.fl.Caption+' - SubG.Mayor: '+uppercase(cbsgm.text);
    end;


    s:='select DM.id_mov,M.fecha,M.tipo,DM.id_articulo,DM.cant,DM.mov,DM.preciounit,'
        +' if (DM.mov<0,0,DM.cant)  as ENTRADA,if (DM.mov<0,DM.cant,0) as SALIDA,'
        +' DM.id_bodega,if (DM.cpp_recalculado is null,DM.costounit, DM.cpp_recalculado) as NUEVOCPP, '
        +' if (DM.stock_total_oculto is null, DM.enstock,DM.stock_total_oculto) as NUEVOSTOCK, '
        +' A.nombre, A.impuesto2,CU.id_unid_inventario, U.abrev, B.nombre as NOMBODEGA,'
        +' GA.nombre as NOMGRUPOARTICULO, GM.nombre as NOMGRUPOMAYOR, GMA.nombre as NOMGMAYORART,'
        +' TR.nombre as TIPOREGISTRO '
        +' from detmovart DM, articulo A, bodega B, conversion_unid CU, unidad U, movart M, '
        +' grupo_articulos GA, grupomayor GM, gmayor_art GMA, tipo_registro TR '
        +' where DM.id_articulo=A.id_articulo and DM.id_bodega=B.id_bodega and A.id_articulo=CU.id_articulo '
        +' and CU.id_unid_inventario=U.id_unidad and DM.id_mov=M.id_mov '
        +' and DM.borigen not like "[E]%" '
        +' and A.id_grupo=GA.id_grupo and GA.id_grupomayor=GM.id_grupomayor '
        +' and GA.id_gmayor_art=GMA.id_gmayor_art and M.tipo=TR.id_tipo_registro '
        +FiltroArticulo
        +FiltroFecha
        +FiltroBodega
        +FiltroGrupo
        +FiltroSubGrupo
        +' order by GM.id_grupomayor, GMA.id_gmayor_art, GA.id_grupo, DM.id_mov,DM.id_detmovart,A.nombre';

     FrmRptDetMovArtOK.Query1.Close;
     FrmRptDetMovArtOK.Query1.SQL.Clear;
     FrmRptDetMovArtOK.Query1.SQL.Add(s);
     FrmRptDetMovArtOK.Query1.Open;
     FrmRptDetMovArtOK.QR.Preview;

end;

procedure TFrmFiltroMovArtCorregido.AyudaClick(Sender: TObject);
begin
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

end.
