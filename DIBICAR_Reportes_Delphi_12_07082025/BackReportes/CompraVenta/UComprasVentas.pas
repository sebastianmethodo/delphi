unit UComprasVentas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, QuickRpt,shared;

type
  TfrmReporteComprasVentas = class(TForm)
    grpPrincipal: TGroupBox;
    lblMes: TLabel;
    lblAno: TLabel;
    cboMes: TComboBox;
    txtAno: TEdit;
    btnCompras: TBitBtn;
    btnVentas: TBitBtn;
    btnCancelar: TBitBtn;
    procedure txtAnoKeyPress(Sender: TObject; var Key: Char);
    procedure btnComprasClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnVentasClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmReporteComprasVentas: TfrmReporteComprasVentas;
   var  gIVA : integer;

implementation

uses UCompras, UVentas,UFrmFirma, DmBD, FuncionesGenericasMethodo;

{$R *.DFM}
//****************************************************************************//

procedure TfrmReporteComprasVentas.txtAnoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
     key:=chr(0);
end;
//****************************************************************************//
procedure TfrmReporteComprasVentas.btnComprasClick(Sender: TObject);
var
   mes:string;
   ano:string;
   sql:string;
  Arch:TextFile;
  NombreLog:String;
begin

   if cboMes.Text='' then
   begin
      Application.MessageBox('¡Ingrese el mes!','Error',
      +MB_OK+MB_ICONEXCLAMATION);
      cboMes.Setfocus;
      exit;
   end;
   if txtAno.Text='' then
   begin
      Application.MessageBox('¡Ingrese el año!','Error',
      +MB_OK+MB_ICONEXCLAMATION);
      txtAno.Setfocus;
      exit;
   end;

   //MES
   mes:=IntToStr(cboMes.ItemIndex+1);

   //AÑO
   ano:=trim(txtAno.Text);

   {
      Se modifica la query, porque es necesario un CAST() al campo del numero de documento, en todas las secciones
      04/05/2022

      se agrega a la query, las NC por precio y cantidad, el campo nc_clase es 95
      04/07/2022
   }

   sql:='SELECT '
            +'factura.FECHA, '
            +'CAST(factura.NFACTURA AS CHAR) as  NFACTURA, '
            +'upper(proveedor.NOMBRE) as nombre, '
            +'proveedor.RUT, '
            +'proveedor.DV, '
            +'ROUND(factura.TOTAL,0) as A, '
            +'ROUND(factura.IMP1,0) as B, '
            +'ROUND(factura.IMP2,0) as C, '
            +'ROUND(factura.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
         +' FROM '
            +'factura inner join proveedor on '
            +'factura.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
         +' WHERE '
            +'MONTH(factura.FECHA)='''+mes+''' AND '
            +'YEAR(factura.FECHA)='''+ano+''' '
            {se agrega linea nueva para solucionar el problema de las guias pasadas - 30/03/2022}
            +'and factura.observacion<>''CON GUIA'' '
         +' UNION ALL '
         +' SELECT '
            +'facturahist.FECHA, '
            +'CAST(facturahist.NFACTURA AS CHAR) AS NFACTURA, '
            +'upper(proveedor.NOMBRE) as nombre, '
            +'proveedor.RUT, '
            +'proveedor.DV, '
            +'ROUND(facturahist.TOTAL,0) as A, '
            +'ROUND(facturahist.IMP1,0) as B, '
            +'ROUND(facturahist.IMP2,0) as C, '
            +'ROUND(facturahist.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
         +' FROM '
            +'facturahist inner join proveedor on '
            +'facturahist.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
         +' WHERE '
            +'MONTH(facturahist.FECHA)='''+mes+''' AND '
            +'YEAR(facturahist.FECHA)='''+ano+''' '
            {se agrega linea nueva para solucionar el problema de las guias pasadas - 30/03/2022}
            +'and facturahist.observacion<>''CON GUIA'' '
        {
          boletas de compra
          12/04/2022
        }
        +' UNION ALL '
        +'SELECT b.FECHA_compra as fecha, CAST(b.numero_boleta AS CHAR) AS NUMERO_BOLETA, concat(''BOLETA: '',upper(p.NOMBRE)) as nombre, p.RUT, p.DV, '
          +'ROUND(b.total,0) as A, '
          +'ROUND(b.IMP1,0) as B, '
          +'ROUND(b.IMP2,0) as C, '
          +'ROUND(b.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
          +'FROM boleta_compra b inner join proveedor p on b.id_proveedor=p.id_proveedor '
          +'WHERE MONTH(b.fecha_compra)='''+mes+''' AND '
          +'YEAR(b.fecha_compra)='''+ano+''' '
        +' UNION ALL '
        +'SELECT b.FECHA_compra as fecha, CAST(b.numero_boleta AS CHAR) AS NUMERO_BOLETA, concat(''BOLETA: '',upper(p.NOMBRE)) as nombre, p.RUT, p.DV, '
          +'ROUND(b.total,0) as A, '
          +'ROUND(b.IMP1,0) as B, '
          +'ROUND(b.IMP2,0) as C, '
          +'ROUND(b.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
          +'FROM boleta_compra_hist b inner join proveedor p on b.id_proveedor=p.id_proveedor '
          +'WHERE MONTH(b.fecha_compra)='''+mes+''' AND '
          +'YEAR(b.fecha_compra)='''+ano+''' '
         {
           se agregan las GUIAS
           29/11/2021

           se modifica pq estaba mal la formula del IVA
           19/04/2022
         }
         +'UNION ALL '
         +'select g.FECHA, CAST(g.NGUIA AS CHAR) AS NGUIA, concat(''GUIA: '',upper(p.NOMBRE)) as nombre, p.RUT, p.DV, '
         +'(select sum(cantidad2*precio2+d.recargo_monto) as total from detalle_guia d where d.ID_GUIA=g.id_guia) as A, '
         +'(select SUM(((d.CANTIDAD2*d.precio2)+d.recargo_monto)*(a.impuesto1/100)) as iva from detalle_guia d, articulo a '
         +'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) as B, '
         +'(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto2/100)) as ila from detalle_guia d, articulo a '
         +'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) as C, '
         +'(select sum(cantidad2*precio2+d.recargo_monto) as total from detalle_guia d where d.ID_GUIA=g.id_guia) '
         +'+ '
         +'(select SUM(((d.CANTIDAD2*d.precio2)+d.recargo_monto)*(a.impuesto1/100)) as iva from detalle_guia d, articulo a '
         +'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) '
         +'+ '
         +'(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto2/100)) as ila from detalle_guia d, articulo a '
         +'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) AS D '
         +'FROM guia g inner join proveedor p on g.ID_PROVEEDOR=p.ID_PROVEEDOR '
         +'WHERE MONTH(g.FECHA)='''+mes+''' AND YEAR(g.FECHA)='''+ano+''' and g.estado <> ''A'' '
         {guiahist}
         +'UNION ALL '
         +'select g.FECHA, CAST(g.NGUIA AS CHAR) AS NGUIA, concat(''GUIA: '',upper(p.NOMBRE)) as nombre, p.RUT, p.DV, '
         +'(select sum(cantidad2*precio2+d.recargo_monto) as total from detalle_guiahist d where d.ID_GUIA=g.id_guia) as A, '
         +'(select SUM(((d.CANTIDAD2*d.precio2)+d.recargo_monto)*(a.impuesto1/100)) as iva from detalle_guiahist d, articulo a '
         +'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) as B, '
         +'(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto2/100)) as ila from detalle_guiahist d, articulo a '
         +'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) as C, '
         +'(select sum(cantidad2*precio2+d.recargo_monto) as total from detalle_guiahist d where d.ID_GUIA=g.id_guia) '
         +'+ '
         +'(select SUM(((d.CANTIDAD2*d.precio2)+d.recargo_monto)*(a.impuesto1/100)) as iva from detalle_guiahist d, articulo a '
         +'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) '
         +'+ '
         +'(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto2/100)) as ila from detalle_guiahist d, articulo a '
         +'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) AS D '
         +'FROM guiahist g inner join proveedor p on g.ID_PROVEEDOR=p.ID_PROVEEDOR '
         +'WHERE MONTH(g.FECHA)='''+mes+''' AND YEAR(g.FECHA)='''+ano+''' and g.estado <> ''A'' '
         { se agrega un nuevo UNION para incluir las guias que se hayan facturado
           en un mes que no corresponda - 30/03/2022}
         +' UNION ALL '
         +'SELECT factura.FECHA, CAST(factura.NFACTURA AS CHAR) AS NFACTURA, upper(proveedor.NOMBRE) as nombre, proveedor.RUT, proveedor.DV, '
         +'ROUND(factura.TOTAL,0) as A, ROUND(factura.IMP1,0) as B, ROUND(factura.IMP2,0) as C, '
         +'ROUND(factura.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
         +'FROM factura inner join proveedor on factura.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
         +'WHERE factura.observacion=''CON GUIA'' '
         +'and MONTH(factura.FECHA_guia)='''+mes+''' AND YEAR(factura.FECHA_guia)='''+ano+''' '
         +' UNION ALL '
         +'SELECT facturahist.FECHA, CAST(facturahist.NFACTURA AS CHAR) AS NFACTURA, upper(proveedor.NOMBRE) as nombre, proveedor.RUT, proveedor.DV, '
         +'ROUND(facturahist.TOTAL,0) as A, ROUND(facturahist.IMP1,0) as B, '
         +'ROUND(facturahist.IMP2,0) as C, ROUND(facturahist.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
         +'FROM facturahist inner join proveedor on facturahist.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
         +'WHERE MONTH(facturahist.FECHA)='''+mes+''' AND YEAR(facturahist.FECHA)='''+ano+''' '
         +'and facturaHIST.observacion=''CON GUIA'' '
         +' UNION ALL '
  // BY HSB se modifico segun un email de jean el 4/02/2022
         +'SELECT nota_credito.NC_FECHA, CAST(nota_credito.NC_NDOCTO AS CHAR) AS NC_NDOCTO, '
         +'proveedor.NOMBRE, proveedor.rut, proveedor.dv, '
         +'ROUND(sum(detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA)) '
         +',2)*-1 AS A, '
         +'ROUND(sum((detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO1/100)),2)*-1 AS B, '
         +'ROUND(sum((detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO2/100)),2)*-1 AS C, '
         +'ROUND(sum(detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA)) '
         +',2)*-1 + '
         +'ROUND(sum((detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO1/100)),2)*-1 + '
         +'ROUND(sum((detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO2/100)),2)*-1 AS D '
         +'FROM nota_credito Inner Join detalle_nc ON nota_credito.ID_NOTACREDITO = detalle_nc.ID_NOTACREDITO '
         +'AND (nota_credito.NC_CLASE = 5 or nota_credito.NC_CLASE = 95 or nota_credito.NC_CLASE = 6) '
         {se agrega linea para facturas exentas}
         +'inner join factura f on nota_credito.ID_FACTURA=f.ID_FACTURA '
         +'Inner Join articulo ON detalle_nc.ID_articulo = articulo.ID_ARTICULO '
         +'Inner Join proveedor ON proveedor.id_proveedor = nota_credito.ID_PROVEEDOR '
         +'inner join conversion_unid cu ON detalle_nc.ID_articulo = cu.id_articulo '
         +'WHERE (nota_credito.NC_CLASE = 5 or nota_credito.NC_CLASE = 6 or nota_credito.NC_CLASE = 95) and  '
         +'MONTH(nota_credito.NC_FECHA)='''+mes+''' AND YEAR(nota_credito.NC_FECHA)='''+ano+''''
         +' and f.EXENTA<>1 '
         +' group by proveedor.NOMBRE, proveedor.rut, proveedor.dv, nota_credito.NC_FECHA, nota_credito.NC_NDOCTO '
         +' UNION ALL '
         +'SELECT nota_credito_hist.NC_FECHA, CAST(nota_credito_hist.NC_NDOCTO AS CHAR) AS NC_NDOCTO, proveedor.NOMBRE, proveedor.rut, proveedor.dv, '
         +'ROUND(sum(detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA)) '
         +',2)*-1 AS A, '
         +'ROUND(sum((detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO1/100)),2)*-1 AS B, '
         +'ROUND(sum((detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO2/100)),2)*-1 AS C, '
         +'ROUND(sum(detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA)) '
         +',2)*-1 + '
         +'ROUND(sum((detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO1/100)),2)*-1 + '
         +'ROUND(sum((detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO2/100)),2)*-1 AS D '
         +'FROM nota_credito_hist Inner Join detalle_nc_hist ON nota_credito_hist.ID_NOTACREDITO = detalle_nc_hist.ID_NOTACREDITO '
         +'AND (nota_credito_hist.NC_CLASE = 5 or nota_credito_hist.NC_CLASE = 95 or nota_credito_hist.NC_CLASE = 6) '
         {se agrega linea para facturas exentas}
         +'inner join facturahist f on nota_credito_hist.ID_FACTURA=f.ID_FACTURA '
         +'Inner Join articulo ON detalle_nc_hist.ID_articulo = articulo.ID_ARTICULO '
         +'Inner Join proveedor ON proveedor.id_proveedor = nota_credito_hist.ID_PROVEEDOR '
         +'inner join conversion_unid cu ON detalle_nc_hist.ID_articulo = cu.id_articulo '
         +'WHERE (nota_credito_hist.NC_CLASE = 5 or nota_credito_hist.NC_CLASE = 6 or nota_credito_hist.NC_CLASE = 95) '
         +'and MONTH(nota_credito_hist.NC_FECHA)='''+mes+''' AND YEAR(nota_credito_hist.NC_FECHA)='''+ano+''''
         +' and f.EXENTA<>1 '
         +' group by proveedor.NOMBRE, proveedor.rut, proveedor.dv, nota_credito_hist.NC_FECHA, nota_credito_hist.NC_NDOCTO '
         +' UNION ALL '
         +'SELECT nota_credito.NC_FECHA, CAST(nota_credito.NC_NDOCTO AS CHAR) AS NC_NDOCTO, proveedor.NOMBRE, proveedor.rut, proveedor.dv, '
         +'ROUND(sum(detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA)) ,2)*-1 AS A, '
         +'0 AS B, '
         +'0 AS C, '
         +'ROUND(sum(detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA)) ,2)*-1 AS D '
         +'FROM nota_credito Inner Join detalle_nc ON nota_credito.ID_NOTACREDITO = detalle_nc.ID_NOTACREDITO '
         +'AND (nota_credito.NC_CLASE = 5 or nota_credito.NC_CLASE = 95 or nota_credito.NC_CLASE = 6) '
         +'inner join factura f on nota_credito.ID_FACTURA=f.ID_FACTURA '
         +'Inner Join articulo ON detalle_nc.ID_articulo = articulo.ID_ARTICULO '
         +'Inner Join proveedor ON proveedor.id_proveedor = nota_credito.ID_PROVEEDOR '
         +'inner join conversion_unid cu ON detalle_nc.ID_articulo = cu.id_articulo '
         +'WHERE (nota_credito.NC_CLASE = 5 or nota_credito.NC_CLASE = 6 or nota_credito.NC_CLASE = 95) '
         +'and MONTH(nota_credito.NC_FECHA)='''+mes+''' AND YEAR(nota_credito.NC_FECHA)='''+ano+''''
         +'and f.EXENTA=1 '
         +'group by proveedor.NOMBRE, proveedor.rut, proveedor.dv, nota_credito.NC_FECHA, nota_credito.NC_NDOCTO '
         +' UNION ALL '
         +'SELECT nota_credito_hist.NC_FECHA, CAST(nota_credito_hist.NC_NDOCTO AS CHAR) AS NC_NDOCTO, proveedor.NOMBRE, proveedor.rut, proveedor.dv, '
         +'ROUND(sum(detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA)) ,2)*-1 AS A, '
         +'0 AS B, '
         +'0 AS C, '
         +'ROUND(sum(detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA)) ,2)*-1 AS D '
         +'FROM nota_credito_hist Inner Join detalle_nc_hist ON nota_credito_hist.ID_NOTACREDITO = detalle_nc_hist.ID_NOTACREDITO '
         +'AND (nota_credito_hist.NC_CLASE = 5 or nota_credito_hist.NC_CLASE = 95 or nota_credito_hist.NC_CLASE = 6) '
         +'inner join facturahist f on nota_credito_hist.ID_FACTURA=f.ID_FACTURA '
         +'Inner Join articulo ON detalle_nc_hist.ID_articulo = articulo.ID_ARTICULO '
         +'Inner Join proveedor ON proveedor.id_proveedor = nota_credito_hist.ID_PROVEEDOR '
         +'inner join conversion_unid cu ON detalle_nc_hist.ID_articulo = cu.id_articulo '
         +'WHERE (nota_credito_hist.NC_CLASE = 5 or nota_credito_hist.NC_CLASE = 6 or nota_credito_hist.NC_CLASE = 95) '
         +'and MONTH(nota_credito_hist.NC_FECHA)='''+mes+''' AND YEAR(nota_credito_hist.NC_FECHA)='''+ano+''''
         +' and f.EXENTA=1 '
         +'group by proveedor.NOMBRE, proveedor.rut, proveedor.dv, nota_credito_hist.NC_FECHA, nota_credito_hist.NC_NDOCTO';

  NombreLog:=ExtractFilePath(ParamStr(0))+'LibroCompras.txt';
  AssignFile(Arch,NombreLog);
    {$i-}
  system.append(Arch);
    {$i+}

  if IOResult<>0 then
  Rewrite(Arch);

  Writeln(Arch,sql);
  CloseFile(Arch);

   // Creamos Form

   try

      if not IsForm('TfrmCompras')
      then Application.CreateForm(TfrmCompras, frmCompras);

      frmCompras.ADOQuery1.SQL.Clear;
      frmCompras.ADOQuery1.SQL.Add(sql);
      frmCompras.ADOQuery1.Open;

      frmCompras.rptCompras.Preview;

   finally
   end;

end;
//****************************************************************************//
procedure TfrmReporteComprasVentas.btnCancelarClick(Sender: TObject);
begin
   close;
end;
//****************************************************************************//
procedure TfrmReporteComprasVentas.btnVentasClick(Sender: TObject);
var
   sql,s,fecha, filtro_facturas, filtro_boletas, filtro_nota_credito, filtro_nota_debito, ano, mes:string;
   tot_nulas:real;
begin
   if cboMes.Text='' then
   begin
      Application.MessageBox('¡Ingrese el mes!','Error',
      +MB_OK+MB_ICONEXCLAMATION);
      cboMes.Setfocus;
      exit;
   end;
   if txtAno.Text='' then
   begin
      Application.MessageBox('¡Ingrese el año!','Error',
      +MB_OK+MB_ICONEXCLAMATION);
      txtAno.Setfocus;
      exit;
   end;

   //MES
   mes:=IntToStr(cboMes.ItemIndex+1);

   //AÑO
   ano:=trim(txtAno.Text);

   // ---- filtro facturas ---------------
   sql:='SELECT id_tipodocto FROM tipo_docto WHERE factor=2 ';  // factores:  1 boleta, 2 factura, 3 guia, 4 Nota credito
   PQueryADO(ModuloBD.qSS3,sql,'o','buscando tipos doctos factura');

   filtro_facturas:='';
   If not ModuloBD.qSS3.eof then begin
     filtro_facturas:=' docto_cliente.id_tipodocto in (';
     while not ModuloBD.qSS3.eof do begin
       filtro_facturas:=filtro_facturas + ModuloBD.qSS3.fieldbyname('id_tipodocto').asstring+',';
       ModuloBD.qSS3.next;
     end;
     filtro_facturas:=copy(filtro_facturas,1,length(filtro_facturas)-1) + ') ';
   end else
     filtro_facturas:=' docto_cliente.id_tipodocto in (2,5,8,11) ';

   // ---- filtro nota_credito ---------------
   sql:='SELECT id_tipodocto FROM tipo_docto WHERE factor=4 ';  // factores:  1 boleta, 2 factura, 3 guia, 4 Nota credito
   PQueryADO(ModuloBD.qSS3,sql,'o','buscando tipos doctos factura');

   filtro_nota_credito:='';
   If not ModuloBD.qSS3.eof then begin
     filtro_nota_credito:=' docto_cliente.id_tipodocto in (';
     while not ModuloBD.qSS3.eof do begin
       filtro_nota_credito:=filtro_nota_credito + ModuloBD.qSS3.fieldbyname('id_tipodocto').asstring+',';
       ModuloBD.qSS3.next;
     end;
     filtro_nota_credito:=copy(filtro_nota_credito,1,length(filtro_nota_credito)-1) + ') ';
   end else
     filtro_nota_credito:=' docto_cliente.id_tipodocto in (0) ';

   // ---- filtro nota_debito ---------------
   sql:='SELECT id_tipodocto FROM tipo_docto WHERE factor=5 ';  // factores:  1 boleta, 2 factura, 3 guia, 4 Nota credito, 5 Nota Debito
   PQueryADO(ModuloBD.qSS3,sql,'o','buscando tipos doctos factura');

   filtro_nota_debito:='';
   If not ModuloBD.qSS3.eof then begin
     filtro_nota_debito:=' docto_cliente.id_tipodocto in (';
     while not ModuloBD.qSS3.eof do begin
       filtro_nota_debito:=filtro_nota_debito + ModuloBD.qSS3.fieldbyname('id_tipodocto').asstring+',';
       ModuloBD.qSS3.next;
     end;
     filtro_nota_debito:=copy(filtro_nota_debito,1,length(filtro_nota_debito)-1) + ') ';
   end else
     filtro_nota_debito:=' docto_cliente.id_tipodocto in (0) ';

   // ---- filtro boletas ---------------
   sql:='SELECT id_tipodocto FROM tipo_docto WHERE factor=1 ';  // factores:  1 boleta, 2 factura, 3 guia, 4 Nota credito
   PQueryADO(ModuloBD.qSS3,sql,'o','buscando tipos doctos factura');

   filtro_boletas:='';
   If not ModuloBD.qSS3.eof then begin
     filtro_boletas:=' boletas.ncaja in (';
     while not ModuloBD.qSS3.eof do begin
       filtro_boletas:=filtro_boletas + ModuloBD.qSS3.fieldbyname('id_tipodocto').asstring+',';
       ModuloBD.qSS3.next;
     end;
     filtro_boletas:=copy(filtro_boletas,1,length(filtro_boletas)-1) + ') ';
   end else
     filtro_boletas:=' boletas.ncaja in (1,4,7,10) ';


   sql:='SELECT '
       +'boletas.DFECHA as FECHA, '
       +'boletas.TIPO_DOCUMENTO as NOMBREDOC, '
       +'CAST(boletas.NBOLEINI AS CHAR) as NDOCTO, '
       +'CAST(boletas.NBOLEFIN AS CHAR) as fin, '
       +'''                             '' as nombre,''                             '' as apellidos, '
       +'''                             '' as rut,''                             '' as digito, '
       +'ROUND(boletas.NMONTO/1.19,0) as neto, '
       +'ROUND(boletas.NMONTO - (boletas.NMONTO/1.19),0) as iv, '
       +'ROUND(boletas.NMONTO,0) as tot '
       +'FROM '
             +'boletas '
       +'WHERE ( '
             + filtro_boletas
             +') '
             +'AND '
             +'MONTH(boletas.DFECHA)='''+mes+''' AND '
             +'YEAR(boletas.DFECHA)='''+ano+''' '
       +' UNION ALL '
       +'SELECT '
       +'docto_cliente.FECHA, '
       +'''FACTURA'' as NOMBREDOC, '
       +'docto_cliente.NDOCTO as NDOCTO, '
       +'docto_cliente.NDOCTO as fin, '
       +'clientes.NOMBRE, '
       +'clientes.APELLIDOS, '
       +'clientes.RUT, '
       +'clientes.DV, '
       +'docto_cliente.MONTO / ((19 / 100)+1) AS neto, '
       +'docto_cliente.MONTO / ((19 / 100)+ 1) * (19 / 100) AS iv, '
       +'docto_cliente.MONTO AS tot '
       +'FROM '
             +'docto_cliente '
             +'INNER JOIN clientes ON (docto_cliente.id_cliente = clientes.id_cliente) '
       +'WHERE ( '
             + filtro_facturas
             +') '
             +'AND '
             +'MONTH(docto_cliente.FECHA)='''+mes+''' AND '
             +'YEAR(docto_cliente.FECHA)='''+ano+''' AND '
             +'docto_cliente.estado <> ''A'' '
       +' UNION ALL '
       +'SELECT '
       +'docto_cliente.FECHA, '
       +'''N.CREDITO'' as NOMBREDOC, '
       +'docto_cliente.NDOCTO as NDOCTO, '
       +'docto_cliente.NDOCTO as fin, '
       +'clientes.NOMBRE, '
       +'clientes.APELLIDOS, '
       +'clientes.RUT, '
       +'clientes.DV, '
       +'docto_cliente.MONTO / ((19 / 100)+1) *-1 AS neto, '
       +'docto_cliente.MONTO / ((19 / 100)+ 1) * (19 / 100) *-1 AS iv, '
       +'docto_cliente.MONTO *-1 AS tot '
       +'FROM '
       +'docto_cliente INNER JOIN clientes ON (docto_cliente.id_cliente = clientes.id_cliente) '
       +'WHERE ( '
             + filtro_nota_credito
             +') '
             +'AND '
             +'MONTH(docto_cliente.FECHA)='''+mes+''' AND '
             +'YEAR(docto_cliente.FECHA)='''+ano+''' '
       +' UNION ALL '
       +'SELECT '
       +'docto_cliente.FECHA, '
       +'''N.DEBITO'' as NOMBREDOC, '
       +'docto_cliente.NDOCTO as NDOCTO, '
       +'docto_cliente.NDOCTO as fin , '
       +'clientes.NOMBRE, '
       +'clientes.APELLIDOS, '
       +'clientes.RUT, clientes.DV, '
       +'docto_cliente.MONTO / ((19 / 100)+1) AS neto, '
       +'docto_cliente.MONTO / ((19 / 100)+ 1) * (19 / 100) AS iv, '
       +'docto_cliente.MONTO AS tot '
       +'FROM '
       +'docto_cliente INNER JOIN clientes ON (docto_cliente.id_cliente = clientes.id_cliente) '
       +'WHERE ( '
             + filtro_nota_debito
             +') '
             +'AND '
             +'MONTH(docto_cliente.FECHA)='''+mes+''' AND '
             +'YEAR(docto_cliente.FECHA)='''+ano+''' '
       +' union all '
       +'select nc.fecha, ''N.CREDITO ELECTRONICA'' as NOMBREDOC, nc.numero_folio_nc as ndocto, numero_folio_nc as fin, '
       +'c.nombre, c.apellidos, c.RUT, c.dv as digito, nc.MONTO / ((19 / 100)+1) *-1 AS neto, '
       +'nc.MONTO / ((19 / 100)+ 1) * (19 / 100) *-1 AS iv, nc.MONTO *-1 AS tot '
       +'from nota_credito_docto_electronico nc left JOIN clientes c ON nc.ID_CLIENTE=c.id_cliente '
       +'where month(nc.fecha)='+mes
       +' and year(nc.fecha)='+ano
       +' ORDER BY  nombredoc,fecha,ndocto';


   if not IsForm('TFrmVentas')
   then Application.CreateForm(TFrmVentas, FrmVentas);

   frmVentas.ADOQuery1.SQL.Clear;
   frmVentas.ADOQuery1.SQL.Add(sql);
   frmVentas.ADOQuery1.Open;

   FrmVentas.rptVentas.Preview;

   frmVentas.Free;

end;
//****************************************************************************//
procedure TfrmReporteComprasVentas.FormCreate(Sender: TObject);
var
   sql:string;
begin

   sql:='select MONTH(conf_sistema.DIAFISCAL) as mes,'
   +'YEAR(conf_sistema.DIAFISCAL) as ano, iva from conf_sistema';
   PQueryADO(ModuloBD.qSS_DiaFiscal,sql,'o','consulta dia fiscal');

   gIVA:=ModuloBD.qSS_DiaFiscal.FieldByName('iva').asinteger;
   cboMes.ItemIndex:=ModuloBD.qSS_DiaFiscal.FieldByName('mes').asinteger-1;
   txtAno.Text:=ModuloBD.qSS_DiaFiscal.FieldByName('ano').asstring;
end;

end.
