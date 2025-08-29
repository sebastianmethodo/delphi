unit UfrmFiltroDetmovArt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls,shared,decgral, DBCtrls, Db, Data.Win.ADODB, QuickRpt;

type
  TFrmDetMovArt = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    cbfecha: TCheckBox;
    Panel5: TPanel;
    cbbodega: TCheckBox;
    Panel2: TPanel;
    cbarticulo: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Ayuda: TButton;
    Label7: TLabel;
    Label3: TLabel;
    Panel1: TPanel;
    Label4: TLabel;
    chkgm: TCheckBox;
    Panel4: TPanel;
    Label6: TLabel;
    chksgm: TCheckBox;
    rball: TRadioButton;
    rbout: TRadioButton;
    rbin: TRadioButton;
    Panel6: TPanel;
    Label8: TLabel;
    chkcingreso: TCheckBox;
    Panel7: TPanel;
    Label9: TLabel;
    chkid_mov: TCheckBox;
    eid_mov: TEdit;
    bodega: TDBLookupComboBox;
    DSbodega: TDataSource;
    DSarticulo: TDataSource;
    articulo: TDBLookupComboBox;
    cbgm: TDBLookupComboBox;
    DSgmayor: TDataSource;
    DSgmayor_art: TDataSource;
    cbsgm: TDBLookupComboBox;
    cbcingreso: TDBLookupComboBox;
    DScingreso: TDataSource;
    chk_historico: TCheckBox;
    Q1: TADOQuery;
    Q2: TADOQuery;
    Q3: TADOQuery;
    Q4: TADOQuery;
    Q5: TADOQuery;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure AyudaClick(Sender: TObject);
    procedure qrc_detmovartAddReports(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmDetMovArt: TFrmDetMovArt;

implementation

uses Ufrmrptdetmovart, DmBD, UFrmAyuda, UFrmFirma, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmDetMovArt.Button1Click(Sender: TObject);
var
  s,stid_mov,stgm,stci,strbmov,stsgm,stfecha,starticulo,stbodega, detmovart, movart:string;
begin
stgm:='';
stsgm:='';
strbmov:='';
stci:='';
stid_mov:='';

FrmRptDetMovArt.fl.caption:='';
if (chkid_mov.checked=true) then
 begin
   stsgm:=' and m.id_mov = '+uppercase(eid_mov.text);
   FrmRptDetMovArt.fl.caption:=FrmRptDetMovArt.fl.caption+' - SubG.Mayor: '+uppercase(cbsgm.text);
 end;

if (cbfecha.checked=true) then
 begin
   stfecha:=' and m.fecha>='''+fechabd(desde.date)+''' and m.fecha<='''+fechabd(hasta.date)+'''';
   FrmRptDetMovArt.fecha.caption:='Desde: '+FechaCH(desde.date)+' - Hasta: '+FechaCH(hasta.date);
 end;
if (chkcingreso.checked=true) then  begin
   {s:='select id_centroingreso from centro_ingreso where nombre='''+ cbcingreso.text+'''';
   PQueryADO(FrmRptDetMovArt.query1,s,'o','DEvMovArt: seleccionando Registros');}
   stci:= ' and d.id_centroIngreso='+IntToStr(cbcingreso.KeyValue);
   FrmRptDetMovArt.fl.caption:=FrmRptDetMovArt.fl.caption+'C.Ingreso: '+uppercase(cbcingreso.text);

 end;

if (cbarticulo.checked=true) then
 begin
   //starticulo:=' and upper(a.nombre) = '''+uppercase(articulo.text)+'''';
   starticulo:=' and a.id_articulo='+IntToStr(articulo.KeyValue);
 end;
if (chkgm.checked=true) then
 begin
   //stgm:=' and upper(gm.nombre) = '''+uppercase(cbgm.text)+'''';
   stgm:=' and gm.id_grupomayor='+IntToStr(cbgm.KeyValue);
   FrmRptDetMovArt.fl.caption:=FrmRptDetMovArt.fl.caption+' - G.Mayor: '+uppercase(cbgm.text);
 end;
if (chksgm.checked=true) then
 begin
   //stsgm:=' and upper(gma.nombre) = '''+uppercase(cbsgm.text)+'''';
   stsgm:=' and gma.id_gmayor_art='+IntToStr(cbsgm.KeyValue);
   FrmRptDetMovArt.fl.caption:=FrmRptDetMovArt.fl.caption+' - SubG.Mayor: '+uppercase(cbsgm.text);
 end;
if (rbin.checked=true) then
 begin
   strbmov:=' and mov=1';
 end
 else if (rbout.checked=true) then
   strbmov:=' and mov=-1'
 else strbmov:='';


if (cbbodega.checked=true) then
 begin
   //stbodega:=' and upper(b.nombre) like '''+uppercase(bodega.text)+'%''';
   stbodega:=' and b.id_bodega='+IntToStr(bodega.KeyValue);
   frmrptdetmovart.lbod.caption:=' Bodega: '+uppercase(bodega.text);
 end
else    frmrptdetmovart.lbod.caption:=' Bodega: TODAS';

 if chk_historico.Checked then begin
   detmovart:='detmovart_hist';
   movart:='movart_hist';
 end else begin
   detmovart:='detmovart';
   movart:='movart';
 end;



 s:='select d.nmov,d.borigen,d.bdestino,u.abrev unid,m.id_mov,d.id_detmovart,m.fecha,gm.id_grupoMAyor,gm.nombre gm, gma.id_GMayor_art,gma.nombre gma,'
   +' g.id_grupo, g.nombre ga, d.id_articulo,d.id_mov,d.id_bodOrigen,'
   +' d.id_bodDestino,d.id_bodega,a.nombre articulo,d.enstock,'
   +' d.mov,d.cant,d.debe,d.haber,d.saldo,d.preciounit,d.costoUnit,d.total,d.stockant,d.costounitant, a.impuesto2, b.nombre '
   +' from '+detmovart+' d, '+movart+' m, articulo a,grupo_articulos g,grupomayor gm,gMayor_art gma,'
   +' bodega b,unidad u,conversion_unid c'
   +' where d.id_mov=m.id_mov and d.Id_articulo=a.id_articulo '
   +' and a.id_grupo=g.id_grupo and g.id_grupomayor=gm.id_grupoMayor '
   +' and g.id_Gmayor_art=gma.id_gMayor_art '
   +' and b.id_bodega=d.id_bodega '
   +' and c.id_articulo=a.id_articulo and c.id_unid_inventario=u.id_unidad'
   + stBodega
   + stARticulo
   + stFecha
   + stgm
   + stsgm
   + strbmov
   + stci
   + stid_mov
   +' order by gm.id_grupoMayor,gma.id_gmayor_art,g.id_grupo,d.id_mov,d.id_detmovart,a.nombre,d.nmov';
//PQueryADO(FrmRptDetMovArt.query1,s,'o','DEvMovArt: seleccionando Registros');
FrmRptDetMovArt.Query1.Close;
FrmRptDetMovArt.Query1.SQL.Clear;
FrmRptDetMovArt.Query1.SQL.Add(s);
FrmRptDetMovArt.Query1.Open;

If FrmRptDetMovArt.query1.Eof then begin
  showmessage('No se encontraron datos.');
  exit;
end;


FormatSettings.ShortDateFormat:=VSDFRPT;

FrmRptDetMovArt.qr.preview;

//qrc_detmovart.Preview;


end;

procedure TFrmDetMovArt.FormCreate(Sender: TObject);
begin
desde.date:=date;
hasta.date:=date;
end;

procedure TFrmDetMovArt.qrc_detmovartAddReports(Sender: TObject);
begin
//   qrc_detmovart.Reports.Add(FrmRptDetMovArt.qr);
//   qrc_detmovart.Reports.Add(FrmFirma.HojaApaisada);
end;

procedure TFrmDetMovArt.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmDetMovArt.AyudaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

end.
