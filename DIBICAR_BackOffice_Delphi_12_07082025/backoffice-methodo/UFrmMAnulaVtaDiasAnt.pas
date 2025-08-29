unit UFrmMAnulaVtaDiasAnt;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, REST.Types, System.JSON,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Mask, Vcl.DBCtrls,
  Vcl.Buttons, IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdHTTP, IdIOHandler, IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL,
  IPPeerClient, REST.Client, Data.Bind.Components, Data.Bind.ObjectScope,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TFrmMAnulaVtaDiasAnt = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qryanualvta: TADOQuery;
    GroupBox1: TGroupBox;
    fdesde: TDateTimePicker;
    fhasta: TDateTimePicker;
    Label3: TLabel;
    Label1: TLabel;
    btnpagar: TcxButton;
    Panel3: TPanel;
    GroupBox3: TGroupBox;
    btnconsulta: TcxButton;
    Tfiltro: TRadioGroup;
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
    Btnimprime: TcxButton;
    Query3: TADOQuery;
    Ednrofolio: TEdit;
    QryExecute: TADOQuery;
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    chnrocuenta: TCheckBox;
    ednrocuenta: TEdit;
    Label5: TLabel;
    edrazon: TEdit;
    Label6: TLabel;
    API_Funcionarios: TIdHTTP;
    qryanualvtaNUMERO_FOLIO: TIntegerField;
    qryanualvtaID_CLIENTE: TIntegerField;
    qryanualvtaNUMERO: TIntegerField;
    qryanualvtaNOMBRE: TWideStringField;
    qryanualvtaRUT: TWideStringField;
    qryanualvtaFECHA: TDateField;
    qryanualvtaCENTROINGRESO: TIntegerField;
    qryanualvtaID_BODEGA: TIntegerField;
    qryanualvtaID_PEDIDOPADRE: TIntegerField;
    qryanualvtaID_PERIODOATENCION: TIntegerField;
    qryanualvtahora: TWideStringField;
    qryanualvtaID_OPERADOR: TIntegerField;
    qryanualvtaPRECIOUNIT: TFloatField;
    qryanualvtaCANTIDAD: TBCDField;
    qryanualvtaID_PRODUCTO: TIntegerField;
    qryanualvtaDESCRIPCION: TWideStringField;
    qryanualvtaID_MESA: TIntegerField;
    qryanualvtatotalcant: TIntegerField;
    qryanualvtatotprecio: TFloatField;
    procedure FormShow(Sender: TObject);
    procedure btnconsultaClick(Sender: TObject);
    procedure btnpagarClick(Sender: TObject);
    procedure CHKDEPTOClick(Sender: TObject);
    procedure chkfuncioClick(Sender: TObject);
    procedure cbfuncionarioClick(Sender: TObject);
    procedure btnaceptarClick(Sender: TObject);
    procedure btncancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure consulta;
    function LastDoctos_Anul: Integer;

    function prorrateo: boolean;
    function fueraperiodo: boolean;
  end;

var
  FrmMAnulaVtaDiasAnt: TFrmMAnulaVtaDiasAnt;

implementation

{$R *.dfm}

uses DmBD, Shared, Main, UFrmRptAnulaVentasAnt;

function StreamToString(aStream: TStream): string;
var
  SS: TStringStream;
begin
  if aStream <> nil then
  begin
    SS := TStringStream.Create('');
    try
      SS.CopyFrom(aStream, 0); // No need to position at 0 nor provide size
      Result := SS.DataString;
    finally
      SS.Free;
    end;
  end
  else
  begin
    Result := '';
  end;
end;

procedure TFrmMAnulaVtaDiasAnt.btnaceptarClick(Sender: TObject);
var
  bookm: TBookmark;
  cantreg: Integer;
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
      // bookm := qryanchospag.Bookmark;
      filtrofechas := ' dbo.credito_cliente.FECHA >= ' +
        quotedstr(DateToStr(fdesde.DateTime)) +
        ' and dbo.credito_cliente.FECHA <= ' +
        quotedstr(DateToStr(fhasta.DateTime));

      qryanchospagasoc.close;
      qryanchospagasoc.SQL.Text :=
        'SELECT dbo.clientes.NOMBRE,dbo.credito_cliente.ID_CREDITO,' +
        'dbo.credito_cliente.ID_CLIENTE,  dbo.credito_cliente.FECHA,  dbo.credito_cliente.FACTURADO,'
        + 'dbo.credito_cliente.ID_MESA,  dbo.credito_cliente.ID_DOCTO,  dbo.credito_cliente.PAGADO,'
        + ' dbo.credito_cliente.MONTO,  dbo.credito_cliente.ID_CENTROCOSTO,  dbo.credito_cliente.ID_CONVENIO,'
        + ' dbo.credito_cliente.numero,  dbo.credito_cliente.RANCHO, ' +
        ' dbo.centro_costo.NOMBRE AS CENTROCOSTO,dbo.mesa.NUMERO_FOLIO,  dbo.convenio.NOMBRE AS NOMBRECONVENIO,dbo.convenio.DESCRIPCION AS DESCRIPCONVE'
        + ' FROM  dbo.credito_cliente  ' +
        ' LEFT OUTER JOIN dbo.clientes ON (dbo.credito_cliente.ID_CLIENTE = dbo.clientes.id_cliente)'
        + '  LEFT OUTER JOIN dbo.centro_costo ON (dbo.credito_cliente.ID_CENTROCOSTO = dbo.centro_costo.ID_CENTROCOSTO)'
        + ' LEFT OUTER JOIN dbo.mesa ON (dbo.credito_cliente.ID_MESA = dbo.mesa.ID_MESA)'
        + ' LEFT OUTER JOIN dbo.convenio ON (dbo.credito_cliente.ID_CONVENIO = dbo.convenio.id_convenio)'
        + ' where ' + filtrofechas + ' and dbo.credito_cliente.ID_CENTROCOSTO='
        + inttostr(cbasociadepto.KeyValue) +
        ' and dbo.credito_cliente.PAGADO=0';
      qryanchospagasoc.open;
      qryanchospagasoc.First;

      while not qryanchospagasoc.eof do
      begin
        ModuloBD.QryExecute.close;
        ModuloBD.QryExecute.SQL.Text :=
          'update credito_cliente set pagado=1 , numero=' +
          trim(edasocianrofactu.Text) + ',FECHA_FACTURACION=' +
          quotedstr(Fechabd(date)) + ' where id_credito=' +
          qryanchospagasocID_CREDITO.AsString;
        ModuloBD.QryExecute.ExecSQL;
        qryanchospagasoc.Next;
        inc(cantreg);
      end;

      s := 'select nombre,id_operador from operador where login=''' +
        mainform.login + '''';
      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.open;
      nombre_operador := ModuloBD.qSS_Query1.FieldByName('nombre').AsString;
      idoperadorlogin := ModuloBD.qSS_Query1.FieldByName('id_operador')
        .AsString;

      s := 'Insert into operador_transaccion (id_operador,numero_ip,login,id_tipo_registro,fecha,observacion,hora,turno) '
        + 'values (' + idoperadorlogin + ',' + quotedstr(GetLocalIP) + ',''' +
        mainform.login + ''',94,''' + Fechabd(date) + ''',' + '''Se asociaron '
        + inttostr(cantreg) + ' registros al nro factura: ' +
        edasocianrofactu.Text + ''',''' + formatdatetime('hh:nn:ss', time)
        + ''',1)';
      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.ExecSQL;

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

procedure TFrmMAnulaVtaDiasAnt.btncancelarClick(Sender: TObject);
begin
  Panelasociar.Visible := False;
  Panelasociar.SendToBack;
  edasocianrofactu.Text := '';

end;

procedure TFrmMAnulaVtaDiasAnt.btnconsultaClick(Sender: TObject);
var
  filtrofechas: string;
begin

  if ednrocuenta.Text = '' then begin

    filtrofechas := '1=2';

    qryanualvta.close;
    qryanualvta.SQL.Text :=
        'SELECT distinct dbo.mesahist.ID_MESA,dbo.mesahist.NUMERO_FOLIO,dbo.mesahist.NUMERO, dbo.mesahist.ID_CLIENTE, '
      + 'dbo.ventahist.CENTROINGRESO,dbo.ventahist.ID_BODEGA,dbo.ventahist.ID_PEDIDOPADRE, '
      + 'dbo.ventahist.ID_PERIODOATENCION,Format(dbo.ventahist.HORA, ' + quotedstr('hh:mm') + ') as hora,dbo.ventahist.ID_OPERADOR, '
      + 'count(dbo.ventahist.CANTIDAD) as totalcant,sum(dbo.ventahist.PRECIOUNIT*dbo.ventahist.cantidad) as totprecio, '
      + 'dbo.clientes.NOMBRE, dbo.clientes.RUT,dbo.ventahist.cantidad, dbo.ventahist.ID_MESA, dbo.ventahist.FECHA, dbo.ventahist.PRECIOUNIT, '
      + 'dbo.ventahist.ID_PRODUCTO,  dbo.producto.DESCRIPCION FROM  dbo.ventahist '
      + 'LEFT OUTER JOIN dbo.mesahist ON (dbo.ventahist.ID_MESA = dbo.mesahist.ID_MESA) '
      + 'LEFT OUTER JOIN dbo.clientes ON (dbo.mesahist.ID_CLIENTE = dbo.clientes.id_cliente) '
      + 'LEFT OUTER JOIN dbo.producto ON (dbo.ventahist.ID_PRODUCTO = dbo.producto.ID_PRODUCTO) '
      + 'where  ' + filtrofechas
      + 'group by dbo.mesahist.ID_MESA, dbo.mesahist.NUMERO_FOLIO,  dbo.mesahist.ID_CLIENTE, dbo.mesahist.NUMERO, '
      + 'dbo.clientes.NOMBRE,  dbo.clientes.RUT,  dbo.ventahist.FECHA, dbo.ventahist.CENTROINGRESO, '
      + 'dbo.ventahist.ID_BODEGA,dbo.ventahist.ID_PEDIDOPADRE,dbo.ventahist.ID_PERIODOATENCION, '
      + 'dbo.ventahist.ID_PRODUCTO,hora ,dbo.ventahist.ID_OPERADOR, '
      + 'dbo.ventahist.PRECIOUNIT, dbo.ventahist.CANTIDAD, dbo.ventahist.ID_PRODUCTO, dbo.producto.DESCRIPCION, '
      + 'dbo.ventahist.ID_MESA,dbo.ventahist.cantidad';

    qryanualvta.open;

    exit;

  end;

  consulta;

end;

function TFrmMAnulaVtaDiasAnt.LastDoctos_Anul: Integer;
begin
  Result := 0;
  ModuloBD.qSS1.close;
  ModuloBD.qSS1.SQL.Text := 'select IDENT_CURRENT(' + quotedstr('Doctos_Anul') +
    ') as lastid';
  ModuloBD.qSS1.open;
  Result := ModuloBD.qSS1.FieldByName('lastid').AsInteger;

end;

function TFrmMAnulaVtaDiasAnt.prorrateo: boolean;
var
  nombre_operador, id_turno, s, txtfpago, Txt_TotalDocto, idmesa, id_operador,
    id_operador2, Id_pedidoanul, Hora_digitadoanul, newid, preciou, nrofolio,
    idrazonanul, cant, idproducto: string;
  LHandler: TIdSSLIOHandlerSocketOpenSSL;
  html: string;
  StrJson: string;
  ArchLog: textfile;
  NombreLog: string;
  IdFuncionario, tipo_boleta, txttipodocto, ArmaURL: string;
  jsResponse: TJSONValue;
  jsRequest: TJSONObject;
  JSON_RETORNADO: TStringStream;
  snmesa, scentroingre, sidbodega, spedidopadre, speriodoaten, shora,
    sidoperador, respuesta, ncuenta, JSON, NUMERO_FOLIO_ANULACION, Id_comision,
    nomoperador, IdTransaccion, IdDesctoPlanilla, NumeroFolioAPI: string;
  Monto: real;
  LJsonObj: TJSONObject;
  jsonToSend: TStringStream;
  Status: TJSONValue;
  NUMEROFOLIOMESAHIST, Detalle, URL_API_FUNCIONARIOS, correlativo: string;
begin
  Result := False;
  ModuloBD.QryExecute.close;
  ModuloBD.QryExecute.SQL.Text :=
    'select count(id_mesa) as cuantos from prorrateo_cuenta where id_mesa=' +
    trim(ednrocuenta.Text);
  ModuloBD.QryExecute.open;

  if ModuloBD.QryExecute.FieldByName('cuantos').AsInteger > 0 then
  begin
    Result := true;

    // BY HSB    DESCUENTO POR PLANILLA
    s := 'select id, id_transaccion_api,numero_folio,consumo from descuento_planilla where id_mesa='
      + trim(ednrocuenta.Text);

    PQueryAdo(ModuloBD.qSS1, s, 'o', '');
    ModuloBD.qSS1.First;
    while not ModuloBD.qSS1.eof do
    begin

      if ModuloBD.qSS1.FieldByName('id_transaccion_api').AsString <> '' then
      begin
        IdTransaccion := ModuloBD.qSS1.FieldByName
          ('id_transaccion_api').AsString;
        IdDesctoPlanilla := ModuloBD.qSS1.FieldByName('id').AsString;
        NumeroFolioAPI := ModuloBD.qSS1.FieldByName('numero_folio').AsString;
        Monto := ModuloBD.qSS1.FieldByName('consumo').AsFloat;

        NombreLog := ExtractFilePath(ParamStr(0)) + 'LogAPI_FUNCIONARIOS.txt';
        AssignFile(ArchLog, NombreLog);
{$I-}
        System.append(ArchLog);
{$I+}
        if IOResult <> 0 then
          Rewrite(ArchLog);

        Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
        Writeln(ArchLog, 'Proceso: AnulaTransaccion');

        s := 'select url_api_funcionarios_pdv from conf_sistema';
        PQueryAdo(ModuloBD.qSS, s, 'o', '');
        if ModuloBD.qSS.FieldByName('url_api_funcionarios_pdv').AsString = ''
        then
        begin
          ShowMessage
            ('Imposible continuar. Debe especificar la URL DEL SERVICIO DE FUNCIONARIOS'
            + chr(13) + 'Ejecución terminada.');
          Halt;
        end
        else
          URL_API_FUNCIONARIOS := ModuloBD.qSS.FieldByName
            ('url_api_funcionarios_pdv').AsString;

        JSON := '{}';
        ArmaURL := URL_API_FUNCIONARIOS + '/Funcionario/anular_cobro?id=' +
          IdTransaccion;
        jsonToSend := TStringStream.Create(JSON);
        LHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);

        API_Funcionarios.IOHandler := LHandler;
        API_Funcionarios.Request.ContentType := 'application/json';
        API_Funcionarios.Request.ContentEncoding := 'utf-8';
        API_Funcionarios.Request.BasicAuthentication := False;
        API_Funcionarios.Request.Method := 'POST';
        API_Funcionarios.HandleRedirects := true;
        API_Funcionarios.ReadTimeout := 20000;
        Try
          FrmMAnulaVtaDiasAnt.caption :=
            'Conectando con la API de funcionarios...';
          Writeln(ArchLog, 'API: ' + ArmaURL);
          html := API_Funcionarios.Post(ArmaURL, jsonToSend);
        Except
          on E: Exception do
          begin
            Writeln(ArchLog, E.ClassName);
            Writeln(ArchLog, E.Message);
          end;
        End;
        Writeln(ArchLog, html);
        Writeln(ArchLog,
          '--------------------------------------------------------------------------------------');
        CloseFile(ArchLog);

        // FrmOperacion.caption:='';
        if html = '' then
          ShowMessage
            ('Se ha producido un error en la comunicación con la API de Funcionarios.')
        else
        begin
          JSON_RETORNADO := TStringStream.Create(html, TEncoding.UTF8);
          Detalle := StreamToString(JSON_RETORNADO);
          LJsonObj := TJSONObject.ParseJSONValue
            (TEncoding.ASCII.GetBytes(Detalle), 0) as TJSONObject;

          Status := LJsonObj.Get('success').JsonValue;

          if StrToInt(Status.Value) <> 1 then
            ShowMessage
              ('Se ha producido un error en la comunicación con la API de Funcionarios.');

        end;

        s := 'update descuento_planilla set estado=''A'' where id=' +
          IdDesctoPlanilla;
        PQueryAdo(ModuloBD.QryExecute, s, 'e', '');

        id_turno := inttostr(FnSelectTurno);

        QryExecute.close;
        QryExecute.SQL.Text := 'select * from operador where login =' + #39 +
          mainform.login + #39;
        QryExecute.open;
        id_operador := QryExecute.FieldByName('id_operador').AsString;
        nombre_operador := QryExecute.FieldByName('nombre').AsString;

        // Operador Transacción Doctos_Anul
        s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
          + 'N_REGISTRO,FECHA,OBSERVACION,HORA,TURNO,ID_MESA) VALUES (' +
          id_operador + ',' + '''' + nombre_operador + ''',' + '49,' + '''' +
          NumeroFolioAPI + ''',' + '''' + DiaFiscalBD + ''',' +
          '''Anulo DOCUMENTO Nº ' + NumeroFolioAPI +
          '. Descuento por planilla, por un total de $ ' + FloatToStr(Monto) +
          ''',' + '''' + TimeToStr(time) + ''',' + id_turno + ',' +
          trim(ednrocuenta.Text) + ')';
        PQueryAdo(ModuloBD.qSS3, s, 'e',
          'AnulaDocto:Insertando Anulacion en operador_transaccion');
      end;
      ModuloBD.qSS1.Next;
    end;

    // BY HSB    NUMERO DE FOLIO
    s := 'select id_comision from conf_sistema';
    PQueryAdo(ModuloBD.qSS4, s, 'o', '');
    Id_comision := ModuloBD.qSS4.FieldByName('id_comision').AsString;

    NombreLog := ExtractFilePath(ParamStr(0)) + 'LogAPI_FUNCIONARIOS.txt';
    AssignFile(ArchLog, NombreLog);
{$I-}
    System.append(ArchLog);
{$I+}
    if IOResult <> 0 then
      Rewrite(ArchLog);

    Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
    Writeln(ArchLog, 'Proceso: AnulaTransaccion, obtengo folio de anulacion');

    s := 'select url_api_funcionarios_pdv from conf_sistema';
    PQueryAdo(ModuloBD.qSS, s, 'o', '');
    if ModuloBD.qSS.FieldByName('url_api_funcionarios_pdv').AsString = '' then
    begin
      ShowMessage
        ('Imposible continuar. Debe especificar la URL DEL SERVICIO DE FUNCIONARIOS'
        + chr(13) + 'Ejecución terminada.');
      Halt;
    end
    else
      URL_API_FUNCIONARIOS := ModuloBD.qSS.FieldByName
        ('url_api_funcionarios_pdv').AsString;

    JSON := '{}';
    ArmaURL := URL_API_FUNCIONARIOS +
      '/Comision/correlativoAnulacionBoleta/?id_comision=' + Id_comision;
    jsonToSend := TStringStream.Create(JSON);
    LHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);

    API_Funcionarios.IOHandler := LHandler;
    API_Funcionarios.Request.ContentType := 'application/json';
    API_Funcionarios.Request.ContentEncoding := 'utf-8';
    API_Funcionarios.Request.BasicAuthentication := False;
    API_Funcionarios.Request.Method := 'POST';
    API_Funcionarios.HandleRedirects := true;
    API_Funcionarios.ReadTimeout := 20000;
    Try
      // FrmOperacion.caption := 'Conectando con la API de funcionarios...';
      Writeln(ArchLog, 'API: ' + ArmaURL);
      html := API_Funcionarios.Post(ArmaURL, jsonToSend);
    Except
      on E: Exception do
      begin
        Writeln(ArchLog, E.ClassName);
        Writeln(ArchLog, E.Message);
      end;
    End;
    Writeln(ArchLog, html);
    Writeln(ArchLog,
      '--------------------------------------------------------------------------------------');
    CloseFile(ArchLog);

    // FrmOperacion.caption := '';
    if html = '' then
    begin
      ShowMessage
        ('Se ha producido un error en la comunicación con la API de folios.');
      NUMERO_FOLIO_ANULACION := trim(ednrocuenta.Text);
    end
    else
    begin
      JSON_RETORNADO := TStringStream.Create(html, TEncoding.UTF8);
      Detalle := StreamToString(JSON_RETORNADO);
      LJsonObj := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(Detalle),
        0) as TJSONObject;

      Status := LJsonObj.Get('success').JsonValue;

      if StrToInt(Status.Value) = 1 then
      begin
        NUMERO_FOLIO_ANULACION := LJsonObj.Get('correlativo').JsonValue.Value;

      end
      else
      begin
        ShowMessage
          ('Se ha producido un error en la información enviada a la API de folios.'
          + chr(13) + 'Se imprimira un folio manual.');
        NUMERO_FOLIO_ANULACION := trim(ednrocuenta.Text);

      end;
    end;

    QryExecute.close;
    QryExecute.SQL.Text := 'select * from operador where login =' + #39 +
      mainform.login + #39;
    QryExecute.open;
    id_operador := QryExecute.FieldByName('id_operador').AsString;
    nombre_operador := QryExecute.FieldByName('nombre').AsString;

    s := 'select id, id_transaccion_api,numero_folio,consumo,id_funcionario from descuento_planilla where id_mesa='
      + trim(ednrocuenta.Text);
    PQueryAdo(ModuloBD.qSS1, s, 'o', '');

    while Not(ModuloBD.qSS1.eof) DO
    begin
      if ModuloBD.qSS1.FieldByName('id_transaccion_api').AsString <> '' then
      begin
        IdFuncionario := ModuloBD.qSS1.FieldByName('id_funcionario').AsString;
        IdDesctoPlanilla := ModuloBD.qSS1.FieldByName('id').AsString;
        NumeroFolioAPI := ModuloBD.qSS1.FieldByName('numero_folio').AsString;
        Monto := ModuloBD.qSS1.FieldByName('consumo').AsFloat;

        s := 'insert into folios_doctos_anul (id_mesa_original,numero_folio,fecha,hora,id_operador,'
          + 'razon_anulacion,numero_folio_anulado,id_funcionario) values (' +
          trim(ednrocuenta.Text) + ',' + NUMERO_FOLIO_ANULACION + ',' + '''' +
          DiaFiscalBD + ''',' + '''' + TimeToStr(time) + ''',' + id_operador +
          ',' + '''' + trim(edrazon.Text) + ''',' + NumeroFolioAPI + ',' + ''''
          + IdFuncionario + ''')';
        PQueryAdo(ModuloBD.qSS3, s, 'e', '');
      end;

      ModuloBD.qSS1.Next;
    end;

  end;
end;

procedure TFrmMAnulaVtaDiasAnt.btnpagarClick(Sender: TObject);
var

   i, j : Integer;

   nombre_operador, id_turno, s, txtfpago, Txt_TotalDocto, idmesa, id_operador, id_operador2, Id_pedidoanul,
   Hora_digitadoanul, newid, preciou, nrofolio, idrazonanul, cant, idproducto, html, StrJson, NombreLog,
   IdFuncionario, tipo_boleta, txttipodocto, ArmaURL, snmesa, scentroingre, sidbodega, spedidopadre, speriodoaten,
   shora, sidoperador, respuesta, ncuenta, JSON, NUMERO_FOLIO_ANULACION, URL_API_HOTELES, Id_comision, nomoperador,
   IdTransaccion, IdDesctoPlanilla, NumeroFolioAPI, NUMEROFOLIOMESAHIST, Detalle, URL_API_FUNCIONARIOS,
   correlativo : string;

   TempBookmark: TBookmark;

   mesaslist: TStringList;

   agregomesa: boolean;

   LHandler: TIdSSLIOHandlerSocketOpenSSL;

   ArchLog: textfile;

   jsResponse, Status : TJSONValue;

   jsRequest, LJsonObj : TJSONObject;

   JSON_RETORNADO, jsonToSend : TStringStream;

   Monto: real;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'select count(id_mesa) as cuantos from ventahist where ID_PERIODO < (select max(id_periodo) as maximo from periodo) '
      + 'and id_mesa = ' + qryanualvtaID_MESA.AsString;

   PQueryAdo(QryExecute, s, 'o', '');

   if QryExecute.FieldByName('cuantos').AsInteger > 0 then begin

      ShowMessage('Esta venta no esta dentro del Periodo Actual!.');

      exit;

   end;


   if trim(edrazon.Text) = '' then begin

      ShowMessage('debe detallar una Razón de eliminación');

      edrazon.SetFocus;

      exit;

   end;

   if MessageDlg('¿Desea Anular estos Registros?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      mesaslist := TStringList.Create;

      try

         // BY HSB anulo por prorrateo
         prorrateo;

         qryanualvta.DisableControls;

         qryanualvta.First;

         while not qryanualvta.eof do begin

            IdFuncionario := qryanualvtaID_CLIENTE.AsString;
            idmesa        := qryanualvtaID_MESA.AsString;
            nrofolio      := qryanualvtaNUMERO_FOLIO.AsString;
            idproducto    := qryanualvtaID_PRODUCTO.AsString;
            cant          := qryanualvtatotalcant.AsString;
            preciou       := qryanualvtatotprecio.AsString;
            scentroingre  := qryanualvtaCENTROINGRESO.AsString;
            sidbodega     := qryanualvtaID_BODEGA.AsString;
            spedidopadre  := qryanualvtaID_PEDIDOPADRE.AsString;
            speriodoaten  := qryanualvtaID_PERIODOATENCION.AsString;
            shora         := qryanualvtahora.AsString;
            sidoperador   := qryanualvtaID_OPERADOR.AsString;
            snmesa        := qryanualvtaNUMERO.AsString;;
            agregomesa    := true;

            for j := 0 to mesaslist.Count - 1 do begin

               if mesaslist[j] = idmesa then begin

                  agregomesa := False;

                  break;

               end;

            end;

            if   agregomesa
            then mesaslist.Add(idmesa);

            s := 'select tipo_pago,id_tipopago,id_turno,monto,id_operador from fpago_mesahist where id_mesa=' + idmesa + ' and monto>0';
            PQueryAdo(QryExecute, s, 'o', '');

            txtfpago := QryExecute.FieldByName('tipo_pago').AsString;
            Txt_TotalDocto := formatfloat('0.00', QryExecute.FieldByName('monto').AsFloat);

            if   QryExecute.FieldByName('id_turno').AsString = ''
            then id_turno := '0'
            else id_turno := QryExecute.FieldByName('id_turno').AsString;

            if   QryExecute.FieldByName('id_operador').AsString = ''
            then id_operador2 := '0'
            else id_operador2 := QryExecute.FieldByName('id_operador').AsString;

            QryExecute.SQL.Clear;
            QryExecute.SQL.Text := 'select * from operador where login =' + #39 + mainform.login + #39;
            QryExecute.open;

            id_operador     := QryExecute.FieldByName('id_operador').AsString;
            nombre_operador := QryExecute.FieldByName('nombre').AsString;

            QryExecute.SQL.Clear;
            QryExecute.SQL.Text := 'select id_ventahist,convert(varchar,hora,8) as hora from ventahist where id_mesa = ' + idmesa;
            QryExecute.open;

            Id_pedidoanul := QryExecute.FieldByName('id_ventahist').AsString;
            Hora_digitadoanul := QryExecute.FieldByName('hora').AsString;

            QryExecute.SQL.Clear;
            QryExecute.SQL.Text := 'select id_razon from razones WHERE DESCRIPCION = ' + quotedstr('CUENTA ANULADA DESDE EL BACKOFFICE');
            QryExecute.open;

            idrazonanul := QryExecute.FieldByName('id_razon').AsString;

            FormatSettings.DateSeparator:='-';
            FormatSettings.ShortDateFormat:='yyyy-mm-dd';

            s := 'insert into pedido_anul (ID_PEDIDO,ID_CENTROINGRESO,ID_PERIODOATENCION,ID_BODEGA,ID_MESA,ID_OPERADOR_AUTORIZA,ID_OPERADOR,ID_PRODUCTO,PRECIOUNIT,CANTIDAD,'
               + 'HORA,ID_TURNO,FECHA,ESTADO,TIPO_ACCION,ESTADO_ANUL,ID_RAZON,CLASEPRODUCTO,NMESA,HORA_DIGITADO) values ('
               + Id_pedidoanul + ',' + scentroingre + ',' + speriodoaten + ','
               + sidbodega + ',' + idmesa + ',' + id_operador + ',' + id_operador2 + ','
               + idproducto + ',' + preciou + ',' + cant + ','
               + quotedstr(TimeToStr(time)) + ',' + id_turno + ','
               + quotedstr(Fechabd(date)) + ',' + quotedstr('E') + ','
               + quotedstr('ELIMINA') + ',1,' + idrazonanul + ',1,' + snmesa + ','
               + quotedstr(Hora_digitadoanul) + ')';

            PQueryAdo(QryExecute, s, 'e', '');

            newid := inttostr(LastDoctos_Anul);

            FormatSettings.DateSeparator:='-';
            FormatSettings.ShortDateFormat:='yyyy-mm-dd';

            s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
               + 'N_REGISTRO,FECHA,OBSERVACION,HORA,TURNO,ID_MESA) VALUES ('
               + id_operador + ','
               + quotedstr(nombre_operador) + ','
               + '49,'
               + quotedstr(nrofolio) + ','
               + quotedstr(Fechabd(date)) + ','
               + quotedstr('Anulo '
               + 'BOLETA-CCENTRAL-CAJA-CAF - '
               + idproducto
               + ' Nº ' + nrofolio + '. Por un total de $ ' + Txt_TotalDocto) + ','
               + quotedstr(TimeToStr(time)) + ','
               + id_turno + ','
               + idmesa + ')';

            PQueryAdo(QryExecute, s, 'e', '');

            qryanualvta.Next;

         end;

         qryanualvta.EnableControls;

         /// Borro las mesas
         for i := 0 to mesaslist.Count - 1 do begin

            s := 'select * from docto_cliente where id_mesa=' + mesaslist[i];
            PQueryAdo(ModuloBD.qSS1, s, 'o', '');

            txttipodocto := ModuloBD.qSS1.FieldByName('id_tipoDocto').AsString;

            if   Copy(ModuloBD.qSS1.FieldByName('ndocto').AsString, 1, 1) = 'F'
            then tipo_boleta := 'BOLETA FISCAL'
            else
            if   Copy(ModuloBD.qSS1.FieldByName('ndocto').AsString, 1, 1) = 'M'
            then tipo_boleta := 'BOLETA MANUAL'
            else tipo_boleta := '';

            if ModuloBD.qSS1.RecordCount > 0 then begin

              s := 'select tipo_pago,id_tipopago,id_turno,monto,id_operador from fpago_mesahist where id_mesa='
                + mesaslist[i] + ' and monto>0';
              PQueryAdo(QryExecute, s, 'o', '');
              txtfpago := QryExecute.FieldByName('tipo_pago').AsString;
              Txt_TotalDocto := formatfloat('0.00',
                QryExecute.FieldByName('monto').AsFloat);
              id_turno := QryExecute.FieldByName('id_turno').AsString;
              id_operador := QryExecute.FieldByName('id_operador').AsString;

              FormatSettings.DateSeparator:='-';
              FormatSettings.ShortDateFormat:='yyyy-mm-dd';

              s := 'insert into Doctos_Anul (id_tipoDocto,numero,fecha,nmesa,id_mesa,'
                + 'id_operador,monto,tipo_documento,id_turno,nombre_caja) values ('
                + txttipodocto + ',' + nrofolio + ',' + quotedstr(Fechabd(date)) +
                ',' + mesaslist[i] + ',' + mesaslist[i] + ',' + id_operador + ',' +
                Txt_TotalDocto + ',' + quotedstr(tipo_boleta) + ',' + id_turno + ','
                + quotedstr(PC_name) + ')';

              PQueryAdo(QryExecute, s, 'e', '');

            end;

            // BY HSB anula cargo a al habitacion ver que se debe enviar
            NombreLog := ExtractFilePath(ParamStr(0)) + 'LogANULARVENTAANT_CARGOHABITACION.txt';
            AssignFile(ArchLog, NombreLog);
            {$I-}
            System.append(ArchLog);
            {$I+}

            if IOResult <> 0 then
              Rewrite(ArchLog);

            Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
            Writeln(ArchLog, 'Proceso: AnulaTransaccion, CargoHabitacion');

            RESTRequest.ResetToDefaults;
            RESTResponse.ResetToDefaults;
            RESTClient.ResetToDefaults;

            s := 'select URL_API_HOTELES_PDV from conf_sistema';
            ModuloBD.qSS_Query1.close;
            ModuloBD.qSS_Query1.SQL.Clear;
            ModuloBD.qSS_Query1.SQL.Add(s);
            ModuloBD.qSS_Query1.open;

            RESTClient.BaseURL := ModuloBD.qSS_Query1.FieldByName
              ('URL_API_HOTELES_PDV').AsString;

            RESTRequest.Resource := '/CargoHabitacion/anularCargoHabitacion';

            RESTRequest.Method := TRESTRequestMethod.rmPOST;
            RESTRequest.Response := RESTResponse;
            RESTRequest.ClearBody;
            jsRequest := TJSONObject.Create();
            jsRequest.AddPair('cuenta', mesaslist[i]);
            // jsRequest.AddPair('id_pedido', npedido.Text);
            RESTRequest.AddBody(jsRequest);
            jsRequest.Free();

            s := 'select API_KEY_HOTELES from conf_sistema';
            ModuloBD.qSS_Query1.close;
            ModuloBD.qSS_Query1.SQL.Clear;
            ModuloBD.qSS_Query1.SQL.Add(s);
            ModuloBD.qSS_Query1.open;

            RESTRequest.AddParameter('Content-Type', 'application/json',
              TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);
            RESTRequest.AddParameter('Accept', 'application/json',
              TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);

            RESTRequest.Params.AddItem('api_key',
              ModuloBD.qSS_Query1.FieldByName('API_KEY_HOTELES').AsString,
              TRESTRequestParameterKind.pkHTTPHEADER, [poAutoCreated]);
            TRY
              RESTRequest.Execute;
            EXCEPT
               Writeln(ArchLog, RESTClient.BaseURL);
               Writeln(ArchLog, RESTRequest.Resource);
            END;

            respuesta := RESTResponse.Content;

            Writeln(ArchLog, respuesta);
            Writeln(ArchLog,
              '--------------------------------------------------------------------------------------');
            CloseFile(ArchLog);

            NUMERO_FOLIO_ANULACION := mesaslist[i];

            // BY HSB    DESCUENTO POR PLANILLA
            s := 'select id, id_transaccion_api,numero_folio,consumo from descuento_planilla where id_mesa='
              + mesaslist[i];
            PQueryAdo(ModuloBD.qSS1, s, 'o', '');
            if ModuloBD.qSS1.FieldByName('id_transaccion_api').AsString <> '' then
            begin
              IdTransaccion := ModuloBD.qSS1.FieldByName
                ('id_transaccion_api').AsString;
              IdDesctoPlanilla := ModuloBD.qSS1.FieldByName('id').AsString;
              NumeroFolioAPI := ModuloBD.qSS1.FieldByName('numero_folio').AsString;
              Monto := ModuloBD.qSS1.FieldByName('consumo').AsFloat;

              NombreLog := ExtractFilePath(ParamStr(0)) + 'LogAPI_FUNCIONARIOS.txt';
              AssignFile(ArchLog, NombreLog);
              {$I-}
              System.append(ArchLog);
              {$I+}

              if IOResult <> 0 then
                Rewrite(ArchLog);

              Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
              Writeln(ArchLog, 'Proceso: AnulaTransaccion');

              s := 'select url_api_funcionarios_pdv from conf_sistema';
              PQueryAdo(ModuloBD.qSS, s, 'o', '');
              if ModuloBD.qSS.FieldByName('url_api_funcionarios_pdv').AsString = ''
              then
              begin
                ShowMessage
                  ('Imposible continuar. Debe especificar la URL DEL SERVICIO DE FUNCIONARIOS'
                  + chr(13) + 'Ejecución terminada.');
                Halt;
              end
              else
                URL_API_FUNCIONARIOS := ModuloBD.qSS.FieldByName('url_api_funcionarios_pdv').AsString;

              JSON := '{}';
              ArmaURL := URL_API_FUNCIONARIOS + '/Funcionario/anular_cobro?id=' +
                IdTransaccion;
              jsonToSend := TStringStream.Create(JSON);
              LHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);

              API_Funcionarios.IOHandler := LHandler;
              API_Funcionarios.Request.ContentType := 'application/json';
              API_Funcionarios.Request.ContentEncoding := 'utf-8';
              API_Funcionarios.Request.BasicAuthentication := False;
              API_Funcionarios.Request.Method := 'POST';
              API_Funcionarios.HandleRedirects := true;
              API_Funcionarios.ReadTimeout := 20000;
              Try
                FrmMAnulaVtaDiasAnt.caption :=
                  'Conectando con la API de funcionarios...';
                Writeln(ArchLog, 'API: ' + ArmaURL);
                html := API_Funcionarios.Post(ArmaURL, jsonToSend);
              Except
                on E: Exception do
                begin
                  Writeln(ArchLog, E.ClassName);
                  Writeln(ArchLog, E.Message);
                end;
              End;
              Writeln(ArchLog, html);
              Writeln(ArchLog,
                '--------------------------------------------------------------------------------------');
              CloseFile(ArchLog);

              // FrmOperacion.caption:='';
              if html = '' then
                ShowMessage('Se ha producido un error en la comunicación con la API de Funcionarios.')
              else
              begin
                JSON_RETORNADO := TStringStream.Create(html, TEncoding.UTF8);
                Detalle := StreamToString(JSON_RETORNADO);
                LJsonObj := TJSONObject.ParseJSONValue
                  (TEncoding.ASCII.GetBytes(Detalle), 0) as TJSONObject;

                Status := LJsonObj.Get('success').JsonValue;

                if StrToInt(Status.Value) <> 1 then
                  ShowMessage
                    ('Se ha producido un error en la comunicación con la API de Funcionarios.');

              end;

              s := 'update descuento_planilla set estado=''A'' where id=' +
                IdDesctoPlanilla;
              PQueryAdo(ModuloBD.qSS1, s, 'e', '');

              id_turno := inttostr(FnSelectTurno);

              QryExecute.SQL.Clear;
              QryExecute.SQL.Text := 'select * from operador where login =' + #39 +
                mainform.login + #39;
              QryExecute.open;
              id_operador := QryExecute.FieldByName('id_operador').AsString;
              nombre_operador := QryExecute.FieldByName('nombre').AsString;

              FormatSettings.DateSeparator:='-';
              FormatSettings.ShortDateFormat:='yyyy-mm-dd';

              // Operador Transacción Doctos_Anul
              s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
                + 'N_REGISTRO,FECHA,OBSERVACION,HORA,TURNO,ID_MESA) VALUES (' +
                id_operador + ',' + '''' + nombre_operador + ''',' + '49,' + '''' +
                NumeroFolioAPI + ''',' + '''' + DiaFiscalBD + ''',' +
                '''Anulo DOCUMENTO Nº ' + NumeroFolioAPI +
                '. Descuento por planilla, por un total de $ ' + FloatToStr(Monto) +
                ''',' + '''' + TimeToStr(time) + ''',' + id_turno + ',' +
                mesaslist[i] + ')';
              PQueryAdo(ModuloBD.qSS3, s, 'e',
                'AnulaDocto:Insertando Anulacion en operador_transaccion');
            end;

            // BY HSB    NUMERO DE FOLIO
            s := 'select id_comision from conf_sistema';
            PQueryAdo(ModuloBD.qSS4, s, 'o', '');
            Id_comision := ModuloBD.qSS4.FieldByName('id_comision').AsString;

            NombreLog := ExtractFilePath(ParamStr(0)) + 'LogAPI_FUNCIONARIOS.txt';
            AssignFile(ArchLog, NombreLog);
            {$I-}
            System.append(ArchLog);
            {$I+}

            if IOResult <> 0 then
              Rewrite(ArchLog);

            Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
            Writeln(ArchLog,
              'Proceso: AnulaTransaccion, obtengo folio de anulacion');

            s := 'select url_api_funcionarios_pdv from conf_sistema';
            PQueryAdo(ModuloBD.qSS, s, 'o', '');
            if ModuloBD.qSS.FieldByName('url_api_funcionarios_pdv').AsString = ''
            then
            begin
              ShowMessage
                ('Imposible continuar. Debe especificar la URL DEL SERVICIO DE FUNCIONARIOS'
                + chr(13) + 'Ejecución terminada.');
              Halt;
            end
            else
              URL_API_FUNCIONARIOS := ModuloBD.qSS.FieldByName
                ('url_api_funcionarios_pdv').AsString;

            JSON := '{}';
            ArmaURL := URL_API_FUNCIONARIOS +
              '/Comision/correlativoAnulacionBoleta/?id_comision=' + Id_comision;
            jsonToSend := TStringStream.Create(JSON);
            LHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);

            API_Funcionarios.IOHandler := LHandler;
            API_Funcionarios.Request.ContentType := 'application/json';
            API_Funcionarios.Request.ContentEncoding := 'utf-8';
            API_Funcionarios.Request.BasicAuthentication := False;
            API_Funcionarios.Request.Method := 'POST';
            API_Funcionarios.HandleRedirects := true;
            API_Funcionarios.ReadTimeout := 20000;
            Try
              // FrmOperacion.caption := 'Conectando con la API de funcionarios...';
              Writeln(ArchLog, 'API: ' + ArmaURL);
              html := API_Funcionarios.Post(ArmaURL, jsonToSend);
            Except
              on E: Exception do
              begin
                Writeln(ArchLog, E.ClassName);
                Writeln(ArchLog, E.Message);
              end;
            End;
            Writeln(ArchLog, html);
            Writeln(ArchLog,
              '--------------------------------------------------------------------------------------');
            CloseFile(ArchLog);

            // FrmOperacion.caption := '';
            if html = '' then
            begin
              ShowMessage
                ('Se ha producido un error en la comunicación con la API de folios.');
              NUMERO_FOLIO_ANULACION := mesaslist[i];
            end
            else
            begin
              JSON_RETORNADO := TStringStream.Create(html, TEncoding.UTF8);
              Detalle := StreamToString(JSON_RETORNADO);
              LJsonObj := TJSONObject.ParseJSONValue
                (TEncoding.ASCII.GetBytes(Detalle), 0) as TJSONObject;

              Status := LJsonObj.Get('success').JsonValue;

              if StrToInt(Status.Value) = 1 then
              begin
                NUMERO_FOLIO_ANULACION := LJsonObj.Get('correlativo')
                  .JsonValue.Value;

              end
              else
              begin
                ShowMessage
                  ('Se ha producido un error en la información enviada a la API de folios.'
                  + chr(13) + 'Se imprimira un folio manual.');
                NUMERO_FOLIO_ANULACION := mesaslist[i];

              end;

              // BY HSB imprime reporte
              Application.CreateForm(TFrmRptAnulaVentasAnt, FrmRptAnulaVentasAnt);

              FrmRptAnulaVentasAnt.QRLabel2.caption := '';
              FrmRptAnulaVentasAnt.lblfiltro1.caption := 'Razón Eliminación: ' +
                trim(edrazon.Text);
              FrmRptAnulaVentasAnt.lblfiltro2.caption := 'Número Folio Anulación: '
                + NUMERO_FOLIO_ANULACION;

              FrmRptAnulaVentasAnt.QRLabel2.caption :=
                'REPORTE ANULACIÓN DE CUENTAS';

              FrmRptAnulaVentasAnt.tSSTable1.close;
              FrmRptAnulaVentasAnt.tSSTable1.open;

              FrmRptAnulaVentasAnt.QRLabel14.caption := 'Operador: ';

              s := 'select nombre,id_operador from operador where login=''' +
                mainform.login + '''';
              ModuloBD.qSS_Query1.close;
              ModuloBD.qSS_Query1.SQL.Clear;
              ModuloBD.qSS_Query1.SQL.Add(s);
              ModuloBD.qSS_Query1.open;
              nomoperador := ModuloBD.qSS_Query1.FieldByName('nombre').AsString;
              FrmRptAnulaVentasAnt.QRLabel14.caption := 'Operador: ' + nomoperador;

              FrmRptAnulaVentasAnt.qss_QueryDet.SQL.Clear;
              FrmRptAnulaVentasAnt.qss_QueryDet.SQL.Add(qryanualvta.SQL.Text);
              FrmRptAnulaVentasAnt.qss_QueryDet.open;
              FrmRptAnulaVentasAnt.QuickRep1.Preview;
              FrmRptAnulaVentasAnt.Destroy;

            end;

            NUMEROFOLIOMESAHIST := '0';
            s := 'select NUMERO_FOLIO FROM MESAHIST where id_mesa=' + mesaslist[i];
            ModuloBD.QryExecute.close;
            ModuloBD.QryExecute.SQL.Text := s;
            ModuloBD.QryExecute.open;

            NUMEROFOLIOMESAHIST := ModuloBD.QryExecute.FieldByName('NUMERO_FOLIO').AsString;

            FormatSettings.DateSeparator:='-';
            FormatSettings.ShortDateFormat:='yyyy-mm-dd';

            s := 'insert into folios_doctos_anul (id_mesa_original,numero_folio,fecha,hora,id_operador,'
              + 'razon_anulacion,numero_folio_anulado,id_funcionario) values (' +
              mesaslist[i] + ',' + NUMERO_FOLIO_ANULACION + ',' + '''' +
              Fechabd(date) + ''',' + '''' + TimeToStr(time) + ''',' + id_operador +
              ',' + '''' + trim(edrazon.Text) + ''',' + NUMEROFOLIOMESAHIST + ',' +
              '''' + IdFuncionario + ''')';
            PQueryAdo(ModuloBD.qSS1, s, 'e', '');

            s := 'update docto_cliente set estado =' + quotedstr('A') +
              ' where id_mesa=' + mesaslist[i];
            PQueryAdo(QryExecute, s, 'e', '');

            s := 'delete ventahist where id_mesa=' + mesaslist[i];
            PQueryAdo(QryExecute, s, 'e', '');

            s := 'delete mesahist where id_mesa=' + mesaslist[i];
            PQueryAdo(QryExecute, s, 'e', '');

            s := 'delete fpago_mesahist where id_mesa=' + mesaslist[i];
            PQueryAdo(QryExecute, s, 'e', '');

            s := 'delete credito_cliente where id_mesa=' + mesaslist[i];
            PQueryAdo(QryExecute, s, 'e', '');

         end;

         ednrocuenta.Text := '';
         edrazon.Text := '';

         qryanualvta.close;
         qryanualvta.SQL.Text :=
           'SELECT distinct dbo.mesahist.ID_MESA,dbo.mesahist.NUMERO_FOLIO,dbo.mesahist.NUMERO, dbo.mesahist.ID_CLIENTE, '
         + 'dbo.ventahist.CENTROINGRESO,dbo.ventahist.ID_BODEGA,dbo.ventahist.ID_PEDIDOPADRE, '
         + 'dbo.ventahist.ID_PERIODOATENCION,Format(dbo.ventahist.HORA, ' +  quotedstr('hh:mm') + ') as hora,dbo.ventahist.ID_OPERADOR, '
         + 'count(dbo.ventahist.CANTIDAD) as totalcant,sum(dbo.ventahist.PRECIOUNIT*dbo.ventahist.cantidad) as totprecio, '
         + 'dbo.clientes.NOMBRE, dbo.clientes.RUT,dbo.ventahist.cantidad, dbo.ventahist.ID_MESA, dbo.ventahist.FECHA, dbo.ventahist.PRECIOUNIT, '
         + 'dbo.ventahist.ID_PRODUCTO,  dbo.producto.DESCRIPCION FROM  dbo.ventahist '
         + 'LEFT OUTER JOIN dbo.mesahist ON (dbo.ventahist.ID_MESA = dbo.mesahist.ID_MESA) '
         + 'LEFT OUTER JOIN dbo.clientes ON (dbo.mesahist.ID_CLIENTE = dbo.clientes.id_cliente) '
         + 'LEFT OUTER JOIN dbo.producto ON (dbo.ventahist.ID_PRODUCTO = dbo.producto.ID_PRODUCTO) '
         + 'where  1=2 '
         + 'group by dbo.mesahist.ID_MESA, dbo.mesahist.NUMERO_FOLIO,  dbo.mesahist.ID_CLIENTE, dbo.mesahist.NUMERO, '
         + 'dbo.clientes.NOMBRE,  dbo.clientes.RUT,  dbo.ventahist.FECHA, dbo.ventahist.CENTROINGRESO, '
         + 'dbo.ventahist.ID_BODEGA,dbo.ventahist.ID_PEDIDOPADRE,dbo.ventahist.ID_PERIODOATENCION, '
         + 'dbo.ventahist.ID_PRODUCTO,hora ,dbo.ventahist.ID_OPERADOR, '
         + 'dbo.ventahist.PRECIOUNIT, dbo.ventahist.CANTIDAD,  dbo.ventahist.ID_PRODUCTO,  dbo.producto.DESCRIPCION, '
         + 'dbo.ventahist.ID_MESA,dbo.ventahist.cantidad';

         qryanualvta.open;

      except


      end;

      mesaslist.Free;

   end;

end;

procedure TFrmMAnulaVtaDiasAnt.cbfuncionarioClick(Sender: TObject);
begin
  consulta;
end;

procedure TFrmMAnulaVtaDiasAnt.CHKDEPTOClick(Sender: TObject);
begin
  if CHKDEPTO.Checked then
  begin
    chkfuncio.Checked := False;
    chnrocuenta.Checked := False;
    cbfuncionario.Enabled := False;
    ednrocuenta.Enabled := False;
    ednrocuenta.Text := '';
    Ednrofolio.Enabled := true;
    Ednrofolio.Text := '';
    Ednrofolio.SetFocus;

  end
  else
  begin
    chkfuncio.Checked := False;
    cbfuncionario.Enabled := true;
    Ednrofolio.Enabled := False;
    ednrocuenta.Enabled := False;
    consulta;
  end;

end;

procedure TFrmMAnulaVtaDiasAnt.chkfuncioClick(Sender: TObject);
begin
  if chkfuncio.Checked then
  begin
    CHKDEPTO.Checked := False;
    cbfuncionario.Enabled := true;
    Ednrofolio.Enabled := False;
    ednrocuenta.Enabled := False;
    chnrocuenta.Checked := False;
  end
  else
  begin
    CHKDEPTO.Checked := False;
    cbfuncionario.Enabled := False;
    Ednrofolio.Enabled := true;
    consulta;
  end;

end;

procedure TFrmMAnulaVtaDiasAnt.consulta;
var
  busquedacuenta, busquedadepto, busquedafuncio, filtrofechas: string;
begin

  busquedadepto := ' ';
  busquedafuncio := ' ';

  if chnrocuenta.Checked then
  begin
    busquedacuenta := ' dbo.mesahist.ID_MESA = ' + quotedstr(ednrocuenta.Text);


  end;

  filtrofechas := ' ';
  busquedafuncio := ' ';
  busquedadepto := ' ';

  qryanualvta.close;
  qryanualvta.SQL.Text :=
    ' SELECT distinct dbo.mesahist.ID_MESA, dbo.mesahist.NUMERO_FOLIO,dbo.mesahist.NUMERO, dbo.mesahist.ID_CLIENTE,'
    + 'dbo.ventahist.CENTROINGRESO,dbo.ventahist.ID_BODEGA,dbo.ventahist.ID_PEDIDOPADRE,'
    + 'dbo.ventahist.ID_PERIODOATENCION,Format(dbo.ventahist.HORA, ' +
    quotedstr('hh:mm') + ') as hora,dbo.ventahist.ID_OPERADOR,' +
    'count(dbo.ventahist.CANTIDAD) as totalcant,sum(dbo.ventahist.PRECIOUNIT*dbo.ventahist.cantidad) as totprecio,'
    + ' dbo.clientes.NOMBRE,dbo.ventahist.cantidad, dbo.clientes.RUT, dbo.ventahist.ID_MESA,  dbo.ventahist.FECHA, dbo.ventahist.PRECIOUNIT, '
    + ' dbo.ventahist.ID_PRODUCTO,  dbo.producto.DESCRIPCION FROM  dbo.ventahist  '
    + ' LEFT OUTER JOIN dbo.mesahist ON (dbo.ventahist.ID_MESA = dbo.mesahist.ID_MESA) '
    + ' LEFT OUTER JOIN dbo.clientes ON (dbo.mesahist.ID_CLIENTE = dbo.clientes.id_cliente)'
    + '  LEFT OUTER JOIN dbo.producto ON (dbo.ventahist.ID_PRODUCTO = dbo.producto.ID_PRODUCTO)'
    + ' where  ' + busquedacuenta +
    ' group by dbo.mesahist.ID_MESA, dbo.mesahist.NUMERO_FOLIO,  dbo.mesahist.ID_CLIENTE, dbo.mesahist.NUMERO,'
    + ' dbo.clientes.NOMBRE,  dbo.clientes.RUT,  dbo.ventahist.FECHA, dbo.ventahist.CENTROINGRESO, '
    + 'dbo.ventahist.ID_BODEGA,dbo.ventahist.ID_PEDIDOPADRE,dbo.ventahist.ID_PERIODOATENCION,'
    + 'dbo.ventahist.ID_PRODUCTO,hora ,dbo.ventahist.ID_OPERADOR,' +
    '  dbo.ventahist.PRECIOUNIT, dbo.ventahist.CANTIDAD,  dbo.ventahist.ID_PRODUCTO,  dbo.producto.DESCRIPCION,'
    + ' dbo.ventahist.ID_MESA,dbo.ventahist.cantidad';

  qryanualvta.open;
end;

procedure TFrmMAnulaVtaDiasAnt.FormShow(Sender: TObject);
begin
  fdesde.date := date;
  fhasta.date := date + 30;
  Tfiltro.ItemIndex := 0;
  chkfuncio.Checked := False;
  CHKDEPTO.Checked := False;
  QryCentroCosto.close;
  QryCentroCosto.open;
  qrydeptoasoc.close;
  qrydeptoasoc.open;
  QryClientes.close;
  QryClientes.open;

  Panelasociar.Visible := False;

  chnrocuenta.Checked := true;
  chnrocuenta.Enabled := False;
  ednrocuenta.Enabled := true;
  ednrocuenta.Text := '';
  ednrocuenta.SetFocus;

  Panelasociar.SendToBack;

end;

function TFrmMAnulaVtaDiasAnt.fueraperiodo: boolean;
begin

  Result := False;

  ModuloBD.QryExecute.close;
  ModuloBD.QryExecute.SQL.Text := 'select count(id_periodo) as cuantos from periodo where finicio>=' + quotedstr(Fechabd(qryanualvtaFECHA.AsDateTime))
                                + ' and (estado is null or estado=' + quotedstr('') + ')';

  ModuloBD.QryExecute.open;

  if   ModuloBD.QryExecute.FieldByName('cuantos').AsInteger > 0
  then Result := true;

end;

end.
