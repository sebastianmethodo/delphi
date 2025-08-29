unit UFrmFiltroComprasXGrpArt;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls,
  Vcl.DBCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, shared, Data.Win.ADODB;

type
  TFrmFiltroComprasXGrpArt = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Panel5: TPanel;
    Label7: TLabel;
    chk_proveedor: TCheckBox;
    cbx_proveedor: TDBLookupComboBox;
    Panel1: TPanel;
    Label3: TLabel;
    chk_grpart: TCheckBox;
    cbx_grupoart: TDBLookupComboBox;
    GroupBox2: TGroupBox;
    rbHistoricos: TRadioButton;
    rbOnline: TRadioButton;
    Dprov: TDataSource;
    DSGrupo: TDataSource;
    Qprov: TADOQuery;
    qGrupo: TADOQuery;
    procedure hastaExit(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_grpartClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroComprasXGrpArt: TFrmFiltroComprasXGrpArt;

implementation

uses UFrmRptComprasXGrpArt, DmBD;

{$R *.dfm}

procedure TFrmFiltroComprasXGrpArt.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFecha,FiltroProveedor,FiltroGrupo:String;
  IdFactura,Grupo,DetalleFactura,IdGrupo:string;
begin
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  {
    Limpiamos la tabla que se creo para este reporte
  }
  s:='delete from rptcomprasxproveedor_grpart';
  PQueryADO(ModuloBD.qSS,s,'e','');
  FiltroFecha:='';
  FiltroProveedor:='';
  FiltroGrupo:='';

  Application.CreateForm(TFrmRptComprasXGrpArt,FrmRptComprasXGrpArt);

  if chk_fecha.Checked then begin
     FiltroFecha:=' and f.fecha>='''+DateToStr(desde.DateTime)+''' and f.fecha<='''+DateToStr(hasta.DateTime)+''' ';
     FormatSettings.ShortDateFormat:='dd-mm-yyyy';
     FrmRptComprasXGrpArt.desde.Caption:=DateToStr(Desde.DateTime);
     FrmRptComprasXGrpArt.hasta.Caption:=DateToStr(Hasta.DateTime);
     FormatSettings.ShortDateFormat:='yyyy-mm-dd';
  end;

  if chk_proveedor.Checked then
      FiltroProveedor:=' and p.id_proveedor='+IntToStr(cbx_proveedor.KeyValue)+' ';

  if rbOnline.Checked then begin
     s:='select p.id_proveedor, p.rut, p.dv, p.nombre, f.nfactura, f.fecha, f.total, f.id_factura from proveedor p, factura f '
          +'where p.id_proveedor=f.id_proveedor '
          +FiltroFecha
          +FiltroProveedor;
     DetalleFactura:='detalle_factura';
  end
  else begin
         s:='select p.id_proveedor, p.rut, p.dv, p.nombre, f.nfactura, f.fecha, f.total, f.id_factura from proveedor p, facturahist f '
              +'where p.id_proveedor=f.id_proveedor '
              +FiltroFecha
              +FiltroProveedor;
         DetalleFactura:='detalle_facturahist';
  end;
  PQueryADO(ModuloBD.qSS,s,'o','');
  while Not(ModuloBD.qSS.Eof) do begin
      IdFactura:=ModuloBD.qSS.FieldByName('id_factura').AsString;
      s:='select DISTINCT(g.nombre) as nombre, g.id_grupo from '+DetalleFactura+' d, articulo a, grupo_articulos g '
            +'where d.id_factura='+IdFactura
            +' and d.id_articulo=a.id_articulo and a.id_grupo=g.id_grupo';
      PQueryADO(ModuloBD.qSS2,s,'o','');
      Grupo:=ModuloBD.qSS2.FieldByName('nombre').AsString;
      IdGrupo:=ModuloBD.qSS2.FieldByName('id_grupo').AsString;

      s:='insert into rptcomprasxproveedor_grpart (id_proveedor,id_factura,rut,dv,nombre_proveedor,'
            +'nfactura,fecha,total_factura,id_grupo,nombre_grupo) values ('
            +ModuloBD.qSS.FieldByName('id_proveedor').AsString+','
            +IdFactura+','
            +ModuloBD.qSS.FieldByName('rut').AsString+','
            +''''+ModuloBD.qSS.FieldByName('dv').AsString+''','
            +''''+ModuloBD.qSS.FieldByName('nombre').AsString+''','
            +ModuloBD.qSS.FieldByName('nfactura').AsString+','
            +''''+ModuloBD.qSS.FieldByName('fecha').AsString+''','
            +ModuloBD.qSS.FieldByName('total').AsString+','
            +IdGrupo+','
            +''''+Grupo+''')';
      PQueryADO(ModuloBD.qSS2,s,'e','');

      ModuloBD.qSS.Next;
  end;

  if chk_grpart.Checked then
    FiltroGrupo:=' where id_grupo='+IntToStr(cbx_grupoart.KeyValue);

  s:='select id_proveedor,id_factura,rut,dv,nombre_proveedor,nfactura,fecha,'
        +'total_factura,id_grupo,nombre_grupo from rptcomprasxproveedor_grpart'
        +FiltroGrupo
        +'  order by nombre_grupo, fecha';


  FrmRptComprasXGrpArt.ADOQuery1.Close;
  FrmRptComprasXGrpArt.ADOQuery1.SQL.Clear;
  FrmRptComprasXGrpArt.ADOQuery1.SQL.Add(s);
  FrmRptComprasXGrpArt.ADOQuery1.Open;

  if FrmRptComprasXGrpArt.ADOQuery1.Eof then
      ShowMessage('No existen datos para mostrar')
  else
      FrmRptComprasXGrpArt.ComprasXPoveedor.Preview;

end;

procedure TFrmFiltroComprasXGrpArt.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroComprasXGrpArt.chk_grpartClick(Sender: TObject);
begin
  if chk_grpart.Checked then
    cbx_grupoart.Enabled:=True
  else
    cbx_grupoart.Enabled:=False;
end;

procedure TFrmFiltroComprasXGrpArt.chk_proveedorClick(Sender: TObject);
begin
  if chk_proveedor.Checked then
    cbx_proveedor.Enabled:=True
  else
    cbx_proveedor.Enabled:=False;
end;

procedure TFrmFiltroComprasXGrpArt.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

procedure TFrmFiltroComprasXGrpArt.hastaExit(Sender: TObject);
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
       ShowMessage('La segunda fecha debe ser mayor que la primera');
       Hasta.SetFocus;
   end;
end;

end.
