unit UFormRestauraPreciosFam;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, strutils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls, cxButtons,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmRestauraPreciosFam = class(TForm)
    Panel1: TPanel;
    btnsalir: TcxButton;
    btnacepta: TcxButton;
    Label1: TLabel;
    Qryexecute: TFDQuery;
    DataSource1: TDataSource;
    qryprecios_modificados_familia: TFDQuery;
    cbfechas: TcxLookupComboBox;
    qryprecios_modificados_familiafecha: TDateField;
    QryConfSistema: TFDQuery;
    QryConfSistemaID_CONF: TFDAutoIncField;
    QryConfSistemaRUT: TWideStringField;
    QryConfSistemaNOMBRE: TWideStringField;
    QryConfSistemaDIRECCION: TWideStringField;
    QryConfSistemasincronizador: TIntegerField;
    QryConfSistemaTELEFONO: TWideStringField;
    QryConfSistemaFAX: TWideStringField;
    QryConfSistemaemail: TWideStringField;
    QryConfSistemaLOGO: TBlobField;
    QryConfSistemaRUTCONTACTO: TWideStringField;
    QryConfSistemaCONTACTO: TWideStringField;
    QryConfSistemaTEL_CONTACTO: TWideStringField;
    QryConfSistemaOBSERVACION: TWideStringField;
    QryConfSistemaDIAFISCAL: TDateField;
    QryConfSistemaCOMISION: TSingleField;
    QryConfSistemaERROR: TWideStringField;
    QryConfSistemaIMP: TSingleField;
    QryConfSistemaPIE1: TWideStringField;
    QryConfSistemaPIE2: TWideStringField;
    QryConfSistemaPIE3: TWideStringField;
    QryConfSistemaPIE4: TWideStringField;
    QryConfSistemaPIE5: TWideStringField;
    QryConfSistemaPIE6: TWideStringField;
    QryConfSistemaPIE7: TWideStringField;
    QryConfSistemaPIE8: TWideStringField;
    QryConfSistemaPIE9: TWideStringField;
    QryConfSistemaPIE10: TWideStringField;
    QryConfSistemaCUENTACIERRE: TIntegerField;
    QryConfSistemaBD: TIntegerField;
    QryConfSistemaversion: TIntegerField;
    QryConfSistemacodigo: TWideStringField;
    QryConfSistemaw: TIntegerField;
    QryConfSistemacosteo: TIntegerField;
    QryConfSistemaarqueo: TIntegerField;
    QryConfSistemaIVA: TSingleField;
    QryConfSistemanservidor: TWideStringField;
    QryConfSistemaid_local: TIntegerField;
    QryConfSistemaglosa_convenio: TWideStringField;
    QryConfSistemapie_adicional: TWideMemoField;
    QryConfSistemaFOLIO: TIntegerField;
    QryConfSistemaCIERRE_INICIADO: TIntegerField;
    QryConfSistemacierre_turno: TIntegerField;
    QryConfSistemacierre_diario: TIntegerField;
    QryConfSistemaPRECIERRE: TIntegerField;
    QryConfSistemaNOMBRE_CLIENTE: TWideStringField;
    QryConfSistemaRUT_CLIENTE: TIntegerField;
    QryConfSistemaDV_CLIENTE: TWideStringField;
    QryConfSistemaVALOR_TIPO_CAMBIO: TSingleField;
    QryConfSistemaFOLIO_MONITOR: TIntegerField;
    QryConfSistemaCOMUNA: TWideStringField;
    QryConfSistemaCIUDAD: TWideStringField;
    QryConfSistemaACTIVIDAD_ECONOMICA: TWideStringField;
    QryConfSistemaID_LOCAL_SII: TIntegerField;
    QryConfSistemaRUT_DOCTO_ELECTRONICO: TIntegerField;
    QryConfSistemaDV_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemaNOMBRE_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemaGIRO_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemaCARPETA_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemaOFICINA_SII_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemaRESOLUCION_SII: TWideStringField;
    QryConfSistemaURL_CONSULTA_BOLETA: TWideStringField;
    QryConfSistemaURL_SERVICIO_SCOTIAPESOS: TWideStringField;
    QryConfSistemaCASA_MATRIZ_DTE: TWideStringField;
    QryConfSistemaCALLE_CASA_MATRIZ_DTE: TWideStringField;
    QryConfSistemaCOMUNA_CASA_MATRIZ_DTE: TWideStringField;
    QryConfSistemaCIUDAD_CASA_MATRIZ_DTE: TWideStringField;
    QryConfSistemaURL_FACTURACION_ACEPTA: TWideStringField;
    QryConfSistemaURL_ECOMMERCE: TWideStringField;
    QryConfSistemaURL_SERVIDOR_IMPRESION: TWideStringField;
    QryConfSistemaPUERTO_SERVIDOR_IMPRESION: TWideStringField;
    QryConfSistemaURL_SERVIDOR_SUBE_CLOUD: TWideStringField;
    QryConfSistematiempo_alert_1: TIntegerField;
    QryConfSistematiempo_alert_2: TIntegerField;
    QryConfSistematiempo_alert_3: TIntegerField;
    QryConfSistemaSUBE_COSTOS_STOCK: TIntegerField;
    QryConfSistemaCOMUNA_LOCAL: TWideStringField;
    QryConfSistemaCIUDAD_LOCAL: TWideStringField;
    QryConfSistemaCODIGO_VERSION: TWideStringField;
    QryConfSistemaruta_transformacion: TWideStringField;
    QryConfSistemaVERSION_MINIMA_TABLET: TWideStringField;
    QryConfSistemaVERSION_ACTUAL_TABLET: TWideStringField;
    QryConfSistemaESTADO_CLIENTE_PAGO: TIntegerField;
    QryConfSistemaFBH_ID: TIntegerField;
    QryConfSistemaid_cloud: TWideStringField;
    QryConfSistemav_servicios_bajada: TWideStringField;
    QryConfSistemav_servicios_subida: TWideStringField;
    QryConfSistemaurl_onepay: TWideStringField;
    QryConfSistemaURL_SERVIDOR_BAJA_CLOUD: TWideStringField;
    QryConfSistemaestado_sincronizacion: TIntegerField;
    QryConfSistemaultima_sincronizacion: TSQLTimeStampField;
    QryConfSistemaCONEX_CLOUD: TIntegerField;
    QryConfSistemaURL_SERVIDOR_WS: TWideStringField;
    QryConfSistemaCIERREDIAFISCAL: TDateField;
    QryConfSistemaKEY_AUTORIZACION_TBK: TWideStringField;
    QryConfSistemaURL_POS_TBK: TWideStringField;
    QryConfSistemaCAMPO_DOCUMENTO_MAQUIPAN: TWideStringField;
    QryConfSistemaCAMPO_DOCUMENTO_TRANSBANK: TWideStringField;
    QryConfSistemaSUBIDA_CLOUD: TIntegerField;
    QryConfSistemaZONA_HORARIA: TWideStringField;
    QryConfSistemaURL_TIMEZONE_API: TWideStringField;
    QryConfSistemaDIFERENCIA_MIN_WAR: TIntegerField;
    QryConfSistemaDIFERENCIA_MIN_APK: TIntegerField;
    QryConfSistemaURL_CENTRAL: TWideStringField;
    QryConfSistemaURL_SERVICIO_IMPRESION: TWideStringField;
    QryConfSistemaCHK_TABLAS_INVENTARIO: TIntegerField;
    QryConfSistemaURL_API_FUNCIONARIOS_PDV: TStringField;
    QryConfSistemaID_COMISION: TStringField;
    QryConfSistemaAPI_KEY_FUNCIONARIOS: TStringField;
    QryConfSistemaURL_API_HOTELES_PDV: TStringField;
    QryConfSistemaAPI_KEY_HOTELES: TStringField;
    QryConfSistemaTOKEN_HOTELES: TStringField;
    QryConfSistemaURL_UPLOAD_FILE: TStringField;
    QryConfSistemaURL_API_GASTRONOMICO: TStringField;
    QryConfSistemaURL_MANUALES: TStringField;
    QryConfSistemaUBICACION_APP_RESERVA: TStringField;
    QryConfSistemaCARPETA_ARCHIVO_RESPALDO_LISTADO_CIERREPERIODO: TStringField;
    QryConfSistemaUBICACION_ARCHIVO_BAT: TStringField;
    procedure FormShow(Sender: TObject);
    procedure btnaceptaClick(Sender: TObject);
  private
    { Private declarations }
  public
    lafamilia: string;
    { Public declarations }
  end;

var
  FrmRestauraPreciosFam: TFrmRestauraPreciosFam;

implementation

{$R *.dfm}

uses DmBD, DecGral, Shared, Main;

procedure TFrmRestauraPreciosFam.btnaceptaClick(Sender: TObject);

var
  id_turno: integer;
  sfecha, id_operador, s: string;
  lafecha: TDateTime;

begin

  if cbfechas.Text = '' then
  begin

    ShowMessage('Debe Seleccionar una fecha!');
    exit;

  end;

  if MessageDlg('¿DESEA RESTAURAR LOS PRECIOS?', mtCustom, [mbYes, mbNo], 0) = mrYes
  then
  begin

    QryConfSistema.close;
    QryConfSistema.open;

    s := 'select * from operador where login = ' + quotedstr(MainForm.login);

    ModuloBD.qVacia3.open(s);

    id_operador := ModuloBD.qVacia3.FieldByName('id_operador').AsString;

    id_turno := FnSelectTurno;

    if GetIP(Host, IP, Err) then
      IP := IP
    else
      IP := '';

    // restauro precios
    FormatSettings.ShortDateFormat := 'dd/mm/yyyy';

    FormatSettings.LongDateFormat := 'dd/mm/yyyy';

    sfecha := AnsiReplaceStr(cbfechas.EditValue, '/', '-');

    lafecha := strtodate(sfecha);

    Qryexecute.close;

    if lafamilia <> '' then
    begin

      Qryexecute.SQL.Text :=
        'select * from precios_modificados_familia where id_familia=' +
        lafamilia + ' and fecha= ' +
        quotedstr(FormatDateTime('yyyy-mm-dd', lafecha));

    end
    else
    begin

      Qryexecute.SQL.Text :=
        'select  * from precios_modificados_familia where fecha= ' +
        quotedstr(FormatDateTime('yyyy-mm-dd', lafecha));

    end;

    Qryexecute.open;

    Qryexecute.First;

    if not ModuloBD.bd_sqlserver.InTransaction then
      ModuloBD.bd_sqlserver.BeginTrans;

    try

      while not Qryexecute.eof do
      begin

        s := 'update producto set precio1=' +
          floattostr(Qryexecute.FieldByName('precio_original1').AsFloat) +
          ', precio2=' + floattostr(Qryexecute.FieldByName('precio_original2')
          .AsFloat) + ', precio3=' +
          floattostr(Qryexecute.FieldByName('precio_original3').AsFloat) +
          ' where id_familia=' + inttostr(Qryexecute.FieldByName('id_familia')
          .AsInteger) + ' and id_producto=' +
          inttostr(Qryexecute.FieldByName('id_producto').AsInteger);

        ModuloBD.Qryexecute.close;
        ModuloBD.Qryexecute.SQL.Text := s;
        ModuloBD.Qryexecute.ExecSQL;

        Qryexecute.Next;

      end;

      if ModuloBD.bd_sqlserver.InTransaction then
        ModuloBD.bd_sqlserver.CommitTrans;
    except

      on E: Exception do
      begin

        ShowMessage(ELogtoFile(E));

        if ModuloBD.bd_sqlserver.InTransaction then
          ModuloBD.bd_sqlserver.RollbackTrans;

      end;

    end;

    // grabo operador transaccion
    if not ModuloBD.bd_sqlserver.InTransaction then
      ModuloBD.bd_sqlserver.BeginTrans;

    try

      s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, ID_COMISION,CENTRALIZADO, NUMERO_IP) values ('
        + id_operador + ',' + quotedstr(MainForm.login) + ',' + '100,' +
        inttostr(0) + ',' + quotedstr(FechaBD(Date)) + ',' +
        quotedstr('Se Restauro Margenes de la fecha: ' + sfecha) + ',' +
        quotedstr(TimeToStr(Time)) + ',' + inttostr(id_turno) + ',' +
        quotedstr(QryConfSistemaID_COMISION.AsString) + ',' + inttostr(1) + ','
        + quotedstr(IP) + ')';

      ModuloBD.Qryexecute.close;
      ModuloBD.Qryexecute.SQL.Text := s;
      ModuloBD.Qryexecute.ExecSQL;

      if ModuloBD.bd_sqlserver.InTransaction then
        ModuloBD.bd_sqlserver.CommitTrans;

    except
      on E: Exception do
      begin

        ShowMessage(ELogtoFile(E));

        if ModuloBD.bd_sqlserver.InTransaction then
          ModuloBD.bd_sqlserver.RollbackTrans;

      end;
    end;

  end;

  ModalResult := mrOk;

end;

procedure TFrmRestauraPreciosFam.FormShow(Sender: TObject);
begin

  qryprecios_modificados_familia.close;

  if lafamilia <> '' then
    qryprecios_modificados_familia.SQL.Text :=
      'select distinct fecha from precios_modificados_familia where id_familia='
      + lafamilia
  else
    qryprecios_modificados_familia.SQL.Text :=
      'select distinct fecha from precios_modificados_familia';

  qryprecios_modificados_familia.open;

end;

end.
