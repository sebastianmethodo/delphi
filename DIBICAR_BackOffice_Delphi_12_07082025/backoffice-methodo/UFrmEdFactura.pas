unit UFrmEdFactura;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, Grids, DBGrids, shared, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmEdFactura = class(TForm)
    DFac: TDataSource;
    DBFac: TDBGrid;
    BEditar: TcxButton;
    BSalir: TcxButton;
    Factura: TLabel;
    Proveedor: TLabel;
    NFac: TEdit;
    Quitar: TcxButton;
    Hola: TcxButton;
    Button1: TcxButton;
    qSS_QFac: TADOQuery;
    qSS_Qiva: TADOQuery;
    qSS_QFacid_factura: TIntegerField;
    qSS_QFacnfactura: TWideStringField;
    qSS_QFacid_guia: TAutoIncField;
    qSS_QFacnguia: TWideStringField;
    qSS_QFacid_proveedor: TAutoIncField;
    qSS_QFacnombre: TWideStringField;
    qSS_QFacdv: TWideStringField;
    qSS_QFacrut: TIntegerField;
    qSS_QFacestado: TWideStringField;
    qSS_QFacfecha: TDateField;
    qSS_QFactotal: TFloatField;
    qSS_QFacfecha_vencimiento: TDateField;
    cxButton1: TcxButton;
    procedure FormActivate(Sender: TObject);
    procedure BSalirClick(Sender: TObject);
    procedure BEditarClick(Sender: TObject);
    procedure QuitarClick(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function LastId: integer;
    function LogFactura(squery, detalle: string): Boolean;

  end;

var
  FrmEdFactura: TFrmEdFactura;

implementation

uses UFrmMFactura, UFrmFacGuia, UFrmRptFactGuia, DmBD, UFrmAyuda, UFrmNuevasGuias, Main;

{$R *.DFM}

procedure TFrmEdFactura.FormActivate(Sender: TObject);
begin

   Factura.Caption := 'Factura N° ' + FrmMFactura.qSS_QOrdenNFactura.AsString;

   ModuloBD.qSS_qlee.sql.Clear;
   ModuloBD.qSS_qlee.sql.Add('Select * from proveedor where id_proveedor = ' + FrmMFactura.qSS_QOrdenId_proveedor.AsString);
   ModuloBD.qSS_qlee.open;

   Proveedor.Caption := 'Del Proveedor ' + ModuloBD.qSS_qlee.Fieldbyname('Nombre').AsString;

   NFac.Text := FrmMFactura.qSS_QOrdenId_factura.AsString;

   qSS_QFac.close;
   qSS_QFac.Parameters[0].Value := FrmMFactura.qSS_QOrdenId_factura.AsInteger;
   qSS_QFac.open;

end;

procedure TFrmEdFactura.BSalirClick(Sender: TObject);
begin
  NFac.Text := '';
  Modalresult := 1;
end;

procedure TFrmEdFactura.BEditarClick(Sender: TObject);
var
  s: string;
begin

   Application.CreateForm(TFrmFacGuia, FrmFacGuia);

   s := 'select sum(desc_monto) as t_descuento, sum(recargo_monto) as t_recargo, sum(cantidad2*fleteunit) as tfletes '
      + 'from detalle_guia where id_guia = ' + IntToStr(qSS_QFacid_guia.AsInteger);

   ModuloBD.qSS_Q1.sql.Clear;
   ModuloBD.qSS_Q1.sql.Add(s);
   ModuloBD.qSS_Q1.open;

   if not ModuloBD.qSS_Q1.Eof then begin

      FrmFacGuia.LblTotalDesctos.Caption  := ModuloBD.qSS_Q1.Fieldbyname('t_descuento').AsString;
      FrmFacGuia.LblTotalRecargos.Caption := ModuloBD.qSS_Q1.Fieldbyname('t_recargo').AsString;
      FrmFacGuia.totalflete.Caption       := ModuloBD.qSS_Q1.Fieldbyname('tfletes').AsString;

   end;

   FrmFacGuia.Caption := 'Ver Guía de Despacho';

   FrmFacGuia.showmodal;
   FrmFacGuia.Destroy;

end;

procedure TFrmEdFactura.QuitarClick(Sender: TObject);
var

  coma, squery, s: string;
  vtotal, vimp1, vimp2, imp1, imp2: real;

begin

   if MessageDlg('¿Quitar guia?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      if   qSS_QFacid_factura.AsString = ''
      then exit;

      coma := char(39);

      ModuloBD.qSS_quita.sql.Clear;
      ModuloBD.qSS_quita.sql.Add('Update guia set id_factura=Null, estado2=1 where id_guia = ' + FrmEdFactura.qSS_QFacid_guia.AsString);
      ModuloBD.qSS_quita.ExecSQL;

      qSS_QFac.close;
      qSS_QFac.open;

      s := 'DELETE FROM detalle_factura WHERE id_factura = ' + FrmMFactura.qSS_QOrdenId_factura.AsString;
      PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

      s := 'SELECT g.id_articulo,g.cantidad2,g.precio2,a.impuesto1,a.impuesto2 FROM detalle_guia g, articulo a, guia '
         + 'WHERE guia.id_factura = ' + FrmMFactura.qSS_QOrdenId_factura.AsString + ' and a.id_articulo=g.id_articulo and guia.id_guia=g.id_guia';

      ModuloBD.qSS_Q1.sql.Clear;
      ModuloBD.qSS_Q1.sql.Add(s);
      ModuloBD.qSS_Q1.open;

      While not ModuloBD.qSS_Q1.Eof do begin

         ModuloBD.qSS_Q2.sql.Clear;

         imp1 := (ModuloBD.qSS_Q1.Fieldbyname('cantidad2').asfloat * ModuloBD.qSS_Q1.Fieldbyname('precio2').asfloat) *
                 ((ModuloBD.qSS_Q1.Fieldbyname('impuesto1').asfloat) / 100);

         imp2 := (ModuloBD.qSS_Q1.Fieldbyname('cantidad2').asfloat * ModuloBD.qSS_Q1.Fieldbyname('precio2').asfloat) *
                 ((ModuloBD.qSS_Q1.Fieldbyname('impuesto2').asfloat) / 100);

         s := 'INSERT INTO detalle_factura (id_factura, id_articulo, cantidad, precio, imp1, imp2) VALUES ('
            + FrmMFactura.qSS_QOrdenId_factura.AsString + ','
            + ModuloBD.qSS_Q1.Fieldbyname('id_articulo').AsString + ','
            + ModuloBD.qSS_Q1.Fieldbyname('cantidad2').AsString + ','
            + ModuloBD.qSS_Q1.Fieldbyname('precio2').AsString + ','
            + FloatToStr(imp1) + ','
            + FloatToStr(imp2) + ')';

         PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'detalle guia');

         ModuloBD.qSS_Q1.Next;

      end;

      squery := 'select sum(cantidad*precio) total , sum(imp1) imp1, sum(imp2) imp2 '
              + 'from detalle_factura where id_factura = ' + FrmMFactura.qSS_QOrdenId_factura.AsString;

      PQueryADO(ModuloBD.qSS3, squery, 'o', '');

      vtotal := ModuloBD.qSS3.Fieldbyname('total').asfloat;
      vimp1  := ModuloBD.qSS3.Fieldbyname('imp1').asfloat;
      vimp2  := ModuloBD.qSS3.Fieldbyname('imp2').asfloat;

      squery := 'update factura set total=' + n2bd(vtotal) + ', imp1=' + n2bd(vimp1) + ', imp2=' + n2bd(vimp2)
              + ' where id_factura = ' + FrmMFactura.qSS_QOrdenId_factura.AsString;

      PQueryADO(ModuloBD.qSS3, squery, 'e', '');

   end;

   if qSS_QFac.RecordCount = 0 then begin

     s := 'delete from factura where id_factura = ' + FrmMFactura.qSS_QOrdenId_factura.AsString;

     PQueryADO(ModuloBD.qSS, s, 'e', '');

   end;

end;

procedure TFrmEdFactura.HolaClick(Sender: TObject);
begin

   Application.CreateForm(TFrmAyuda, FrmAyuda);
   FrmAyuda.showmodal;
   FrmAyuda.BringToFront;
   FrmAyuda.Destroy;

end;

function TFrmEdFactura.LastId: integer;
begin

   result := 0;

   ModuloBD.qSS1.close;
   ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('factura') + ') as lastid';
   ModuloBD.qSS1.open;

   result := ModuloBD.qSS1.Fieldbyname('lastid').AsInteger;

end;

function TFrmEdFactura.LogFactura(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogFACTURA.txt';
  AssignFile(ArchLog, NombreLog);
     {$I-}
  append(ArchLog);
     {$I+}

  if IOResult <> 0 then
    Rewrite(ArchLog);

  Writeln(ArchLog, DateToStr(Date) + ' - ' + TimeToStr(time));
  Writeln(ArchLog, detalle);

  Writeln(ArchLog, squery);

  Writeln(ArchLog, '--------------------------------------------------------------------------------------');
  CloseFile(ArchLog);

end;

procedure TFrmEdFactura.Button1Click(Sender: TObject);
var
  s, iva, dfechavenc: String;
  valor_iva: real;
begin

   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

   s := 'select ( iva/100) as iva from conf_sistema';

   qSS_Qiva.close;
   qSS_Qiva.sql.Clear;
   qSS_Qiva.sql.Add(s);
   qSS_Qiva.open;

   if   qSS_Qiva.Fieldbyname('iva').AsString = ''
   then valor_iva := 0.19
   else valor_iva := qSS_Qiva.Fieldbyname('iva').asfloat;

   s := 'select p.nombre as prov, p.rut, p.dv, f.nfactura, g.nguia, g.fecha, g.fletetotal, sum(dg.CANTIDAD2*dg.precio2) as total, '
      + 'sum((dg.CANTIDAD2*(dg.precio2+dg.fleteunit)+dg.recargo_monto)-dg.desc_monto) * ' + FloatToStr(valor_iva) + ' as iva,'
      + 'sum(((dg.CANTIDAD2*dg.precio2)-dg.desc_monto)*(art.impuesto2/100)) as ila, '
      + 'Sum(dg.desc_monto) as descuento, sum(dg.recargo_monto) as recargo,dg.fecha_vencimiento '
      + 'from factura f, guia g, proveedor p, detalle_guia dg,articulo art '
      + 'where f.id_factura=' + NFac.Text + ' and f.id_factura=g.id_factura '
      + 'and g.id_proveedor=f.id_proveedor and dg.ID_GUIA=g.ID_GUIA '
      + 'and p.id_proveedor=f.id_proveedor and art.id_articulo=dg.id_articulo group by p.nombre,dg.fecha_vencimiento, '
      + 'p.rut,p.dv,f.nfactura,g.nguia,g.fecha,g.fletetotal order by g.nguia';

   Application.CreateForm(TFrmRptFactGuia, FrmRptFactGuia);

   FrmRptFactGuia.qSS_query1.close;
   FrmRptFactGuia.qSS_query1.sql.Clear;
   FrmRptFactGuia.qSS_query1.sql.Add(s);
   FrmRptFactGuia.qSS_query1.open;

   FrmRptFactGuia.tSStable1.open;

   FrmRptFactGuia.qrlabelidcd.Caption :=NFac.Text; // obtenernrofolio(90,strtoint(NFac.Text));
   FrmRptFactGuia.fecha.Caption := fechaCH(Date);

   dfechavenc := FormatDateTime('dd-mm-yyyy', FrmRptFactGuia.qSS_query1.Fieldbyname('Fecha_Vencimiento').asdatetime);

   FrmRptFactGuia.QRLabel24.Caption := 'Fecha Vencimiento: ' + dfechavenc;

   FrmRptFactGuia.qr.preview;

   FrmRptFactGuia.free;

end;

procedure TFrmEdFactura.cxButton1Click(Sender: TObject);
var

   s : string;

begin

   Application.CreateForm(TFrmNuevasGuias, FrmNuevasGuias);

   FrmNuevasGuias.id_proveedor := FrmMFactura.qSS_QOrdenid_proveedor.AsString;

   FrmNuevasGuias.id_factura   := FrmMfactura.qSS_QOrdenid_factura.AsString;

   FrmNuevasGuias.txt_NomProveedor.Text := FrmMfactura.qSS_QOrdennombre.AsString;

   ModuloBD.qSS_Qlee1.sql.Clear;
   ModuloBD.qSS_Qlee1.sql.Add('select id_operador, nombre from operador where login = ''' + mainform.login + '''');
   ModuloBD.qSS_Qlee1.open;

   FrmNuevasGuias.id_operador := ModuloBD.qSS_Qlee1.FieldByName('id_operador').AsString;

   FrmNuevasGuias.nombre_operador :=  ModuloBD.qSS_Qlee1.FieldByName('nombre').AsString;

   FrmNuevasGuias.txt_NumFactura.Text := FrmMfactura.qSS_QOrdennfactura.AsString;

   FrmNuevasGuias.ShowModal;

   FrmNuevasGuias.Release;

end;

end.
