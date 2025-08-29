unit UFrmMCambiaEstadoRanchosPag;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Mask, Vcl.DBCtrls,
  Vcl.Buttons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMCambiaEstadoRanchosPag = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qryanchospag: TADOQuery;
    qryanchospagNOMBRE: TWideStringField;
    qryanchospagID_CREDITO: TAutoIncField;
    qryanchospagID_CLIENTE: TIntegerField;
    qryanchospagFECHA: TDateField;
    qryanchospagFACTURADO: TFloatField;
    qryanchospagID_MESA: TIntegerField;
    qryanchospagID_DOCTO: TIntegerField;
    qryanchospagMONTO: TFloatField;
    qryanchospagID_CENTROCOSTO: TIntegerField;
    qryanchospagID_CONVENIO: TIntegerField;
    qryanchospagRANCHO: TIntegerField;
    GroupBox1: TGroupBox;
    fdesde: TDateTimePicker;
    fhasta: TDateTimePicker;
    Label3: TLabel;
    Label1: TLabel;
    btnpagar: TcxButton;
    Panel3: TPanel;
    qryanchospagCENTROCOSTO: TWideStringField;
    qryanchospagNOMBRECONVENIO: TWideStringField;
    qryanchospagDESCRIPCONVE: TWideStringField;
    GroupBox3: TGroupBox;
    btnconsulta: TcxButton;
    Tfiltro: TRadioGroup;
    cbcentrocosto: TDBLookupComboBox;
    CHKDEPTO: TCheckBox;
    chkfuncio: TCheckBox;
    QryCentroCosto: TADOQuery;
    QryCentroCostoID_CENTROCOSTO: TAutoIncField;
    QryCentroCostoID_CLIENTE: TIntegerField;
    QryCentroCostoNOMBRE: TWideStringField;
    QryCentroCostoACTIVO: TIntegerField;
    QryCentroCostocodigo: TWideStringField;
    QryClientes: TADOQuery;
    QryClientesnombre: TWideStringField;
    QryClientesid_cliente: TAutoIncField;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    cbfuncionario: TDBLookupComboBox;
    qryanchospagNUMERO_FOLIO: TIntegerField;
    Panelasociar: TPanel;
    btnaceptar: TcxButton;
    btncancelar: TcxButton;
    qrydeptoasoc: TADOQuery;
    AutoIncField1: TAutoIncField;
    IntegerField1: TIntegerField;
    WideStringField1: TWideStringField;
    IntegerField2: TIntegerField;
    WideStringField2: TWideStringField;
    DataSource4: TDataSource;
    qryanchospagPAGADO: TStringField;
    qryanchospagasoc: TADOQuery;
    qryanchospagasocNOMBRE: TWideStringField;
    qryanchospagasocID_CREDITO: TAutoIncField;
    qryanchospagasocID_CLIENTE: TIntegerField;
    qryanchospagasocFECHA: TDateField;
    qryanchospagasocFACTURADO: TFloatField;
    qryanchospagasocID_MESA: TIntegerField;
    qryanchospagasocID_DOCTO: TIntegerField;
    qryanchospagasocPAGADO: TFloatField;
    qryanchospagasocMONTO: TFloatField;
    qryanchospagasocID_CENTROCOSTO: TIntegerField;
    qryanchospagasocID_CONVENIO: TIntegerField;
    qryanchospagasocRANCHO: TIntegerField;
    qryanchospagasocCENTROCOSTO: TWideStringField;
    qryanchospagasocNOMBRECONVENIO: TWideStringField;
    qryanchospagasocDESCRIPCONVE: TWideStringField;
    qryanchospagasocNUMERO_FOLIO: TIntegerField;
    GroupBox2: TGroupBox;
    Label2: TLabel;
    cbasociadepto: TDBLookupComboBox;
    Label4: TLabel;
    edasocianrofactu: TEdit;
    qryanchospagasocnumero: TFMTBCDField;
    qryanchospagnumero: TFMTBCDField;
    Btnimprime: TcxButton;
    Query3: TADOQuery;
    fechafactu: TDateTimePicker;
    Label5: TLabel;
    qryanchospagclientenocomsu: TIntegerField;
    qryanchospagCENTROCOSTO2: TWideStringField;
    qryanchospagNOMBRECLIENTE: TWideStringField;
    MemQryrenchospag: TFDMemTable;
    MemQryrenchospagNOMBRE: TWideStringField;
    MemQryrenchospagID_CREDITO: TAutoIncField;
    MemQryrenchospagID_CLIENTE: TIntegerField;
    MemQryrenchospagFECHA: TDateField;
    MemQryrenchospagFACTURADO: TFloatField;
    MemQryrenchospagID_MESA: TIntegerField;
    MemQryrenchospagID_DOCTO: TIntegerField;
    MemQryrenchospagMONTO: TFloatField;
    MemQryrenchospagID_CENTROCOSTO: TIntegerField;
    MemQryrenchospagID_CONVENIO: TIntegerField;
    MemQryrenchospagRANCHO: TIntegerField;
    MemQryrenchospagCENTROCOSTO: TWideStringField;
    MemQryrenchospagNOMBRECONVENIO: TWideStringField;
    MemQryrenchospagDESCRIPCONVE: TWideStringField;
    MemQryrenchospagNUMERO_FOLIO: TIntegerField;
    MemQryrenchospagPAGADO: TStringField;
    MemQryrenchospagnumero: TFMTBCDField;
    MemQryrenchospagclientenocomsu: TIntegerField;
    MemQryrenchospagCENTROCOSTO2: TWideStringField;
    MemQryrenchospagNOMBRECLIENTE: TWideStringField;
    qryexecute2: TADOQuery;
    qryexecute3: TADOQuery;
    MemQryrenchospagID: TIntegerField;
    procedure FormShow(Sender: TObject);
    procedure btnconsultaClick(Sender: TObject);
    procedure btnpagarClick(Sender: TObject);
    procedure TfiltroClick(Sender: TObject);
    procedure CHKDEPTOClick(Sender: TObject);
    procedure chkfuncioClick(Sender: TObject);
    procedure cbcentrocostoClick(Sender: TObject);
    procedure cbfuncionarioClick(Sender: TObject);
    procedure btnaceptarClick(Sender: TObject);
    procedure btncancelarClick(Sender: TObject);
    procedure BtnimprimeClick(Sender: TObject);
    procedure cbasociadeptoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure consulta;
  end;

var
  FrmMCambiaEstadoRanchosPag: TFrmMCambiaEstadoRanchosPag;

implementation

{$R *.dfm}

uses DmBD, Shared, Main, UFrmRptRanchosPagados;

procedure TFrmMCambiaEstadoRanchosPag.btnaceptarClick(Sender: TObject);
var
  bookm: TBookmark;
  cantreg: integer;
  nombre_operador, idoperadorlogin, s, filtrofechas, nrofactura: string;
begin
  cantreg := 0;
  if edasocianrofactu.Text = '' then
  begin
    ShowMessage('El Nro de Factura no puede estar vacio.!');
    exit;
  end;

  if cbasociadepto.Text = '' then
  begin
    ShowMessage('El Departamento no puede estar vacio.!');
    exit;
  end;

  if MessageDlg('¿Desea Asociar estos Registros?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then
  begin
    try
      modulobd.QryExecute.Close;
      modulobd.QryExecute.SQL.Text :=
        'select id_centrocosto from centro_costo where nombre= ' +
        QuotedStr(trim(cbasociadepto.Text));
      modulobd.QryExecute.Open;

      MemQryrenchospag.Filter := 'ID_CENTROCOSTO=' +
        modulobd.QryExecute.FieldByName('id_centrocosto').AsString;
      MemQryrenchospag.Filtered := True;
      MemQryrenchospag.First;

      while not MemQryrenchospag.eof do
      begin

        // if MemQryrenchospagID_CREDITO.Asinteger <> 999999 then
        // begin
        modulobd.QryExecute.Close;
        modulobd.QryExecute.SQL.Text :=
          'update credito_cliente set pagado=1 , numero=' +
          trim(edasocianrofactu.Text) + ',FECHA_FACTURACION=' +
          QuotedStr(Fechabd(fechafactu.Date)) + ' where fecha=' +
          QuotedStr(Fechabd(MemQryrenchospagFECHA.AsDateTime)) +
          ' and id_cliente=' + MemQryrenchospagID_CLIENTE.AsString +
          ' and rancho=1 '+
          ' and id_centrocosto=' + MemQryrenchospagID_CENTROCOSTO.AsString;
        modulobd.QryExecute.ExecSQL;
        inc(cantreg);
        // end;
        MemQryrenchospag.Next;
      end;
      MemQryrenchospag.Filter := '';
      MemQryrenchospag.Filtered := False;

      s := 'select nombre,id_operador from operador where login=''' +
        mainform.login + '''';
      modulobd.qSS_Query1.Close;
      modulobd.qSS_Query1.SQL.Clear;
      modulobd.qSS_Query1.SQL.Add(s);
      modulobd.qSS_Query1.Open;
      nombre_operador := modulobd.qSS_Query1.FieldByName('nombre').AsString;
      idoperadorlogin := modulobd.qSS_Query1.FieldByName('id_operador')
        .AsString;

      s := 'Insert into operador_transaccion (id_operador,numero_ip,login,id_tipo_registro,fecha,observacion,hora,turno) '
        + 'values (' + idoperadorlogin + ',' + QuotedStr(GetLocalIP) + ',''' +
        mainform.login + ''',94,''' + Fechabd(Date) + ''',' + '''Se asociaron '
        + inttostr(cantreg) + ' registros al nro factura: ' +
        edasocianrofactu.Text + ''',''' + formatdatetime('hh:nn:ss', time)
        + ''',1)';
      modulobd.qSS_Query1.Close;
      modulobd.qSS_Query1.SQL.Clear;
      modulobd.qSS_Query1.SQL.Add(s);
      modulobd.qSS_Query1.ExecSQL;

      ShowMessage('Se Asociaron ' + inttostr(cantreg) + ' registros');
    except
      ShowMessage('Error al Asociar registros');

    end;

    consulta;
    edasocianrofactu.Text := '';
    // qryanchospag.Bookmark := bookm;
    Panelasociar.Visible := False;
    Panelasociar.SendToBack;
  end;

end;

procedure TFrmMCambiaEstadoRanchosPag.btncancelarClick(Sender: TObject);
begin
  Panelasociar.Visible := False;
  Panelasociar.SendToBack;
  edasocianrofactu.Text := '';
  MemQryrenchospag.Filter := '';
  MemQryrenchospag.Filtered := False;

end;

procedure TFrmMCambiaEstadoRanchosPag.btnconsultaClick(Sender: TObject);
begin
  consulta;
end;

procedure TFrmMCambiaEstadoRanchosPag.BtnimprimeClick(Sender: TObject);
var
  s, nomoperador: string;

begin
  //
  if qryanchospag.RecordCount = 0 then
  begin
    ShowMessage('No Existen Datos!.');
    exit;
  end;

  Application.CreateForm(TFrmRptRanchosPagados, FrmRptRanchosPagados);

  FrmRptRanchosPagados.QRLabel2.caption := '';
  FrmRptRanchosPagados.lblfiltro1.caption := '';

  case Tfiltro.ItemIndex of
    0:
      FrmRptRanchosPagados.QRLabel2.caption := 'REPORTE RANCHOS NO PAGADOS';
    1:
      FrmRptRanchosPagados.QRLabel2.caption := 'REPORTE RANCHOS PAGADOS';
  end;

  if CHKDEPTO.Checked then
    FrmRptRanchosPagados.lblfiltro1.caption := 'FILTRO POR DEPARTAMENTO';

  if chkfuncio.Checked then
    FrmRptRanchosPagados.lblfiltro1.caption := 'FILTRO POR FUNCIONARIO';


  // FrmRptRanchosPagados.qrlabelidcd.caption :=
  // obtenernrofolio(14, StrToInt(enc.Text));

  // FrmRptRanchosPagados.total.caption := total.caption;
  FrmRptRanchosPagados.tSSTable1.Close;
  FrmRptRanchosPagados.tSSTable1.Open;
  { FrmRptRanchosPagados.qSS_Query1.SQL.Clear;
    FrmRptRanchosPagados.qSS_Query1.SQL.Add(s);
    FrmRptRanchosPagados.qSS_Query1.open; }

  FrmRptRanchosPagados.QRLabel14.caption := 'Operador: ';

  s := 'select nombre,id_operador from operador where login=''' +
    mainform.login + '''';
  modulobd.qSS_Query1.Close;
  modulobd.qSS_Query1.SQL.Clear;
  modulobd.qSS_Query1.SQL.Add(s);
  modulobd.qSS_Query1.Open;
  nomoperador := modulobd.qSS_Query1.FieldByName('nombre').AsString;
  FrmRptRanchosPagados.QRLabel14.caption := 'Operador: ' + nomoperador;

  { FrmRptRanchosPagados.qss_QueryDet.SQL.Clear;
    FrmRptRanchosPagados.qss_QueryDet.SQL.Add(qryanchospag.SQL.Text);
    FrmRptRanchosPagados.qss_QueryDet.open; }
  FrmRptRanchosPagados.MemQryrenchospag.Close;
  FrmRptRanchosPagados.MemQryrenchospag.Open;
  FrmRptRanchosPagados.MemQryrenchospag.EmptyDataSet;
  FrmRptRanchosPagados.MemQryrenchospag.CopyDataSet(MemQryrenchospag);

  FrmRptRanchosPagados.MemQryrenchospag.IndexFieldNames := 'FECHA';
  FrmRptRanchosPagados.MemQryrenchospag.First;

  FrmRptRanchosPagados.QuickRep1.Preview;
  FrmRptRanchosPagados.Destroy;

end;

procedure TFrmMCambiaEstadoRanchosPag.btnpagarClick(Sender: TObject);
begin
  fechafactu.Date := Date;
  Panelasociar.Visible := True;
  Panelasociar.BringToFront;

end;

procedure TFrmMCambiaEstadoRanchosPag.cbasociadeptoClick(Sender: TObject);
begin
  MemQryrenchospag.Filter := 'ID_CENTROCOSTO=' +
    inttostr(cbasociadepto.KeyValue);
  MemQryrenchospag.Filtered := True;
  MemQryrenchospag.First;

end;

procedure TFrmMCambiaEstadoRanchosPag.cbcentrocostoClick(Sender: TObject);
begin

  // consulta;
  MemQryrenchospag.Filter := 'ID_CENTROCOSTO=' +
    inttostr(cbcentrocosto.KeyValue);
  MemQryrenchospag.Filtered := True;
  MemQryrenchospag.First;
end;

procedure TFrmMCambiaEstadoRanchosPag.cbfuncionarioClick(Sender: TObject);
begin
  /// consulta;
end;

procedure TFrmMCambiaEstadoRanchosPag.CHKDEPTOClick(Sender: TObject);
begin
  if CHKDEPTO.Checked then
  begin
    chkfuncio.Checked := False;
    cbfuncionario.Enabled := False;
    cbcentrocosto.Enabled := True;

  end
  else
  begin
    chkfuncio.Checked := False;
    cbfuncionario.Enabled := True;
    cbcentrocosto.Enabled := False;
    consulta;
  end;

end;

procedure TFrmMCambiaEstadoRanchosPag.chkfuncioClick(Sender: TObject);
begin
  { if chkfuncio.Checked then
    begin
    CHKDEPTO.Checked := False;
    cbfuncionario.Enabled := True;
    cbcentrocosto.Enabled := False;

    end
    else
    begin
    CHKDEPTO.Checked := False;
    cbfuncionario.Enabled := False;
    cbcentrocosto.Enabled := True;
    consulta;
    end; }

end;

procedure TFrmMCambiaEstadoRanchosPag.consulta;
var
  busquedadepto, busquedafuncio, filtrofechas: string;
  x: integer;
begin
  x := 0;
  busquedadepto := ' ';
  busquedafuncio := ' ';
  if CHKDEPTO.Checked then
  begin
    busquedadepto := ' and dbo.credito_cliente.ID_CENTROCOSTO=' +
      inttostr(cbcentrocosto.KeyValue);
  end;

  { if chkfuncio.Checked then
    begin
    busquedafuncio := ' and dbo.credito_cliente.ID_CLIENTE=' +
    inttostr(cbfuncionario.KeyValue);
    end; }

  filtrofechas := ' dbo.credito_cliente.FECHA >= ' +
    QuotedStr(Fechabd(fdesde.DateTime)) + ' and dbo.credito_cliente.FECHA <= ' +
    QuotedStr(Fechabd(fhasta.DateTime));

  qryanchospag.Close;
  case Tfiltro.ItemIndex of
    0:
      begin
        qryanchospag.SQL.Text :=
          'SELECT dbo.clientes.NOMBRE,dbo.credito_cliente.ID_CREDITO,' +
          'dbo.credito_cliente.ID_CLIENTE,  dbo.credito_cliente.FECHA,  dbo.credito_cliente.FACTURADO,'
          + 'dbo.credito_cliente.ID_MESA,  dbo.credito_cliente.ID_DOCTO,  (CASE WHEN dbo.credito_cliente.PAGADO=0 THEN ''NO'''
          + ' else ''SI'' END) as PAGADO,' +
          ' dbo.credito_cliente.MONTO,  dbo.credito_cliente.ID_CENTROCOSTO,  dbo.credito_cliente.ID_CONVENIO,'
          + ' dbo.credito_cliente.numero,  dbo.credito_cliente.RANCHO, ' +
          '        dbo.ranchos_no_consumidos.id_cliente as clientenocomsu,' +
          ' dbo.centro_costo.NOMBRE as CENTROCOSTO2,' +
          '  dbo.clientes.NOMBRE  as NOMBRECLIENTE,' +
          ' dbo.centro_costo.NOMBRE AS CENTROCOSTO,dbo.mesa.NUMERO_FOLIO,  dbo.convenio.NOMBRE AS NOMBRECONVENIO,dbo.convenio.DESCRIPCION AS DESCRIPCONVE'
          + ' FROM  dbo.credito_cliente  ' +
          ' LEFT OUTER JOIN dbo.clientes ON (dbo.credito_cliente.ID_CLIENTE = dbo.clientes.id_cliente)'
          + '  LEFT OUTER JOIN dbo.centro_costo ON (dbo.credito_cliente.ID_CENTROCOSTO = dbo.centro_costo.ID_CENTROCOSTO)'
          + '  LEFT OUTER JOIN dbo.ranchos_no_consumidos ON (dbo.credito_cliente.ID_CLIENTE = dbo.ranchos_no_consumidos.id_cliente)'
          + ' LEFT OUTER JOIN dbo.mesa ON (dbo.credito_cliente.ID_MESA = dbo.mesa.ID_MESA)'
          + ' LEFT OUTER JOIN dbo.convenio ON (dbo.credito_cliente.ID_CONVENIO = dbo.convenio.id_convenio)'
          + ' where dbo.mesa.NUMERO_FOLIO is not null and ' + filtrofechas +
          busquedadepto + busquedafuncio +
          ' and dbo.credito_cliente.PAGADO=0 and dbo.credito_cliente.ID_CLIENTE<>1 and dbo.credito_cliente.RANCHO=1 '
          + ' union ' +
          'SELECT dbo.clientes.NOMBRE,dbo.credito_cliente.ID_CREDITO,' +
          'dbo.credito_cliente.ID_CLIENTE,  dbo.credito_cliente.FECHA,  dbo.credito_cliente.FACTURADO,'
          + 'dbo.credito_cliente.ID_MESA,  dbo.credito_cliente.ID_DOCTO,  (CASE WHEN dbo.credito_cliente.PAGADO=0 THEN ''NO'''
          + ' else ''SI'' END) as PAGADO,' +
          ' dbo.credito_cliente.MONTO,  dbo.credito_cliente.ID_CENTROCOSTO,  dbo.credito_cliente.ID_CONVENIO,'
          + ' dbo.credito_cliente.numero,  dbo.credito_cliente.RANCHO, ' +
          '        dbo.ranchos_no_consumidos.id_cliente as clientenocomsu,' +
          ' dbo.centro_costo.NOMBRE   as CENTROCOSTO2,' +
          ' dbo.clientes.NOMBRE   as NOMBRECLIENTE,' +
          ' dbo.centro_costo.NOMBRE AS CENTROCOSTO,dbo.mesahist.NUMERO_FOLIO,  dbo.convenio.NOMBRE AS NOMBRECONVENIO,dbo.convenio.DESCRIPCION AS DESCRIPCONVE'
          + ' FROM  dbo.credito_cliente  ' +
          ' LEFT OUTER JOIN dbo.clientes ON (dbo.credito_cliente.ID_CLIENTE = dbo.clientes.id_cliente)'
          + '  LEFT OUTER JOIN dbo.ranchos_no_consumidos ON (dbo.credito_cliente.ID_CLIENTE = dbo.ranchos_no_consumidos.id_cliente)'
          + '  LEFT OUTER JOIN dbo.centro_costo ON (dbo.credito_cliente.ID_CENTROCOSTO = dbo.centro_costo.ID_CENTROCOSTO)'
          + ' LEFT OUTER JOIN dbo.mesahist ON (dbo.credito_cliente.ID_MESA = dbo.mesahist.ID_MESA)'
          + ' LEFT OUTER JOIN dbo.convenio ON (dbo.credito_cliente.ID_CONVENIO = dbo.convenio.id_convenio)'
          + ' where dbo.mesahist.NUMERO_FOLIO is not null and ' + filtrofechas +
          busquedadepto + busquedafuncio +
          ' and dbo.credito_cliente.PAGADO=0 and dbo.credito_cliente.ID_CLIENTE<>1 and dbo.credito_cliente.RANCHO=1';

      end;
    1:
      begin
        qryanchospag.SQL.Text :=
          'SELECT dbo.clientes.NOMBRE,dbo.credito_cliente.ID_CREDITO,' +
          'dbo.credito_cliente.ID_CLIENTE,  dbo.credito_cliente.FECHA,  dbo.credito_cliente.FACTURADO,'
          + 'dbo.credito_cliente.ID_MESA,  dbo.credito_cliente.ID_DOCTO,  (CASE WHEN dbo.credito_cliente.PAGADO=0 THEN ''NO'''
          + ' else ''SI'' END) as PAGADO,' +
          ' dbo.credito_cliente.MONTO,  dbo.credito_cliente.ID_CENTROCOSTO,  dbo.credito_cliente.ID_CONVENIO,'
          + ' dbo.credito_cliente.numero,  dbo.credito_cliente.RANCHO, ' +
          '        dbo.ranchos_no_consumidos.id_cliente as clientenocomsu,' +
          ' dbo.centro_costo.NOMBRE as CENTROCOSTO2,' +
          '  dbo.clientes.NOMBRE  as NOMBRECLIENTE,' +
          ' dbo.centro_costo.NOMBRE AS CENTROCOSTO,dbo.mesa.NUMERO_FOLIO,  dbo.convenio.NOMBRE AS NOMBRECONVENIO,dbo.convenio.DESCRIPCION AS DESCRIPCONVE'
          + ' FROM  dbo.credito_cliente  ' +
          ' LEFT OUTER JOIN dbo.clientes ON (dbo.credito_cliente.ID_CLIENTE = dbo.clientes.id_cliente)'
          + '  LEFT OUTER JOIN dbo.centro_costo ON (dbo.credito_cliente.ID_CENTROCOSTO = dbo.centro_costo.ID_CENTROCOSTO)'
          + '  LEFT OUTER JOIN dbo.ranchos_no_consumidos ON (dbo.credito_cliente.ID_CLIENTE = dbo.ranchos_no_consumidos.id_cliente)'
          + ' LEFT OUTER JOIN dbo.mesa ON (dbo.credito_cliente.ID_MESA = dbo.mesa.ID_MESA)'
          + ' LEFT OUTER JOIN dbo.convenio ON (dbo.credito_cliente.ID_CONVENIO = dbo.convenio.id_convenio)'
          + ' where dbo.mesa.NUMERO_FOLIO is not null and ' + filtrofechas +
          busquedadepto + busquedafuncio + ' and dbo.credito_cliente.PAGADO=1 and dbo.credito_cliente.RANCHO=1 '
          + ' union ' +
          'SELECT dbo.clientes.NOMBRE,dbo.credito_cliente.ID_CREDITO,' +
          'dbo.credito_cliente.ID_CLIENTE,  dbo.credito_cliente.FECHA,  dbo.credito_cliente.FACTURADO,'
          + 'dbo.credito_cliente.ID_MESA,  dbo.credito_cliente.ID_DOCTO,  (CASE WHEN dbo.credito_cliente.PAGADO=0 THEN ''NO'''
          + ' else ''SI'' END) as PAGADO,' +
          ' dbo.credito_cliente.MONTO,  dbo.credito_cliente.ID_CENTROCOSTO,  dbo.credito_cliente.ID_CONVENIO,'
          + ' dbo.credito_cliente.numero,  dbo.credito_cliente.RANCHO, ' +
          '        dbo.ranchos_no_consumidos.id_cliente as clientenocomsu,' +
          ' dbo.centro_costo.NOMBRE   as CENTROCOSTO2,' +
          ' dbo.clientes.NOMBRE   as NOMBRECLIENTE,' +
          ' dbo.centro_costo.NOMBRE AS CENTROCOSTO,dbo.mesahist.NUMERO_FOLIO,  dbo.convenio.NOMBRE AS NOMBRECONVENIO,dbo.convenio.DESCRIPCION AS DESCRIPCONVE'
          + ' FROM  dbo.credito_cliente  ' +
          ' LEFT OUTER JOIN dbo.clientes ON (dbo.credito_cliente.ID_CLIENTE = dbo.clientes.id_cliente)'
          + '  LEFT OUTER JOIN dbo.ranchos_no_consumidos ON (dbo.credito_cliente.ID_CLIENTE = dbo.ranchos_no_consumidos.id_cliente)'
          + '  LEFT OUTER JOIN dbo.centro_costo ON (dbo.credito_cliente.ID_CENTROCOSTO = dbo.centro_costo.ID_CENTROCOSTO)'
          + ' LEFT OUTER JOIN dbo.mesahist ON (dbo.credito_cliente.ID_MESA = dbo.mesahist.ID_MESA)'
          + ' LEFT OUTER JOIN dbo.convenio ON (dbo.credito_cliente.ID_CONVENIO = dbo.convenio.id_convenio)'
          + ' where dbo.mesahist.NUMERO_FOLIO is not null and ' + filtrofechas +
          busquedadepto + busquedafuncio + ' and dbo.credito_cliente.PAGADO=1 and dbo.credito_cliente.RANCHO=1';
      end;
  end;

  qryanchospag.Open;
  MemQryrenchospag.DisableControls;
  MemQryrenchospag.Close;
  MemQryrenchospag.Open;
  MemQryrenchospag.EmptyDataSet;
  MemQryrenchospag.Filter := '';
  MemQryrenchospag.Filtered := False;
  qryanchospag.First;

  while not qryanchospag.eof do
  begin
    case Tfiltro.ItemIndex of
      0:
        begin

          MemQryrenchospag.Append;
          MemQryrenchospagID.Asinteger := x;
          MemQryrenchospagNOMBRE.Value := qryanchospagNOMBRE.Value;
          MemQryrenchospagID_CREDITO.Value := qryanchospagID_CREDITO.Value;
          MemQryrenchospagID_CLIENTE.Value := qryanchospagID_CLIENTE.Value;
          MemQryrenchospagFECHA.Value := qryanchospagFECHA.Value;
          MemQryrenchospagFACTURADO.Value := qryanchospagFACTURADO.Value;
          MemQryrenchospagID_MESA.Value := qryanchospagID_MESA.Value;
          MemQryrenchospagID_DOCTO.Value := qryanchospagID_DOCTO.Value;
          MemQryrenchospagMONTO.Value := qryanchospagMONTO.Value;
          MemQryrenchospagID_CENTROCOSTO.Value :=
            qryanchospagID_CENTROCOSTO.Value;
          MemQryrenchospagID_CONVENIO.Value := qryanchospagID_CONVENIO.Value;
          MemQryrenchospagRANCHO.Value := qryanchospagRANCHO.Value;
          MemQryrenchospagCENTROCOSTO.Value := qryanchospagCENTROCOSTO.Value;
          MemQryrenchospagNOMBRECONVENIO.Value :=
            qryanchospagNOMBRECONVENIO.Value;
          MemQryrenchospagDESCRIPCONVE.Value := qryanchospagDESCRIPCONVE.Value;
          MemQryrenchospagNUMERO_FOLIO.Value := qryanchospagNUMERO_FOLIO.Value;
          MemQryrenchospagPAGADO.Value := qryanchospagPAGADO.Value;
          MemQryrenchospagnumero.Value := qryanchospagnumero.Value;
          MemQryrenchospagclientenocomsu.Value :=
            qryanchospagclientenocomsu.Value;
          MemQryrenchospagCENTROCOSTO2.Value := qryanchospagCENTROCOSTO2.Value;
          MemQryrenchospagNOMBRECLIENTE.Value :=
            qryanchospagNOMBRECLIENTE.Value;

          MemQryrenchospag.Post;
        end;
      1:
        begin
          if qryanchospagID_CLIENTE.Value <> 1 then
          begin
            MemQryrenchospag.Append;
            MemQryrenchospagID.Asinteger := x;
            MemQryrenchospagNOMBRE.Value := qryanchospagNOMBRE.Value;
            MemQryrenchospagID_CREDITO.Value := qryanchospagID_CREDITO.Value;
            MemQryrenchospagID_CLIENTE.Value := qryanchospagID_CLIENTE.Value;
            MemQryrenchospagFECHA.Value := qryanchospagFECHA.Value;
            MemQryrenchospagFACTURADO.Value := qryanchospagFACTURADO.Value;
            MemQryrenchospagID_MESA.Value := qryanchospagID_MESA.Value;
            MemQryrenchospagID_DOCTO.Value := qryanchospagID_DOCTO.Value;
            MemQryrenchospagMONTO.Value := qryanchospagMONTO.Value;
            MemQryrenchospagID_CENTROCOSTO.Value :=
              qryanchospagID_CENTROCOSTO.Value;
            MemQryrenchospagID_CONVENIO.Value := qryanchospagID_CONVENIO.Value;
            MemQryrenchospagRANCHO.Value := qryanchospagRANCHO.Value;
            MemQryrenchospagCENTROCOSTO.Value := qryanchospagCENTROCOSTO.Value;
            MemQryrenchospagNOMBRECONVENIO.Value :=
              qryanchospagNOMBRECONVENIO.Value;
            MemQryrenchospagDESCRIPCONVE.Value :=
              qryanchospagDESCRIPCONVE.Value;
            MemQryrenchospagNUMERO_FOLIO.Value :=
              qryanchospagNUMERO_FOLIO.Value;
            MemQryrenchospagPAGADO.Value := qryanchospagPAGADO.Value;
            MemQryrenchospagnumero.Value := qryanchospagnumero.Value;
            MemQryrenchospagclientenocomsu.Value :=
              qryanchospagclientenocomsu.Value;
            MemQryrenchospagCENTROCOSTO2.Value :=
              qryanchospagCENTROCOSTO2.Value;
            MemQryrenchospagNOMBRECLIENTE.Value :=
              qryanchospagNOMBRECLIENTE.Value;

            MemQryrenchospag.Post;

          end;
        end;
    end;
    inc(x);
    qryanchospag.Next;

  end;

  modulobd.QryExecute.Close;
  modulobd.QryExecute.SQL.Text :=
    'select * from ranchos_no_consumidos where  fecha>=' +
    QuotedStr(Fechabd(fdesde.Date)) + ' and fecha <=' +
    QuotedStr(Fechabd(fhasta.Date));
  modulobd.QryExecute.Open;
  modulobd.QryExecute.First;

  while not modulobd.QryExecute.eof do
  begin

    qryexecute2.Close;
    qryexecute2.SQL.Text :=
      'select  dbo.clientes.id_cliente,  dbo.clientes.NOMBRE,   dbo.clientes.RUT,   dbo.centro_costo.NOMBRE as nombrecencosto,'
      + '  dbo.centro_costo.ID_CENTROCOSTO as cidcentcosto FROM    dbo.clientes '
      + '  LEFT OUTER JOIN dbo.centro_costo ON (dbo.clientes.id_centrocosto = dbo.centro_costo.ID_CENTROCOSTO) where dbo.clientes.id_cliente='
      + modulobd.QryExecute.FieldByName('id_cliente').AsString;
    qryexecute2.Open;

    qryexecute3.Close;
    qryexecute3.SQL.Text :=
      'SELECT   credito_cliente.ID_CENTROCOSTO,  credito_cliente.PAGADO, credito_cliente.numero,'
      + '  credito_cliente.fecha_facturacion,   credito_cliente.monto,   dbo.mesahist.NUMERO_FOLIO '
      + ' FROM   credito_cliente '+
     ' LEFT OUTER JOIN dbo.mesahist ON (credito_cliente.ID_MESA = dbo.mesahist.ID_MESA)'
      +' where credito_cliente.ID_CENTROCOSTO=' +
      modulobd.QryExecute.FieldByName('ID_CENTROCOSTO').AsString +
      ' and credito_cliente.id_Cliente=1 and credito_cliente.fecha=' +
      QuotedStr(Fechabd(modulobd.QryExecute.FieldByName('fecha').AsDateTime));
    qryexecute3.Open;



    case Tfiltro.ItemIndex of
      0:
        begin
          if qryexecute3.FieldByName('PAGADO').Asinteger = 0 then
          begin

            MemQryrenchospag.Append;
            MemQryrenchospagID.Asinteger := x;
            MemQryrenchospagNOMBRE.Value :=
              qryexecute2.FieldByName('NOMBRE').AsString;
            MemQryrenchospagID_CREDITO.Value := 999999;
            MemQryrenchospagID_CLIENTE.Value := 1;
            // qryexecute2.FieldByName('id_cliente').Asinteger;
            MemQryrenchospagFECHA.AsDateTime := modulobd.QryExecute.FieldByName
              ('fecha').AsDateTime;
            MemQryrenchospagFACTURADO.Value := 0;
            MemQryrenchospagID_MESA.Value := 0;
            MemQryrenchospagID_DOCTO.Value := 0;
            MemQryrenchospagMONTO.Value := modulobd.QryExecute.FieldByName
              ('monto').Asfloat;
            MemQryrenchospagID_CENTROCOSTO.Value :=
              modulobd.QryExecute.FieldByName('ID_CENTROCOSTO').Asinteger;
            MemQryrenchospagID_CONVENIO.Value := 0;
            MemQryrenchospagRANCHO.Value := 0;
            MemQryrenchospagCENTROCOSTO.Value :=
              qryexecute2.FieldByName('nombrecencosto').AsString;
            MemQryrenchospagNOMBRECONVENIO.Value := '';
            MemQryrenchospagDESCRIPCONVE.Value := '';
            MemQryrenchospagNUMERO_FOLIO.Value := 0;
            MemQryrenchospagPAGADO.Value := 'NO';
            MemQryrenchospagnumero.Value := 0;
            MemQryrenchospagclientenocomsu.Value := 0;
            MemQryrenchospagCENTROCOSTO2.Value :=
              qryexecute2.FieldByName('nombrecencosto').AsString +
              ' (No Consumido)';
            MemQryrenchospagNOMBRECLIENTE.Value :=
              qryexecute2.FieldByName('NOMBRE').AsString + ' (No Consumido)';
            MemQryrenchospag.Post;
            inc(x);
          end;
        end;
      1:
        begin
          if qryexecute3.FieldByName('PAGADO').Asinteger = 1 then
          begin

            MemQryrenchospag.Append;
            MemQryrenchospagID.Asinteger := x;
            MemQryrenchospagNOMBRE.Value :=
              qryexecute2.FieldByName('NOMBRE').AsString;
            MemQryrenchospagID_CREDITO.Value := 999999;
            MemQryrenchospagID_CLIENTE.Value := 1;
            // qryexecute2.FieldByName('id_cliente').Asinteger;
            MemQryrenchospagFECHA.AsDateTime := modulobd.QryExecute.FieldByName
              ('fecha').AsDateTime;
            MemQryrenchospagFACTURADO.Value := 0;
            MemQryrenchospagID_MESA.Value := 0;
            MemQryrenchospagID_DOCTO.Value := 0;
            MemQryrenchospagMONTO.Value := modulobd.QryExecute.FieldByName
              ('monto').Asfloat;
            MemQryrenchospagID_CENTROCOSTO.Value :=
              modulobd.QryExecute.FieldByName('ID_CENTROCOSTO').Asinteger;
            MemQryrenchospagID_CONVENIO.Value := 0;
            MemQryrenchospagRANCHO.Value := 0;
            MemQryrenchospagCENTROCOSTO.Value :=
              qryexecute2.FieldByName('nombrecencosto').AsString;
            MemQryrenchospagNOMBRECONVENIO.Value := '';
            MemQryrenchospagDESCRIPCONVE.Value := '';
            MemQryrenchospagNUMERO_FOLIO.Value := qryexecute3.FieldByName('numero_folio').Asinteger;
            MemQryrenchospagPAGADO.Value := 'SI';
            MemQryrenchospagnumero.Value := qryexecute3.FieldByName('numero')
              .Asinteger;
            // MemQryrenchospagnumero.Value := qryexecute3.FieldByName('numero').Asinteger;
            MemQryrenchospagclientenocomsu.Value := 0;
            MemQryrenchospagCENTROCOSTO2.Value :=
              qryexecute2.FieldByName('nombrecencosto').AsString +
              ' (No Consumido)';
            MemQryrenchospagNOMBRECLIENTE.Value :=
              qryexecute2.FieldByName('NOMBRE').AsString + ' (No Consumido)';
            MemQryrenchospag.Post;
            inc(x);
          end;

        end;
    end;
    modulobd.QryExecute.Next;

  end;
  x := 0;
  MemQryrenchospag.EnableControls;
  MemQryrenchospag.IndexFieldNames := 'FECHA';

  if CHKDEPTO.Checked then
  begin
    MemQryrenchospag.Filter := 'ID_CENTROCOSTO=' +
      inttostr(cbcentrocosto.KeyValue);
    MemQryrenchospag.Filtered := True;

  end;

  MemQryrenchospag.First;

end;

procedure TFrmMCambiaEstadoRanchosPag.FormShow(Sender: TObject);
begin
  fdesde.Date := Date;
  fhasta.Date := Date + 30;
  Tfiltro.ItemIndex := 0;
  chkfuncio.Checked := False;
  CHKDEPTO.Checked := False;
  QryCentroCosto.Close;
  QryCentroCosto.Open;
  qrydeptoasoc.Close;
  qrydeptoasoc.Open;
  QryClientes.Close;
  QryClientes.Open;
  cbfuncionario.Enabled := False;
  cbcentrocosto.Enabled := False;
  Panelasociar.Visible := False;
  Panelasociar.SendToBack;
  // consulta;
end;

procedure TFrmMCambiaEstadoRanchosPag.TfiltroClick(Sender: TObject);
begin
  consulta;
end;

end.
