unit UFrmFiltroKardex;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls, UFrmRptKardex, DBCtrls,
  Calendar, System.Variants,
  Mask, ComCtrls, decgral, QRExport, Vcl.OleServer, ExcelXP, Data.Win.ADODB,
  QuickRpt, Excel2000;

type
  TFrmFiltroKardex = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    cbxarticulo: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Hola: TButton;
    Panel5: TPanel;
    cbx_Borigen: TDBLookupComboBox;
    DataSource3: TDataSource;
    DataSource4: TDataSource;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    QryArticulo: TADOQuery;
    qBodega: TADOQuery;
    qBOrigen: TADOQuery;
    qBOrigenid_bodega: TIntegerField;
    qBOrigennombre: TWideStringField;
    qBDestino: TADOQuery;
    IntegerField2: TIntegerField;
    WideStringField1: TWideStringField;
    qrc_RepKardex: TQRCompositeReport;
    chk_pdf: TCheckBox;
    QryArticuloid_articulo: TAutoIncField;
    QryArticulonombre: TWideStringField;
    Label3: TLabel;
    Label4: TLabel;
    chk_bodega: TCheckBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure qrc_RepKardexAddReports(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chk_excelClick(Sender: TObject);
    procedure chk_pdfClick(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroKardex: TFrmFiltroKardex;
  d: Integer;

implementation

uses DmBD, shared, UFrmFirma, UFrmAyuda;

{$R *.DFM}

procedure TFrmFiltroKardex.Button1Click(Sender: TObject);
var
  Fila: Integer;
  bodegatemp, Fechas, s, BDestino, BOrigen, filtrobodega, filtrobodega2: string;
  PdfFile, ExcelFile: string;
  XLSfilter: TQRExcelFilter;
  Hoja: _WorkSheet;
  sumentrada, sumsalida, sumcosto, SubTotal, Total: real;
  SaldoInicial, CostoInicial: real;

  Arch: TextFile;
  NombreLog: String;
begin

  if cbxarticulo.Text = '' then
  begin
    ShowMessage('Debe Seleccionar un Artículo para poder emitir el reporte.');
    cbxarticulo.SetFocus;
    exit;
  end;
  { else if cbx_Borigen.Text = '' then
    begin
    ShowMessage('Debe Seleccionar una Bodega para poder emitir el reporte.');
    cbx_Borigen.SetFocus;
    exit;
    end; }

  Application.CreateForm(TFrmRptKardex, FrmRptKardex);

  if chk_bodega.Checked then
  begin
    filtrobodega := ' AND d.id_bodega=' + inttostr(cbx_Borigen.KeyValue);
    filtrobodega2 := ' AND id_bodega=' + inttostr(cbx_Borigen.KeyValue);
  end
  else
  begin
    filtrobodega := ' ';
    filtrobodega2 := ' ';
  end;

  FrmRptKardex.ADOQuery1.SQL.Clear;

  // Saldo Inicial
  FrmRptKardex.ADOQuery2.Close;
  FrmRptKardex.ADOQuery2.SQL.Clear;
  FrmRptKardex.ADOQuery2.SQL.add('SELECT  * FROM');
  FrmRptKardex.ADOQuery2.SQL.add('(SELECT  ' + QuotedStr('Saldo inicial') +
    'AS mov, 0 AS nro_docto, round(d.saldo,2) AS entrada,0 AS salida,');
  // FrmRptKardex.ADOQuery2.SQL.add
  // ('round(d.costounit,2) AS costo,d.ID_articulo,d.ID_BODEGA,' +
  // 'm.fecha,b.NOMBRE AS bodega,id_detmovart,cant,mov as Movimiento ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('round(((d.preciounit*0.19)+d.costounit),2) AS costo,d.ID_articulo,d.ID_BODEGA,'
    + 'm.fecha,b.NOMBRE AS bodega,id_detmovart,cant,mov as Movimiento ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('FROM detmovart d INNER JOIN movart m ON m.id_mov=d.id_mov ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery2.SQL.add('WHERE m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.ID_articulo=' + inttostr(cbxarticulo.KeyValue) + filtrobodega);
  FrmRptKardex.ADOQuery2.SQL.add('UNION');
  FrmRptKardex.ADOQuery2.SQL.add('SELECT  ' + QuotedStr('Saldo inicial') +
    ' AS mov, 0 AS nro_docto, round(d.saldo,2) AS entrada,0 AS salida,');
  FrmRptKardex.ADOQuery2.SQL.add
    ('round(d.costounit,2) AS costo,d.ID_articulo,d.ID_BODEGA,' +
    'm.fecha, b.nombre AS bodega, id_detmovart,cant,mov as Movimiento ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('FROM detmovart d INNER JOIN movart m ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery2.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery2.SQL.add('WHERE m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.ID_articulo=' + inttostr(cbxarticulo.KeyValue) + filtrobodega);
  FrmRptKardex.ADOQuery2.SQL.add(') AS saldo  ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('group by bodega,mov,fecha,entrada,nro_docto,salida,costo,ID_articulo,' +
    'ID_BODEGA,id_detmovart,cant,Movimiento');

  FrmRptKardex.ADOQuery2.SQL.add('UNION');

  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery2.SQL.add('SELECT  * FROM');
  FrmRptKardex.ADOQuery2.SQL.add('(SELECT  ' + QuotedStr('Saldo inicial') +
    'AS mov, 0 AS nro_docto, round(d.saldo,2) AS entrada,0 AS salida,');
  // FrmRptKardex.ADOQuery2.SQL.add
  // ('round(d.costounit,2) AS costo,d.ID_articulo,d.ID_BODEGA,' +
  // 'm.fecha,b.NOMBRE AS bodega,id_detmovart,cant,mov as Movimiento ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('round(((d.preciounit*0.19)+d.costounit),2) AS costo,d.ID_articulo,d.ID_BODEGA,'
    + 'm.fecha,b.NOMBRE AS bodega,id_detmovart,cant,mov as Movimiento ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('FROM detmovart_hist d INNER JOIN movart_hist m ON m.id_mov=d.id_mov ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery2.SQL.add('WHERE m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.ID_articulo=' + inttostr(cbxarticulo.KeyValue) + filtrobodega);
  FrmRptKardex.ADOQuery2.SQL.add('UNION');
  FrmRptKardex.ADOQuery2.SQL.add('SELECT  ' + QuotedStr('Saldo inicial') +
    ' AS mov, 0 AS nro_docto, round(d.saldo,2) AS entrada,0 AS salida,');
  FrmRptKardex.ADOQuery2.SQL.add
    ('round(d.costounit,2) AS costo,d.ID_articulo,d.ID_BODEGA,' +
    'm.fecha, b.nombre AS bodega, id_detmovart,cant,mov as Movimiento ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('FROM detmovart_hist d INNER JOIN movart_hist m ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery2.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery2.SQL.add('WHERE m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.ID_articulo=' + inttostr(cbxarticulo.KeyValue) + filtrobodega);
  FrmRptKardex.ADOQuery2.SQL.add(') AS saldo  ');
  FrmRptKardex.ADOQuery2.SQL.add
    ('group by bodega,mov,fecha,entrada,nro_docto,salida,costo,ID_articulo,' +
    'ID_BODEGA,id_detmovart,cant,Movimiento');

  FrmRptKardex.ADOQuery2.SQL.add('order by bodega,fecha,id_detmovart');
  FrmRptKardex.ADOQuery2.SQL.Text;
  FrmRptKardex.ADOQuery2.open;
  FrmRptKardex.ADOQuery2.First;

  FrmRptKardex.qryexecute.Close;
  FrmRptKardex.qryexecute.SQL.Text := 'delete from rptkardexsaldosini ';
  FrmRptKardex.qryexecute.ExecSQL;

  FrmRptKardex.QryRptKardexSaldoIni.Close;
  FrmRptKardex.QryRptKardexSaldoIni.open;
  bodegatemp := '';
  while not FrmRptKardex.ADOQuery2.eof do
  begin

    if bodegatemp <> FrmRptKardex.ADOQuery2.FieldByName('bodega').AsString then
    begin
      if FrmRptKardex.ADOQuery2.FieldByName('Movimiento').AsInteger = 1 then
        SaldoInicial := FrmRptKardex.ADOQuery2.FieldByName('entrada').AsFloat -
          FrmRptKardex.ADOQuery2.FieldByName('Cant').AsFloat
      else
        SaldoInicial := FrmRptKardex.ADOQuery2.FieldByName('entrada').AsFloat +
          FrmRptKardex.ADOQuery2.FieldByName('Cant').AsFloat;

      CostoInicial := FrmRptKardex.ADOQuery2.FieldByName('costo').AsFloat *
        SaldoInicial;

      FrmRptKardex.QryRptKardexSaldoIni.Append;
      FrmRptKardex.QryRptKardexSaldoInimov.AsString := 'Saldo inicial';
      FrmRptKardex.QryRptKardexSaldoInibodega.AsString :=
        FrmRptKardex.ADOQuery2.FieldByName('bodega').AsString;
      FrmRptKardex.QryRptKardexSaldoInicosto.AsFloat := CostoInicial;
      FrmRptKardex.QryRptKardexSaldoIninro_docto.AsInteger :=
        FrmRptKardex.ADOQuery2.FieldByName('nro_docto').AsInteger;
      FrmRptKardex.QryRptKardexSaldoInientrada.AsFloat := SaldoInicial;
      FrmRptKardex.QryRptKardexSaldoInisalida.AsFloat :=
        FrmRptKardex.ADOQuery2.FieldByName('salida').AsFloat;
      FrmRptKardex.QryRptKardexSaldoInifecha.AsDateTime :=
        FrmRptKardex.ADOQuery2.FieldByName('fecha').AsDateTime;
      FrmRptKardex.QryRptKardexSaldoIniid_bodega.AsInteger :=
        FrmRptKardex.ADOQuery2.FieldByName('id_bodega').AsInteger;
      FrmRptKardex.QryRptKardexSaldoIniid_articulo.AsInteger :=
        FrmRptKardex.ADOQuery2.FieldByName('id_articulo').AsInteger;
      FrmRptKardex.QryRptKardexSaldoIni.Post;

      bodegatemp := FrmRptKardex.ADOQuery2.FieldByName('bodega').AsString;
    end;

    FrmRptKardex.ADOQuery2.Next;
  end;

  /// ///////////
  FrmRptKardex.ADOQuery1.SQL.add
    ('select mov,nro_docto,entrada,salida,costo,fecha,bodega from rptkardexsaldosini');
  FrmRptKardex.ADOQuery1.SQL.add('where id_articulo=' +
    inttostr(cbxarticulo.KeyValue) + filtrobodega2);
  // FrmRptKardex.ADOQuery1.SQL.add('order by bodega');

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // FrmRptKardex.ADOQuery1.SQL.add('SELECT distinct concat(mh.tipo_docto,' +
  // QuotedStr(' (') + ',mh.id_mesa,' + QuotedStr(') ') +
  // ',v.DESC_PROD) AS mov,mh.NUMERO_FOLIO AS nro_doc,0 AS entrada, SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cantidad) AS salida,');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT distinct concat(' + QuotedStr('Boleta')
    + ',' + QuotedStr(' (') + ',mh.id_mesa,' + QuotedStr(') ') +
    ',v.DESC_PROD) AS mov,mh.NUMERO_FOLIO AS nro_doc,0 AS entrada, SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cantidad) AS salida,');
  FrmRptKardex.ADOQuery1.SQL.add
    ('round(sum(((d.preciounit*0.19)+d.costounit)*v.cantidad*ri.CANTIDAD/cu.recetaxinv),2) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('mh.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM receta_ingrediente ri');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA     ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA     ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN ventahist v ON p.ID_PRODUCTO=v.ID_PRODUCTO  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN mesahist mh ON v.ID_MESA = mh.ID_MESA      ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN fpago_mesahist f ON mh.id_mesa= f.ID_MESA  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart d ON d.ID_articulo = ri.ID_ARTICULO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN movart m ON d.ID_mov = m.id_mov          ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=' +
    inttostr(cbxarticulo.KeyValue));
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE mh.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND f.tipo_pago not LIKE ' + QuotedStr('%HABITACION%') +
    ' AND m.fecha BETWEEN ' + QuotedStr(FechaBD(desde.Date)) + ' AND ' +
    QuotedStr(FechaBD(hasta.Date)) + ' AND');
  FrmRptKardex.ADOQuery1.SQL.add('ri.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) + ' AND m.tipo=10 ' + filtrobodega);
  FrmRptKardex.ADOQuery1.SQL.add
    ('GROUP BY  mh.tipo_docto,mh.id_mesa,mh.NUMERO_FOLIO,v.DESC_PROD,mh.fecha,b.NOMBRE,m.id_mov ');

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT distinct concat(' + QuotedStr('Boleta')
    + ',' + QuotedStr(' (') + ',mh.id_mesa,' + QuotedStr(') ') +
    ',v.DESC_PROD) AS mov,mh.NUMERO_FOLIO AS nro_doc,0 AS entrada, SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cantidad) AS salida,');
  FrmRptKardex.ADOQuery1.SQL.add
    ('round(sum(((d.preciounit*0.19)+d.costounit)*v.cantidad*ri.CANTIDAD/cu.recetaxinv),2) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('mh.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM receta_ingrediente ri');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA     ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA     ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN ventahist v ON p.ID_PRODUCTO=v.ID_PRODUCTO  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN mesahist mh ON v.ID_MESA = mh.ID_MESA      ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN fpago_mesahist f ON mh.id_mesa= f.ID_MESA  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON d.ID_articulo = ri.ID_ARTICULO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN movart_hist m ON d.ID_mov = m.id_mov          ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=' +
    inttostr(cbxarticulo.KeyValue));
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE mh.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND f.tipo_pago not LIKE ' + QuotedStr('%HABITACION%') +
    ' AND m.fecha BETWEEN ' + QuotedStr(FechaBD(desde.Date)) + ' AND ' +
    QuotedStr(FechaBD(hasta.Date)) + ' AND');
  FrmRptKardex.ADOQuery1.SQL.add('ri.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) + ' AND m.tipo=10 ' + filtrobodega);
  FrmRptKardex.ADOQuery1.SQL.add
    ('GROUP BY  mh.tipo_docto,mh.id_mesa,mh.NUMERO_FOLIO,v.DESC_PROD,mh.fecha,b.NOMBRE,m.id_mov ');

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // Query para Eventos
  FrmRptKardex.ADOQuery1.SQL.add(' SELECT distinct concat(' +
    QuotedStr('Evento') + QuotedStr(' (') + ',d.id_mov,' + QuotedStr(')') +
    ') AS Mov, d.id_mov AS nro_docto, 0 AS entrada,SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cantidad) AS salida,');
  FrmRptKardex.ADOQuery1.SQL.add
    ('round(sum(((d.preciounit*0.19)+d.costounit)*v.cantidad*ri.CANTIDAD/cu.recetaxinv),2) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('v.FECHA, b.nombre AS bodega ');
  FrmRptKardex.ADOQuery1.SQL.add('FROM receta_ingrediente ri ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN ventahist_eventos v ON p.ID_PRODUCTO=v.ID_PRODUCTO ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart d ON d.ID_articulo = ri.ID_ARTICULO ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN movart m ON d.ID_mov = m.id_mov AND v.id_mov=m.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=' +
    inttostr(cbxarticulo.KeyValue));
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA ');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE v.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(desde.Date)) +
    ' AND ri.id_articulo=' + inttostr(cbxarticulo.KeyValue) + ' AND ');
  FrmRptKardex.ADOQuery1.SQL.add('m.tipo=86 AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(desde.Date)) +
    filtrobodega);
  FrmRptKardex.ADOQuery1.SQL.add
    ('GROUP BY  d.id_mov,v.fecha,b.nombre,m.id_mov');

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // Query para Eventos  detmvart hist
  FrmRptKardex.ADOQuery1.SQL.add(' SELECT distinct concat(' +
    QuotedStr('Evento') + QuotedStr(' (') + ',d.id_mov,' + QuotedStr(')') +
    ') AS Mov, d.id_mov AS nro_docto, 0 AS entrada,SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cantidad) AS salida,');
  FrmRptKardex.ADOQuery1.SQL.add
    ('round(sum(((d.preciounit*0.19)+d.costounit)*v.cantidad*ri.CANTIDAD/cu.recetaxinv),2) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('v.FECHA, b.nombre AS bodega ');
  FrmRptKardex.ADOQuery1.SQL.add('FROM receta_ingrediente ri ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN ventahist_eventos v ON p.ID_PRODUCTO=v.ID_PRODUCTO ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON d.ID_articulo = ri.ID_ARTICULO ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN movart_hist m ON d.ID_mov = m.id_mov AND v.id_mov=m.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=' +
    inttostr(cbxarticulo.KeyValue));
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA ');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE v.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(desde.Date)) +
    ' AND ri.id_articulo=' + inttostr(cbxarticulo.KeyValue) + ' AND ');
  FrmRptKardex.ADOQuery1.SQL.add('m.tipo=86 AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(desde.Date)) +
    filtrobodega);
  FrmRptKardex.ADOQuery1.SQL.add
    ('GROUP BY  d.id_mov,v.fecha,b.nombre,m.id_mov');

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT distinct concat(' + QuotedStr('Hab. ')
    + ', mh.id_mesa,' + QuotedStr(' (') + ',v.DESC_PROD,' + QuotedStr(')') +
    ') AS mov,mh.id_mesa AS nro_doc,0 AS entrada, SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cantidad) AS salida,');
  FrmRptKardex.ADOQuery1.SQL.add
    ('round(sum(((d.preciounit*0.19)+d.costounit)*v.cantidad*ri.CANTIDAD/cu.recetaxinv),2) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('mh.fecha, b.nombre AS bodega ');
  FrmRptKardex.ADOQuery1.SQL.add('FROM receta_ingrediente ri ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN ventahist v ON p.ID_PRODUCTO=v.ID_PRODUCTO ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN mesahist mh ON v.ID_MESA = mh.ID_MESA     ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN fpago_mesahist f ON mh.id_mesa= f.ID_MESA   ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart d ON d.ID_articulo = ri.ID_ARTICULO ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN movart m ON d.ID_mov = m.id_mov        ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=' +
    inttostr(cbxarticulo.KeyValue));
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE mh.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND f.tipo_pago LIKE ' + QuotedStr('%HABITACION%') +
    ' AND m.fecha BETWEEN ' + QuotedStr(FechaBD(desde.Date)) + ' AND ' +
    QuotedStr(FechaBD(hasta.Date)));
  FrmRptKardex.ADOQuery1.SQL.add('AND m.tipo=10 AND d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) + filtrobodega);
  FrmRptKardex.ADOQuery1.SQL.add
    ('GROUP BY  mh.id_mesa,mh.NUMERO_FOLIO,v.DESC_PROD,mh.fecha,b.NOMBRE,m.id_mov ');

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // detmovart_hist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT distinct concat(' + QuotedStr('Hab. ')
    + ', mh.id_mesa,' + QuotedStr(' (') + ',v.DESC_PROD,' + QuotedStr(')') +
    ') AS mov,mh.id_mesa AS nro_doc,0 AS entrada, SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cantidad) AS salida,');
  FrmRptKardex.ADOQuery1.SQL.add
    ('round(sum(((d.preciounit*0.19)+d.costounit)*v.cantidad*ri.CANTIDAD/cu.recetaxinv),2) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('mh.fecha, b.nombre AS bodega ');
  FrmRptKardex.ADOQuery1.SQL.add('FROM receta_ingrediente ri ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN ventahist v ON p.ID_PRODUCTO=v.ID_PRODUCTO ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN mesahist mh ON v.ID_MESA = mh.ID_MESA     ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN fpago_mesahist f ON mh.id_mesa= f.ID_MESA   ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON d.ID_articulo = ri.ID_ARTICULO ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN movart_hist m ON d.ID_mov = m.id_mov        ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=' +
    inttostr(cbxarticulo.KeyValue));
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE mh.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND f.tipo_pago LIKE ' + QuotedStr('%HABITACION%') +
    ' AND m.fecha BETWEEN ' + QuotedStr(FechaBD(desde.Date)) + ' AND ' +
    QuotedStr(FechaBD(hasta.Date)));
  FrmRptKardex.ADOQuery1.SQL.add('AND m.tipo=10 AND d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) + filtrobodega);
  FrmRptKardex.ADOQuery1.SQL.add
    ('GROUP BY  mh.id_mesa,mh.NUMERO_FOLIO,v.DESC_PROD,mh.fecha,b.NOMBRE,m.id_mov ');

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('FACTURA (') +
    ',f.nfactura,' + QuotedStr(')') +
    ') AS Mov, fi.ID_INVENTARIO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m   ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart d ON m.id_mov=d.id_mov                                                      ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN factura f ON m.id_mov = f.ID_MOV                                                       ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON f.ID_FACTURA = fi.ID_DOCUMENTO                                  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (1,9) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''%Factura%'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // detmovart hist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('FACTURA (') +
    ',f.nfactura,' + QuotedStr(')') +
    ') AS Mov, fi.ID_INVENTARIO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m   ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov                                                      ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN factura f ON m.id_mov = f.ID_MOV                                                       ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON f.ID_FACTURA = fi.ID_DOCUMENTO                                  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (1,9) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''%Factura%'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('GUIA (') +
    ',g.NGUIA,' + QuotedStr(')') +
    ') AS Mov, fi.ID_INVENTARIO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN guia g ON m.id_mov = g.ID_MOV');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON g.ID_guia = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (4,41) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''%Guia%'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // detmovart_hist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('GUIA (') +
    ',g.NGUIA,' + QuotedStr(')') +
    ') AS Mov, fi.ID_INVENTARIO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN guia g ON m.id_mov = g.ID_MOV');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON g.ID_guia = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (4,41) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''%Guia%'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('FACTURA (') +
    ',f.nfactura,' + QuotedStr(')') +
    ') AS Mov, fi.ID_INVENTARIO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN facturahist f ON m.id_mov = f.ID_MOV ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON f.ID_FACTURA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (1,9) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''%Factura%'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // detmovart_hist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('FACTURA (') +
    ',f.nfactura,' + QuotedStr(')') +
    ') AS Mov, fi.ID_INVENTARIO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN facturahist f ON m.id_mov = f.ID_MOV ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON f.ID_FACTURA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (1,9) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''%Factura%'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('GUIA (') +
    ',g.NGUIA,' + QuotedStr(')') +
    ') AS Mov, fi.ID_INVENTARIO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart d ON m.id_mov=d.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN guiahist g ON d.nmov = g.nguia  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON g.ID_guia = fi.ID_DOCUMENTO  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (4,41) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''%Guia%'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('GUIA (') +
    ',g.NGUIA,' + QuotedStr(')') +
    ') AS Mov, fi.ID_INVENTARIO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN guiahist g ON d.nmov = g.nguia  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON g.ID_guia = fi.ID_DOCUMENTO  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (4,41) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''%Guia%'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // transferencia
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso hacia ')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('m.fecha, b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN transferencia t ON m.id_mov=t.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and t.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // transferencia movarthist y detmovarthist

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso hacia ')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('m.fecha, b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN transferencia t ON m.id_mov=t.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and t.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // Consumo Directo
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Consumo directo')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN consumo_directo c ON m.id_mov=c.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON c.ID_CONSUMODIRECTO = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (42) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and c.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // Consumo Directo movarthist y detmovarthist

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Consumo directo')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN consumo_directo c ON m.id_mov=c.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON c.ID_CONSUMODIRECTO = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (42) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and c.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // Consumo Directo historico
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Consumo directo')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN consumo_directo_hist c ON m.id_mov=c.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON c.ID_CONSUMODIRECTO = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (42) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and c.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // Consumo Directo historico movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Consumo directo')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN consumo_directo_hist c ON m.id_mov=c.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON c.ID_CONSUMODIRECTO = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (42) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and c.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso desde ')
    + ',d.borigen) AS Mov, fi.ID_INVENTARIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('m.fecha, b.NOMBRE  as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN transferencia t ON m.id_mov=t.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and t.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso desde ')
    + ',d.borigen) AS Mov, fi.ID_INVENTARIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('m.fecha, b.NOMBRE  as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN transferencia t ON m.id_mov=t.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and t.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=1 ' + filtrobodega);
  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // --nota de pedido
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso hacia ')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('m.fecha, b.NOMBRE  as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m ');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_pedido n ON m.id_mov=n.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.id_pedido = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''Nota de Pedido'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // --nota de pedido movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso hacia ')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('m.fecha, b.NOMBRE  as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_pedido n ON m.id_mov=n.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.id_pedido = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''Nota de Pedido'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso desde ')
    + ',d.borigen) AS Mov, fi.ID_INVENTARIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_pedido n ON m.id_mov=n.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.id_pedido  = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA ');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''Nota de Pedido'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso desde ')
    + ',d.borigen) AS Mov, fi.ID_INVENTARIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,');
  FrmRptKardex.ADOQuery1.SQL.add('m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_pedido n ON m.id_mov=n.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.id_pedido  = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA ');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''Nota de Pedido'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT ' + QuotedStr('Nota de credito ') +
    ' AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,-1*d.cant AS salida, -1*d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add
    ('FROM movart m                                                                                                                                  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart d ON m.id_mov=d.id_mov                                                                                                    ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_credito n ON m.id_mov=n.id_mov                                                                                                 ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.ID_NOTACREDITO = fi.ID_DOCUMENTO                                                                           ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (5) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and n.id_mov = fi.id_mov AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT ' + QuotedStr('Nota de credito ') +
    ' AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,-1*d.cant AS salida, -1*d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add
    ('FROM movart_hist m                                                                                                                                  ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov                                                                                                    ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_credito n ON m.id_mov=n.id_mov                                                                                                 ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.ID_NOTACREDITO = fi.ID_DOCUMENTO                                                                           ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (5) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and n.id_mov = fi.id_mov AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // -- transferencia historica--
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso hacia ')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN transferenciahist t ON m.id_mov=t.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and t.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // -- transferencia historica-- movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso hacia ')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN transferenciahist t ON m.id_mov=t.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and t.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso desde ')
    + ',d.borigen) AS Mov, fi.ID_INVENTARIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN transferenciahist t ON m.id_mov=t.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and t.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso desde ')
    + ',d.borigen) AS Mov, fi.ID_INVENTARIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN transferenciahist t ON m.id_mov=t.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and t.id_mov = fi.ID_MOV AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // --nota de pedido historica
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso hacia ')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_pedido_hist n ON m.id_mov=n.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.id_pedido = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''Nota de Pedido'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // --nota de pedido historica movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso hacia ')
    + ',d.bdestino) AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_pedido_hist n ON m.id_mov=n.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.id_pedido = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''Nota de Pedido'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso desde ')
    + ',d.borigen) AS Mov, fi.ID_INVENTARIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart m');
  FrmRptKardex.ADOQuery1.SQL.add('INNER JOIN detmovart d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_pedido_hist n ON m.id_mov=n.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.id_pedido  = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''Nota de Pedido'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT concat(' + QuotedStr('Traspaso desde ')
    + ',d.borigen) AS Mov, fi.ID_INVENTARIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha , b.NOMBRE as bodega');
  FrmRptKardex.ADOQuery1.SQL.add('FROM movart_hist m');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_pedido_hist n ON m.id_mov=n.id_mov ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.id_pedido  = fi.ID_DOCUMENTO');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (2) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and fi.descripcion LIKE ''Nota de Pedido'' AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');

  FrmRptKardex.ADOQuery1.SQL.add('SELECT ' + QuotedStr('Nota de credito') +
    ' AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,-1*d.cant AS salida, -1*d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add
    ('FROM movart m                                                                                                                             ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart d ON m.id_mov=d.id_mov                                                                                               ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_credito_hist n ON m.id_mov=n.id_mov                                                                                            ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.ID_NOTACREDITO = fi.ID_DOCUMENTO                                                                          ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (5) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and n.id_mov = fi.id_mov AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);

  FrmRptKardex.ADOQuery1.SQL.add('UNION');


  // movarthist y detmovarthist
  FrmRptKardex.ADOQuery1.SQL.add('SELECT ' + QuotedStr('Nota de credito') +
    ' AS Mov, fi.ID_INVENTARIO AS nro_docto, 0 AS entrada,-1*d.cant AS salida, -1*d.Cant* ((d.preciounit*0.19)+d.costounit) AS costo,m.fecha, b.nombre AS bodega');
  FrmRptKardex.ADOQuery1.SQL.add
    ('FROM movart_hist m                                                                                                                             ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov                                                                                               ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN nota_credito_hist n ON m.id_mov=n.id_mov                                                                                            ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN folio_inventario fi ON n.ID_NOTACREDITO = fi.ID_DOCUMENTO                                                                          ');
  FrmRptKardex.ADOQuery1.SQL.add
    ('INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA');
  FrmRptKardex.ADOQuery1.SQL.add('WHERE m.tipo IN (5) and d.id_articulo=' +
    inttostr(cbxarticulo.KeyValue) +
    ' and n.id_mov = fi.id_mov AND m.fecha BETWEEN ' +
    QuotedStr(FechaBD(desde.Date)) + ' AND ' + QuotedStr(FechaBD(hasta.Date)) +
    ' AND d.Mov=-1 ' + filtrobodega);


  FrmRptKardex.ADOQuery1.SQL.add('order by bodega,nro_docto,fecha');
  FrmRptKardex.ADOQuery1.open;
  s := FrmRptKardex.ADOQuery1.SQL.Text;

  NombreLog := ExtractFilePath(ParamStr(0)) + 'Kardex.txt';
  AssignFile(Arch, NombreLog);
{$I-}
  System.Append(Arch);
{$I+}
  if IOResult <> 0 then
    Rewrite(Arch);

  Writeln(Arch, s);
  CloseFile(Arch);

  FrmRptKardex.ADOTable1.open;
  FrmRptKardex.FechaP.caption := 'Desde ' + FormatDateTime('dd-mm-yyyy',
    desde.Date) + ' Hasta ' + FormatDateTime('dd-mm-yyyy', hasta.Date);

  if chk_bodega.Checked then
  begin
    FrmRptKardex.lblbodega.Visible := False;
    FrmRptKardex.QRDBText2.Visible := True;
  end
  else
  begin
    FrmRptKardex.lblbodega.caption := 'TODAS';
    FrmRptKardex.lblbodega.Visible := True;
    FrmRptKardex.QRDBText2.Visible := False;
  end;

  FrmRptKardex.lblcodart.caption := inttostr(cbxarticulo.KeyValue);
  FrmRptKardex.lblnomart.caption := cbxarticulo.Text;

  if chk_pdf.Checked then
  begin

    PdfFile := ExtractFilePath(Application.ExeName) + 'kardexArticulos_' +
      FormatDateTime('yyyymmdd', Date) + '_' + FormatDateTime('hhnnss', time);
    FrmRptKardex.gtPDFEngine1.FileName := PdfFile;
    FrmRptKardex.gtPDFEngine1.Preferences.ShowSetupDialog := False;
    FrmRptKardex.gtQRExportInterface2.Engine := FrmRptKardex.gtPDFEngine1;
    FrmRptKardex.gtQRExportInterface2.RenderDocument
      (FrmRptKardex.QuickRep1, False);
    ShowMessage('Se Genero el Archivo: ' + PdfFile + '.pdf');

  end
  else if chk_excel.Checked then
  begin

    { ExcelFile := ExtractFilePath(Application.ExeName) + 'Informetraspaso_' +
      FormatDateTime('yyyymmdd', Date) + '_' + FormatDateTime('hhnnss', time);
      FrmRptResumenCI.gtExcelEngine1.FileName := ExcelFile;
      FrmRptResumenCI.gtExcelEngine1.Preferences.ShowSetupDialog := false;
      FrmRptResumenCI.gtQRExportInterface1.Engine :=
      FrmRptResumenCI.gtExcelEngine1;
      FrmRptResumenCI.gtQRExportInterface1.RenderDocument
      (FrmRptResumenCI.QuickRep1, false);
      ShowMessage('Se Genero el Archivo: ' + ExcelFile + '.xls'); }
    FormatSettings.ShortDateFormat := 'yyyymmdd';
    Fechas := DatetoStr(Date);
    SaveDialog1.FileName := 'Kardex_Articulos_' + Fechas + '.xls';
    if SaveDialog1.Execute then
    begin
      ExcelFile := SaveDialog1.FileName;
      // Abrimos excel
      Excel.Connect;

      // Creamos un nuevo libro con tres hojas (predeterminado)
      Excel.Workbooks.add(NULL, 0);

      {
        Con esto oculto el archivo que se esta generando
        01/04/2020
        by A.N.
      }
      Excel.Visible[0] := False;

      // Apuntamos a la primera hoja y le cambiamos el nombre
      Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
      Hoja.Name := 'Kardex de Articulos';

      // Generar el encabezado del archivo excel y determino propiedades gráficas
      Hoja.Cells.Item[1, 1] := FrmRptKardex.ADOTable1.FieldByName
        ('nombre').AsString;
      Hoja.Range['A1', 'C1'].MergeCells := True;
      Hoja.Range['A1', 'C1'].Font.Bold := True;
      Hoja.Range['A1', 'C1'].Font.Color := clBlack;
      Hoja.Range['A1', 'C1'].Borders.Color := clBlack;
      Hoja.Range['A1', 'C1'].Interior.Color := clMoneyGreen; // clLime;

      Hoja.Cells.Item[2, 1] := 'Dirección: ' +
        FrmRptKardex.ADOTable1.FieldByName('direccion').AsString;
      Hoja.Range['A2', 'C2'].MergeCells := True;
      Hoja.Range['A2', 'C2'].Font.Bold := True;
      Hoja.Range['A2', 'C2'].Font.Color := clBlack;
      Hoja.Range['A2', 'C2'].Borders.Color := clBlack;
      Hoja.Range['A2', 'C2'].Interior.Color := clMoneyGreen;

      Hoja.Cells.Item[3, 1] := 'Teléfono: ' + FrmRptKardex.ADOTable1.FieldByName
        ('telefono').AsString;;
      Hoja.Range['A3', 'C3'].MergeCells := True;
      Hoja.Range['A3', 'C3'].Font.Bold := True;
      Hoja.Range['A3', 'C3'].Font.Color := clBlack;
      Hoja.Range['A3', 'C3'].Borders.Color := clBlack;
      Hoja.Range['A3', 'C3'].Interior.Color := clMoneyGreen;

      Hoja.Cells.Item[4, 1] := 'Rango de Fechas:  desde ' +
        FormatDateTime(' dd - mm - yyyy ', desde.Date) + ' hasta ' +
        FormatDateTime(' dd - mm - yyyy ', hasta.Date);
      Hoja.Range[' A4 ', 'C4'].MergeCells := True;
      Hoja.Range['A4', 'C4'].Font.Bold := True;
      Hoja.Range['A4', 'C4'].Font.Color := clBlack;
      Hoja.Range['A4', 'C4'].Borders.Color := clBlack;
      Hoja.Range['A4', 'C4'].Interior.Color := clMoneyGreen;

      // TITULO DEL REPORTE
      Hoja.Cells.Item[6, 1] := 'KARDEX DE ARTICULOS';
      Hoja.Range['A6', 'G6'].Font.Bold := True;
      Hoja.Range['A6', 'G6'].Font.Color := clBlack;
      Hoja.Range['A6', 'G6'].MergeCells := True;
      Hoja.Range['A6', 'G6'].Borders.Color := clBlack;
      Hoja.Range['A6', 'G6'].Interior.Color := clMoneyGreen;
      Hoja.Range['A6', 'G6'].HorizontalAlignment := xlCenter;

      // ENCABEZADOS DE LOS DATOS
      Hoja.Cells.Item[7, 1] := 'Bodega';
      Hoja.Range['A7', 'A7'].Font.Bold := True;
      Hoja.Range['A7', 'A7'].Font.Color := clBlack;
      Hoja.Range['A7', 'A7'].Borders.Color := clBlack;
      Hoja.Range['A7', 'A7'].Interior.Color := clMoneyGreen;
      Hoja.Range['A7', 'A7'].HorizontalAlignment := xlCenter;
      Hoja.Range['A7', 'A7'].WrapText := True;

      Hoja.Cells.Item[7, 2] := 'Codigo Art.';
      Hoja.Range['B7', 'B7'].Font.Bold := True;
      Hoja.Range['B7', 'B7'].Font.Color := clBlack;
      Hoja.Range['B7', 'B7'].Borders.Color := clBlack;
      Hoja.Range['B7', 'B7'].Interior.Color := clMoneyGreen;
      Hoja.Range['B7', 'B7'].HorizontalAlignment := xlCenter;
      Hoja.Range['B7', 'B7'].WrapText := True;

      Hoja.Cells.Item[7, 3] := 'Articulo';
      Hoja.Range['C7', 'C7'].Font.Bold := True;
      Hoja.Range['C7', 'C7'].Font.Color := clBlack;
      Hoja.Range['C7', 'C7'].Borders.Color := clBlack;
      Hoja.Range['C7', 'C7'].Interior.Color := clMoneyGreen;
      Hoja.Range['C7', 'C7'].HorizontalAlignment := xlCenter;
      Hoja.Range['C7', 'C7'].WrapText := True;

      Hoja.Cells.Item[7, 4] := 'Mov';
      Hoja.Range['D7', 'D7'].Font.Bold := True;
      Hoja.Range['D7', 'D7'].Font.Color := clBlack;
      Hoja.Range['D7', 'D7'].Borders.Color := clBlack;
      Hoja.Range['D7', 'D7'].Interior.Color := clMoneyGreen;
      Hoja.Range['D7', 'D7'].HorizontalAlignment := xlCenter;
      Hoja.Range['D7', 'D7'].WrapText := True;

      Hoja.Cells.Item[7, 5] := 'Nro. Docto';
      Hoja.Range['E7', 'E7'].Font.Bold := True;
      Hoja.Range['E7', 'E7'].Font.Color := clBlack;
      Hoja.Range['E7', 'E7'].Borders.Color := clBlack;
      Hoja.Range['E7', 'E7'].Interior.Color := clMoneyGreen;
      Hoja.Range['E7', 'E7'].HorizontalAlignment := xlCenter;
      Hoja.Range['E7', 'E7'].WrapText := True;

      Hoja.Cells.Item[7, 6] := 'Entrada';
      Hoja.Range['F7', 'F7'].Font.Bold := True;
      Hoja.Range['F7', 'F7'].Font.Color := clBlack;
      Hoja.Range['F7', 'F7'].Borders.Color := clBlack;
      Hoja.Range['F7', 'F7'].Interior.Color := clMoneyGreen;
      Hoja.Range['F7', 'F7'].HorizontalAlignment := xlCenter;
      Hoja.Range['F7', 'F7'].WrapText := True;

      Hoja.Cells.Item[7, 7] := 'Salida';
      Hoja.Range['G7', 'G7'].Font.Bold := True;
      Hoja.Range['G7', 'G7'].Font.Color := clBlack;
      Hoja.Range['G7', 'G7'].Borders.Color := clBlack;
      Hoja.Range['G7', 'G7'].Interior.Color := clMoneyGreen;
      Hoja.Range['G7', 'G7'].HorizontalAlignment := xlCenter;
      Hoja.Range['g7', 'G7'].WrapText := True;

      Hoja.Cells.Item[7, 8] := 'Costo';
      Hoja.Range['H7', 'H7'].Font.Bold := True;
      Hoja.Range['H7', 'H7'].Font.Color := clBlack;
      Hoja.Range['H7', 'H7'].Borders.Color := clBlack;
      Hoja.Range['H7', 'H7'].Interior.Color := clMoneyGreen;
      Hoja.Range['H7', 'H7'].HorizontalAlignment := xlCenter;
      Hoja.Range['H7', 'H7'].WrapText := True;

      Hoja.Cells.Item[7, 9] := 'Fecha';
      Hoja.Range['I7', 'I7'].Font.Bold := True;
      Hoja.Range['I7', 'I7'].Font.Color := clBlack;
      Hoja.Range['I7', 'I7'].Borders.Color := clBlack;
      Hoja.Range['I7', 'I7'].Interior.Color := clMoneyGreen;
      Hoja.Range['I7', 'I7'].HorizontalAlignment := xlCenter;
      Hoja.Range['I7', 'I7'].WrapText := True;

      // Determinamos los anchos de columnas
      Hoja.Range['A1', 'A1'].ColumnWidth := 12; { 1 }
      Hoja.Range['B1', 'B1'].ColumnWidth := 10; { 2 }
      Hoja.Range['C1', 'C1'].ColumnWidth := 40; { 3 }
      Hoja.Range['D1', 'D1'].ColumnWidth := 50; { 4 }
      Hoja.Range['E1', 'E1'].ColumnWidth := 10; { 5 }
      Hoja.Range['F1', 'F1'].ColumnWidth := 9; { 6 }
      Hoja.Range['G1', 'G1'].ColumnWidth := 9; { 7 }
      Hoja.Range['H1', 'H1'].ColumnWidth := 10; { 8 }
      Hoja.Range['I1', 'I1'].ColumnWidth := 10; { 8 }

      ModuloBD.Q1.Close;
      ModuloBD.Q1.SQL.Clear;
      ModuloBD.Q1.SQL.Text := FrmRptKardex.ADOQuery1.SQL.Text;
      ModuloBD.Q1.open;

      Fila := 8;
      SubTotal := 0;
      Total := 0;
      ModuloBD.Q1.DisableControls;
      while Not(ModuloBD.Q1.eof) do
      begin
        if (Fila mod 2) = 0 then
          Color := clWhite
        else
          Color := clSilver;

        if chk_bodega.Checked then
          Hoja.Cells.Item[Fila, 1] := cbx_Borigen.Text
        else
          Hoja.Cells.Item[Fila, 1] := ModuloBD.Q1.FieldByName('bodega')
            .AsString;

        Hoja.Range['A' + inttostr(Fila), 'A' + inttostr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 2] := inttostr(cbxarticulo.KeyValue);
        Hoja.Range['B' + inttostr(Fila), 'B' + inttostr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 3] := cbxarticulo.Text;
        Hoja.Range['C' + inttostr(Fila), 'C' + inttostr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 4] := ModuloBD.Q1.FieldByName('mov').AsString;
        Hoja.Range['D' + inttostr(Fila), 'D' + inttostr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 5] := ModuloBD.Q1.FieldByName
          ('nro_docto').AsString;
        Hoja.Range['E' + inttostr(Fila), 'E' + inttostr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 6] := ModuloBD.Q1.FieldByName('Entrada').AsString;
        Hoja.Range['F' + inttostr(Fila), 'F' + inttostr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 7] := ModuloBD.Q1.FieldByName('Salida').AsString;
        Hoja.Range['G' + inttostr(Fila), 'G' + inttostr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 8] := FormatFloat('0.000',
          ModuloBD.Q1.FieldByName('Costo').AsFloat);
        Hoja.Range['H' + inttostr(Fila), 'H' + inttostr(Fila)
          ].Interior.Color := Color;

        Hoja.Range['I' + inttostr(Fila), 'I' + inttostr(Fila)
          ].NumberFormat := '@';

        Hoja.Cells.Item[Fila, 9] := FormatDateTime('dd-mm-yyyy',
          ModuloBD.Q1.FieldByName('fecha').AsDateTime);
        Hoja.Range['I' + inttostr(Fila), 'I' + inttostr(Fila)
          ].Interior.Color := Color;

        ModuloBD.Q1.Next;
        Fila := Fila + 1;
      end;

      ModuloBD.Q1.EnableControls;
      Excel.ActiveWorkbook.SaveAs(ExcelFile, EmptyParam, EmptyParam, EmptyParam,
        EmptyParam, EmptyParam, xlNoChange, EmptyParam, EmptyParam, EmptyParam,
        EmptyParam, 0);
      Excel.Quit;
      Excel.Disconnect;
      ShowMessage('Se Genero el Archivo: ' + ExcelFile);
      qrc_RepKardex.Preview;
    end;
  end
  else
  begin
    qrc_RepKardex.Preview;

  end;

  FrmRptKardex.ADOTable1.Close;

end;

procedure TFrmFiltroKardex.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroKardex.chk_bodegaClick(Sender: TObject);
begin
  cbx_Borigen.Enabled := chk_bodega.Checked;
end;

procedure TFrmFiltroKardex.chk_excelClick(Sender: TObject);
begin
  chk_pdf.Checked := False;
end;

procedure TFrmFiltroKardex.chk_pdfClick(Sender: TObject);
begin
  chk_excel.Checked := False;

end;

procedure TFrmFiltroKardex.FormActivate(Sender: TObject);
var
  i: Integer;
begin
  d := 4;
  FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

end;

procedure TFrmFiltroKardex.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TFrmRptKardex, FrmRptKardex);
  desde.Date := Date;
  hasta.Date := Date;

end;

procedure TFrmFiltroKardex.FormShow(Sender: TObject);
begin
  if not QryArticulo.Active then
    QryArticulo.Active := True;

  if not qBodega.Active then
    qBodega.Active := True;

  if not qBOrigen.Active then
    qBOrigen.Active := True;

  if not qBDestino.Active then
    qBDestino.Active := True;

  cbxarticulo.Enabled := True;
  chk_bodega.Checked := False;
  cbx_Borigen.Enabled := False;

end;

procedure TFrmFiltroKardex.hastaExit(Sender: TObject);
Var
  fecha1, fecha2: string;
  dia1, dia2: TDateTime;
begin
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

  fecha1 := DatetoStr(desde.DateTime);
  fecha2 := DatetoStr(hasta.DateTime);
  dia1 := EncodeDate(strtoint(copy(fecha1, 1, 4)), strtoint(copy(fecha1, 6, 2)),
    strtoint(copy(fecha1, 9, 2)));
  dia2 := EncodeDate(strtoint(copy(fecha2, 1, 4)), strtoint(copy(fecha2, 6, 2)),
    strtoint(copy(fecha2, 9, 2)));

  if dia2 < dia1 then
  begin
    ShowMessage('La fecha ''hasta'' no puede ser menor que la fecha ''desde''');
    hasta.SetFocus;
  end;
end;

procedure TFrmFiltroKardex.HolaClick(Sender: TObject);
begin
  // Application.HelpJump('reporte_transferencias');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFiltroKardex.qrc_RepKardexAddReports(Sender: TObject);
begin
  qrc_RepKardex.Reports.add(FrmRptKardex.QuickRep1);
  qrc_RepKardex.Reports.add(FrmFirma.qrp_Firma);

end;

end.
