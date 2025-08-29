unit UComprasVentas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, QuickRpt, Data.Win.ADODB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmReporteComprasVentas = class(TForm)
    grpPrincipal: TGroupBox;
    lblMes: TLabel;
    lblAno: TLabel;
    cboMes: TComboBox;
    txtAno: TEdit;
    btnCompras: TcxButton;
    btnCancelar: TcxButton;
    ADOQuery1: TADOQuery;
    SaveDialog1: TSaveDialog;
    qSS_DiaFiscal: TADOQuery;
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

var
  gIVA: integer;

implementation

uses DmBD, shared;

{$R *.DFM}


procedure TfrmReporteComprasVentas.txtAnoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(Key) in [48 .. 57, 8]) then
    Key := chr(0);
end;


procedure TfrmReporteComprasVentas.btnComprasClick(Sender: TObject);
var

  mes, ano, linea, sql, Nombrearchivo, NombreLog : string;

  Arch, Arch2: TextFile;

begin

   if cboMes.Text = '' then begin

      Application.MessageBox('¡Ingrese el mes!', 'Error', + MB_OK + MB_ICONEXCLAMATION);
      cboMes.Setfocus;
      exit;

   end;

   if txtAno.Text = '' then begin

      Application.MessageBox('¡Ingrese el año!', 'Error', + MB_OK + MB_ICONEXCLAMATION);
      txtAno.Setfocus;
      exit;

   end;

   // MES
   mes := IntToStr(cboMes.ItemIndex + 1);

   // AÑO
   ano := trim(txtAno.Text);

   // facturas

   sql := 'SELECT factura.FECHA, factura.NFACTURA, concat(''FACTURA: '',upper(proveedor.NOMBRE)) as nombre, proveedor.RUT, proveedor.DV, '
        + 'ROUND(factura.TOTAL,0) as A, '
        + 'ROUND(factura.IMP1,0) as B, '
        + 'ROUND(factura.IMP2,0) as C, '
        + 'ROUND(factura.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
        + 'FROM '
        + 'factura inner join proveedor on '
        + 'factura.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
        + 'WHERE '
        + 'MONTH(factura.FECHA)=''' + mes + ''' AND YEAR(factura.FECHA)=''' + ano + ''' '
        + ' UNION ALL '
        + 'SELECT facturahist.FECHA, facturahist.NFACTURA, concat(''FACTURA: '',upper(proveedor.NOMBRE)) as nombre, proveedor.RUT, proveedor.DV, '
        + 'ROUND(facturahist.TOTAL,0) as A, '
        + 'ROUND(facturahist.IMP1,0) as B, '
        + 'ROUND(facturahist.IMP2,0) as C, '
        + 'ROUND(facturahist.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
        + 'FROM '
        + 'facturahist inner join proveedor on '
        + 'facturahist.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
        + 'WHERE '
        + 'MONTH(facturahist.FECHA)=''' + mes + ''' AND YEAR(facturahist.FECHA)=''' + ano + ''' '

        // boletas de compras

        + ' UNION ALL '
        + 'SELECT b.FECHA_compra as fecha, b.numero_boleta, concat(''BOLETA: '',upper(p.NOMBRE)) as nombre, p.RUT, p.DV, '
        + 'ROUND(b.total,0) as A, '
        + 'ROUND(b.IMP1,0) as B, '
        + 'ROUND(b.IMP2,0) as C, '
        + 'ROUND(b.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
        + 'FROM boleta_compra b inner join proveedor p on b.id_proveedor=p.id_proveedor '
        + 'WHERE MONTH(b.fecha_compra)=''' + mes + ''' AND YEAR(b.fecha_compra)=''' + ano + ''' '
        + ' UNION ALL '
        + 'SELECT b.FECHA_compra as fecha, b.numero_boleta, concat(''BOLETA: '',upper(p.NOMBRE)) as nombre, p.RUT, p.DV, '
        + 'ROUND(b.total,0) as A, '
        + 'ROUND(b.IMP1,0) as B, '
        + 'ROUND(b.IMP2,0) as C, '
        + 'ROUND(b.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) as D '
        + 'FROM boleta_compra_hist b inner join proveedor p on b.id_proveedor=p.id_proveedor '
        + 'WHERE MONTH(b.fecha_compra)=''' + mes + ''' AND YEAR(b.fecha_compra)=''' + ano + ''' '

        // guias

        + ' UNION ALL '
        + 'select g.FECHA, g.NGUIA, concat(''GUIA: '',upper(p.NOMBRE)) as nombre, p.RUT, p.DV, (select sum(cantidad2*precio2) as total '
        + 'from detalle_guia d where d.ID_GUIA=g.id_guia) as A, '
        + '(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto1/100)) as iva from detalle_guia d, articulo a '
        + 'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) as B, '
        + '(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto2/100)) as ila from detalle_guia d, articulo a '
        + 'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) as C, '
        + '(select sum(cantidad2*precio2) as total from detalle_guia d where d.ID_GUIA=g.id_guia) + '
        + '(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto1/100)) as iva from detalle_guia d, articulo a '
        + 'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) + '
        + '(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto2/100)) as ila from detalle_guia d, articulo a '
        + 'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) AS D '
        + 'FROM guia g inner join proveedor p on g.ID_PROVEEDOR=p.ID_PROVEEDOR '
        + 'WHERE MONTH(g.FECHA)=''' + mes + ''' AND YEAR(g.FECHA)=''' + ano + ''' and g.estado <> ''A'' '

        // guiahist

        + ' UNION ALL '
        + 'select g.FECHA, g.NGUIA, concat(''GUIA: '',upper(p.NOMBRE)) as nombre, p.RUT, p.DV, (select sum(cantidad2*precio2) as total '
        + 'from detalle_guiahist d where d.ID_GUIA=g.id_guia) as A,'
        + '(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto1/100)) as iva from detalle_guiahist d, articulo a '
        + 'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) as B, '
        + '(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto2/100)) as ila from detalle_guiahist d, articulo a '
        + 'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) as C, '
        + '(select sum(cantidad2*precio2) as total from detalle_guiahist d where d.ID_GUIA=g.id_guia) + '
        + '(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto1/100)) as iva from detalle_guiahist d, articulo a '
        + 'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) + '
        + '(select SUM((d.CANTIDAD2*d.precio2)*(a.impuesto2/100)) as ila from detalle_guiahist d, articulo a '
        + 'where d.id_articulo=a.ID_ARTICULO and d.id_guia=g.id_guia) AS D '
        + 'FROM guiahist g inner join proveedor p on g.ID_PROVEEDOR=p.ID_PROVEEDOR '
        + 'WHERE MONTH(g.FECHA)=''' + mes + ''' AND YEAR(g.FECHA)=''' + ano + ''' and g.estado <> ''A'' '

        // nota credito

        + ' UNION ALL '
        + 'SELECT nota_credito.NC_FECHA, nota_credito.NC_NDOCTO, concat(''N.C.: '',upper(proveedor.NOMBRE)) as nombre, proveedor.rut, proveedor.dv, '
        + 'ROUND(sum(detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA)),2)*-1 AS A, '
        + 'ROUND(sum((detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO1/100)),2)*-1 AS B, '
        + 'ROUND(sum((detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO2/100)),2)*-1 AS C, '
        + 'ROUND(sum(detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA)),2)*-1 + '
        + 'ROUND(sum((detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO1/100)),2)*-1 + '
        + 'ROUND(sum((detalle_nc.dnc_PrecioUnit*(detalle_nc.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO2/100)),2)*-1 AS D '
        + 'FROM nota_credito Inner Join detalle_nc ON nota_credito.ID_NOTACREDITO = detalle_nc.ID_NOTACREDITO AND nota_credito.NC_CLASE = 5 Inner Join articulo '
        + 'ON detalle_nc.ID_articulo = articulo.ID_ARTICULO Inner Join proveedor ON proveedor.id_proveedor = nota_credito.ID_PROVEEDOR '
        + 'inner join conversion_unid cu ON detalle_nc.ID_articulo = cu.id_articulo '
        + 'WHERE (nota_credito.NC_CLASE = 5 or nota_credito.NC_CLASE =  6) and  '
        + 'MONTH(nota_credito.NC_FECHA)=''' + mes + ''' AND YEAR(nota_credito.NC_FECHA)=''' + ano + ''''
        + ' group by proveedor.NOMBRE, proveedor.rut, proveedor.dv, nota_credito.NC_FECHA, nota_credito.NC_NDOCTO '
        + ' UNION ALL '
        + 'SELECT nota_credito_hist.NC_FECHA, nota_credito_hist.NC_NDOCTO, concat(''N.C.: '',upper(proveedor.NOMBRE)) as nombre, proveedor.rut, proveedor.dv, '
        + 'ROUND(sum(detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA)),2)*-1 AS A, '
        + 'ROUND(sum((detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO1/100)),2)*-1 AS B, '
        + 'ROUND(sum((detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO2/100)),2)*-1 AS C, '
        + 'ROUND(sum(detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA)),2)*-1 + '
        + 'ROUND(sum((detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO1/100)),2)*-1 + '
        + 'ROUND(sum((detalle_nc_hist.dnc_PrecioUnit*(detalle_nc_hist.dnc_cantidad*cu.INVXCOMPRA))*(articulo.IMPUESTO2/100)),2)*-1 AS D '
        + 'FROM nota_credito_hist Inner Join detalle_nc_hist ON nota_credito_hist.ID_NOTACREDITO = detalle_nc_hist.ID_NOTACREDITO '
        + 'AND nota_credito_hist.NC_CLASE = 5 Inner Join articulo ON detalle_nc_hist.ID_articulo = articulo.ID_ARTICULO '
        + 'Inner Join proveedor ON proveedor.id_proveedor = nota_credito_hist.ID_PROVEEDOR '
        + 'inner join conversion_unid cu ON detalle_nc_hist.ID_articulo = cu.id_articulo '
        + 'WHERE (nota_credito_hist.NC_CLASE =  5 or nota_credito_hist.NC_CLASE =  6) '
        + 'and  MONTH(nota_credito_hist.NC_FECHA)=''' + mes + ''' AND YEAR(nota_credito_hist.NC_FECHA)=''' + ano + ''''
        + ' group by proveedor.NOMBRE, proveedor.rut, proveedor.dv, nota_credito_hist.NC_FECHA, nota_credito_hist.NC_NDOCTO';

   NombreLog := ExtractFilePath(ParamStr(0)) + 'LibroCompras.txt';
   AssignFile(Arch, NombreLog);
      {$I-}
   system.append(Arch);
      {$I+}

   if   IOResult <> 0
   then Rewrite(Arch);

   Writeln(Arch, sql);
   CloseFile(Arch);

   ADOQuery1.sql.Clear;
   ADOQuery1.sql.Add(sql);
   ADOQuery1.Open;

   if SaveDialog1.Execute then begin

      Nombrearchivo := SaveDialog1.FileName;

      AssignFile(Arch2, Nombrearchivo);
         {$I-}
      system.append(Arch2);
         {$I+}

      if IOResult <> 0 then
        Rewrite(Arch2);

      ADOQuery1.First;

      while not ADOQuery1.eof do begin

         linea := FormatDateTime('YYYY-MM-DD', ADOQuery1.FieldByName('fecha').AsDateTime) + ';'
                + ADOQuery1.FieldByName('nfactura').AsString + ';'
                + ADOQuery1.FieldByName('nombre').AsString + ';'
                + ADOQuery1.FieldByName('rut').AsString + '-' + ADOQuery1.FieldByName('dv').AsString + ';'
                + ADOQuery1.FieldByName('A').AsString + ';'
                + ADOQuery1.FieldByName('B').AsString + ';'
                + ADOQuery1.FieldByName('C').AsString + ';'
                + ADOQuery1.FieldByName('D').AsString;

         Writeln(Arch2, linea);

         ADOQuery1.Next;

      end;

      CloseFile(Arch2);

      ShowMessage('Se genero el arhcivo: ' + Nombrearchivo);

   end;

end;

procedure TfrmReporteComprasVentas.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmReporteComprasVentas.btnVentasClick(Sender: TObject);
var
  sql, s, fecha, filtro_facturas, filtro_boletas, filtro_nota_credito,
    filtro_nota_debito, ano, mes: string;
  tot_nulas: real;
begin

end;

procedure TfrmReporteComprasVentas.FormCreate(Sender: TObject);
var
  sql: string;
begin

  sql := 'select MONTH(conf_sistema.DIAFISCAL) as mes, YEAR(conf_sistema.DIAFISCAL) as ano, iva from conf_sistema';
  PQueryADO(qSS_DiaFiscal, sql, 'o', 'consulta dia fiscal');

  gIVA             := qSS_DiaFiscal.FieldByName('iva').asinteger;
  cboMes.ItemIndex := qSS_DiaFiscal.FieldByName('mes').asinteger - 1;
  txtAno.Text      := qSS_DiaFiscal.FieldByName('ano').AsString;

end;

end.
