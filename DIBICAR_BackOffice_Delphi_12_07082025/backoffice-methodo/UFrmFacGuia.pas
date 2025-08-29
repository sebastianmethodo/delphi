unit UFrmFacGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  Grids, DBGrids, StdCtrls, ComCtrls, Data.Win.ADODB;

type
  TFrmFacGuia = class(TForm)
    DBguia: TDBGrid;
    Qguia: TADOQuery;
    Dguia: TDataSource;
    BSalir: TButton;
    GroupBox1: TGroupBox;
    LFact: TLabel;
    Lguia: TLabel;
    Prov: TLabel;
    provee: TEdit;
    Fac: TEdit;
    Guia: TEdit;
    Label5: TLabel;
    Codigo: TEdit;
    Label10: TLabel;
    Erut: TEdit;
    Label11: TLabel;
    Dv: TEdit;
    Label12: TLabel;
    Mfecha: TDateTimePicker;
    Hola: TButton;
    Label1: TLabel;
    lbl_Total: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    LblTotalDesctos: TLabel;
    LblTotalRecargos: TLabel;
    LblTotalNeto: TLabel;
    Label6: TLabel;
    totalflete: TLabel;
    Label7: TLabel;
    Qguiaid_guia: TIntegerField;
    Qguianombre: TWideStringField;
    Qguiacantidad2: TFloatField;
    Qguiaprecio2: TFloatField;
    Qguiaabrev: TWideStringField;
    QguiaCOLUMN1: TFloatField;
    Qguiafleteunit: TBCDField;
    QguiaCOLUMN2: TFloatField;
    Qguiadesc_monto: TBCDField;
    Qguiarecargo_monto: TBCDField;
    Qguiafecha_vencimiento: TDateField;
    Label4: TLabel;
    lbliva: TLabel;
    Label8: TLabel;
    lblila: TLabel;
    qSS_Qiva: TADOQuery;
    procedure BSalirClick(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFacGuia: TFrmFacGuia;

implementation

uses UFrmEdFactura, UFrmAyuda, DmBD;

{$R *.DFM}

procedure TFrmFacGuia.FormShow(Sender: TObject);
var
  coma, rut, nombre: string;
  RutAux: String;
  vRut, dvRut: array [0 .. 9] of Char;
  i: integer;
  sumaiva, sumaila, sum: real;
  s, iva: String;
  valor_iva: real;

begin
  FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
  sumaiva := 0;
  sumaila := 0;
  Mfecha.Date := FrmEdFactura.qSS_QFacFecha.AsDateTime;
  Erut.text := FrmEdFactura.qSS_QFacrut.AsString;
  Dv.text := FrmEdFactura.qSS_QFacdv.AsString;
  Codigo.text := FrmEdFactura.qSS_QFacid_proveedor.AsString;

  Guia.text := FrmEdFactura.qSS_QFacNguia.AsString;
  Fac.text := FrmEdFactura.qSS_QFacNFactura.AsString;
  provee.text := FrmEdFactura.qSS_QFacNombre.AsString;

  Qguia.close;
  // qguia.Params[0].asinteger:= strtoint(frmedfactura.NFac.text);
  // qguia.Params[1].asinteger:= FrmEdFactura.QFacId_guia.AsInteger;
  Qguia.Parameters[0].Value := FrmEdFactura.qSS_QFacId_guia.AsInteger;
  Qguia.open;
  LFact.Caption := 'Factura N°';
  // fac.Text:=  QguiaNFactura.AsString;
  Fac.Enabled := false;
  Lguia.Caption := 'Guía N° ';
  // guia.Text:= QguiaNGuia.AsString;
  Guia.Enabled := false;
  Prov.Caption := 'Proveedor ';
  // provee.Text:=  QguiaNombre.AsString;

  // qmod.close;
  // qmod.Params[0].asinteger:= QguiaId_guia.AsInteger;
  // qmod.Params[1].asinteger:= Qguiaid_proveedor.AsInteger;
  // qmod.open;

  sum := 0;

  DBguia.DataSource.DataSet.First;
  While not DBguia.DataSource.DataSet.eof do
  begin
    sum := sum + DBguia.DataSource.DataSet.Fields[5].Asfloat;
    DBguia.DataSource.DataSet.Next;
  end;

  s := 'select ( iva/100) as iva from conf_sistema';
  qSS_Qiva.close;
  qSS_Qiva.sql.Clear;
  qSS_Qiva.sql.Add(s);
  qSS_Qiva.open;

  if qSS_Qiva.Fieldbyname('iva').AsString = '' then
    valor_iva := 0.19
  else
    valor_iva := qSS_Qiva.Fieldbyname('iva').Asfloat;

  s := 'select p.nombre as prov,p.rut,p.dv,f.nfactura,g.nguia,g.fecha,g.fletetotal,'
    + 'sum(dg.CANTIDAD2*dg.precio2) as total,' +
    'sum((dg.CANTIDAD2*(dg.precio2+dg.fleteunit)+dg.recargo_monto)-dg.desc_monto)*'
    + FloatToStr(valor_iva) + ' as iva,' +
    'sum(((dg.CANTIDAD2*dg.precio2)-dg.desc_monto)*(art.impuesto2/100)) as ila,'
    + 'Sum(dg.desc_monto) as descuento, sum(dg.recargo_monto) as recargo,dg.fecha_vencimiento  '
    + ' from factura f, guia g, proveedor p, detalle_guia dg,articulo art ' +
    'where f.nfactura=' + Fac.text + ' and f.id_factura=g.id_factura ' +
    ' and g.id_proveedor=f.id_proveedor and dg.ID_GUIA=g.ID_GUIA ' +
    'and p.id_proveedor=f.id_proveedor and art.id_articulo=dg.id_articulo group by p.nombre,dg.fecha_vencimiento, p.rut,p.dv,f.nfactura,g.nguia,g.fecha,g.fletetotal order by g.nguia ';

  ModuloBD.qSS1.close;
  ModuloBD.qSS1.sql.text := s;
  ModuloBD.qSS1.open;
  ModuloBD.qSS1.First;
  while not ModuloBD.qSS1.eof do
  begin
    sumaiva := sumaiva + ModuloBD.qSS1.Fieldbyname('iva').Asfloat;
    sumaila := sumaila + ModuloBD.qSS1.Fieldbyname('ila').Asfloat;
    ModuloBD.qSS1.Next;
  end;

  lbliva.Caption := Format('%12.0f', [sumaiva]);
  lblila.Caption := Format('%12.0f', [sumaila]);

  lbl_Total.Caption := Format('%12.0f', [sum]);

  LblTotalNeto.Caption := Format('%12.0f',
    [sum - StrToFloat(LblTotalDesctos.Caption) +
    StrToFloat(LblTotalRecargos.Caption) + StrToFloat(totalflete.Caption)+sumaiva+sumaila]);

end;

procedure TFrmFacGuia.BSalirClick(Sender: TObject);
begin
  modalresult := 1;
end;

procedure TFrmFacGuia.HolaClick(Sender: TObject);
begin
  // Application.HelpJump('guia_despacho');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.BringToFront;
  FrmAyuda.Destroy;
end;

end.
