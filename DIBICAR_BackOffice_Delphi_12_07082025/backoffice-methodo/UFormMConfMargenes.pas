unit UFormMConfMargenes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Menus, Sndkey32,
  UformMuestraSubfamilia, shared,
  Vcl.Imaging.pngimage, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons, cxControls, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxTextEdit, cxCurrencyEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFormMConfMargenes = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    BtnSalir: TcxButton;
    dsrauditar_margen_familia: TDataSource;
    marca: TEdit;
    qryauditar_margen_familia: TADOQuery;
    Panel2: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    qryauditar_margen_familiaid: TLargeintField;
    qryauditar_margen_familiaid_familia: TIntegerField;
    qryauditar_margen_familiamargen_precio1: TFloatField;
    qryauditar_margen_familiamargen_precio2: TFloatField;
    qryauditar_margen_familiamargen_precio3: TFloatField;
    qryauditar_margen_familiacreated_fecha: TDateField;
    qryauditar_margen_familiamodified_fecha: TDateField;
    cxGrid1DBTableView1id: TcxGridDBColumn;
    cxGrid1DBTableView1id_familia: TcxGridDBColumn;
    cxGrid1DBTableView1margen_precio1: TcxGridDBColumn;
    cxGrid1DBTableView1margen_precio2: TcxGridDBColumn;
    cxGrid1DBTableView1margen_precio3: TcxGridDBColumn;
    cxGrid1DBTableView1created_fecha: TcxGridDBColumn;
    cxGrid1DBTableView1modified_fecha: TcxGridDBColumn;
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
    btngrabar: TcxButton;

    procedure FormActivate(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure qryauditar_margen_familiaAfterPost(DataSet: TDataSet);
    procedure qryauditar_margen_familiaAfterEdit(DataSet: TDataSet);
    procedure EditarClick(Sender: TObject);
    procedure btngrabarClick(Sender: TObject);
    procedure cxGrid1DBTableView1EditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMConfMargenes: TFormMConfMargenes;

implementation

uses UFormIngresarFamilia, UFrmEspera, DmBD, UFrmBuscaProductos,
  UFrmAuditaMargenFamilia, Main;

{$R *.DFM}

procedure TFormMConfMargenes.FormActivate(Sender: TObject);
var
  s, sqlupdate: String;
  param244: integer;
begin

  /// VALIDO CONEXION A LA WEB
  { sqlupdate := 'select valor from parametro where codigo=244';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(sqlupdate);
    ModuloBD.qSS_Query1.Open;
    param244 := ModuloBD.qSS_Query1.FieldByName('valor').AsInteger; }

  qryauditar_margen_familia.Close;
  qryauditar_margen_familia.Open;

end;

procedure TFormMConfMargenes.qryauditar_margen_familiaAfterEdit
  (DataSet: TDataSet);
begin

  if qryauditar_margen_familia.State <> dsEdit then
    qryauditar_margen_familia.Edit;

  qryauditar_margen_familiacreated_fecha.AsDateTime := date;

  qryauditar_margen_familiamodified_fecha.AsDateTime := date;

end;

procedure TFormMConfMargenes.qryauditar_margen_familiaAfterPost
  (DataSet: TDataSet);

var
  id_turno: integer;
  id_operador, s: string;
begin



  // grabo operador transaccion

  QryConfSistema.Close;
  QryConfSistema.Open;

  s := 'select * from operador where login = ' + quotedstr(MainForm.login);

  ModuloBD.qVacia3.Open(s);

  id_operador := ModuloBD.qVacia3.FieldByName('id_operador').AsString;

  id_turno := FnSelectTurno;

  if GetIP(Host, IP, Err) then
    IP := IP
  else
    IP := '';

  if not ModuloBD.bd_sqlserver.InTransaction then
    ModuloBD.bd_sqlserver.BeginTrans;

  try

    s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, ID_COMISION,CENTRALIZADO, NUMERO_IP) values ('
      + id_operador + ',' + quotedstr(MainForm.login) + ',' + '100,' +
      inttostr(0) + ',' + quotedstr(FechaBD(date)) + ',' +
      quotedstr('Se Modifico Config. Margenes - Margen Precio1: ' +
      floattostr(qryauditar_margen_familiamargen_precio1.AsFloat) +
      ' Margen Precio2: ' + floattostr(qryauditar_margen_familiamargen_precio2.
      AsFloat) + ' Margen Precio3: ' +
      floattostr(qryauditar_margen_familiamargen_precio2.AsFloat)) + ',' +
      quotedstr(TimeToStr(Time)) + ',' + inttostr(id_turno) + ',' +
      quotedstr(QryConfSistemaID_COMISION.AsString) + ',' + inttostr(1) + ',' +
      quotedstr(IP) + ')';

    ModuloBD.Qryexecute.Close;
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

procedure TFormMConfMargenes.btngrabarClick(Sender: TObject);
begin

  if messagedlg('Guarda los cambios?', mtConfirmation, [mbYes, mbNo], 0, mbYes)
    = mrYes then
  begin

    if qryauditar_margen_familia.State in [dsEdit] then
      qryauditar_margen_familia.post;

    cxGrid1DBTableView1.OptionsData.Editing := False;

  end;
end;

procedure TFormMConfMargenes.BtnSalirClick(Sender: TObject);
begin

  Close;
end;

procedure TFormMConfMargenes.cxGrid1DBTableView1EditKeyDown
  (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin

  if Key = VK_DOWN then
    if cxGrid1DBTableView1.Controller.EditingController.IsEditing then
      Key := 0;

end;

procedure TFormMConfMargenes.EditarClick(Sender: TObject);
begin

  if qryauditar_margen_familia.IsEmpty then
  begin
    qryauditar_margen_familia.Insert;
    qryauditar_margen_familiaid_familia.AsInteger := 0;
    qryauditar_margen_familiamargen_precio1.AsFloat := 0;
    qryauditar_margen_familiamargen_precio2.AsFloat := 0;
    qryauditar_margen_familiamargen_precio3.AsFloat := 0;
    qryauditar_margen_familia.post;
  end;


  cxGrid1DBTableView1.OptionsData.Editing := True;
  cxGrid1DBTableView1.Controller.FocusedColumnIndex := 0;
  cxGrid1DBTableView1.Controller.EditingController.ShowEdit;
  qryauditar_margen_familia.Edit;

end;

end.
