unit UFrmBodegaPerimetral;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, StrUtils, Math, Vcl.ExtCtrls,
  cxGridExportLink,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinOffice2019DarkGray, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxButtonEdit, cxTextEdit,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.Menus,
  Vcl.StdCtrls, cxButtons, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, dxShellDialogs, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinWXI, dxSkinXmas2008Blue, System.ImageList, Vcl.ImgList, cxImageList,
  QImport3, QImport3XLS, cxFilterControl;

type
  TFrmBodegaPerimetral = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    QryBodegaPeri: TFDQuery;
    DataSource1: TDataSource;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    btnobtenerdatos: TcxButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnimprimir: TcxButton;
    btnexportxls: TcxButton;
    ArchivoSeleccion: TdxSaveFileDialog;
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
    btnsalir: TcxButton;
    ilMedium: TcxImageList;
    QryBodegaPeriid_bodega: TIntegerField;
    QryBodegaPeriid_articulo: TIntegerField;
    QryBodegaPericantidad: TBCDField;
    QryBodegaPeristockini: TBCDField;
    QryBodegaPerismin: TBCDField;
    QryBodegaPerismax: TBCDField;
    QryBodegaPerisquiebre: TBCDField;
    QryBodegaPeriNomArticulo: TWideStringField;
    QryBodegaPeriNomBodega: TWideStringField;
    QryBodegaPeriABREV: TWideStringField;
    cxGrid1DBTableView1id_bodega: TcxGridDBColumn;
    cxGrid1DBTableView1id_articulo: TcxGridDBColumn;
    cxGrid1DBTableView1cantidad: TcxGridDBColumn;
    cxGrid1DBTableView1stockini: TcxGridDBColumn;
    cxGrid1DBTableView1smin: TcxGridDBColumn;
    cxGrid1DBTableView1smax: TcxGridDBColumn;
    cxGrid1DBTableView1squiebre: TcxGridDBColumn;
    cxGrid1DBTableView1NomArticulo: TcxGridDBColumn;
    cxGrid1DBTableView1NomBodega: TcxGridDBColumn;
    cxGrid1DBTableView1ABREV: TcxGridDBColumn;
    btnmarcatodasbod: TcxButton;
    QImport3XLS1: TQImport3XLS;
    memimportadatos: TFDMemTable;
    memimportadatosid_articulo: TIntegerField;
    memimportadatosstockini: TBCDField;
    memimportadatossmin: TBCDField;
    memimportadatossmax: TBCDField;
    memimportadatossquiebre: TBCDField;
    DataSource2: TDataSource;
    memimportadatosid_bodega: TIntegerField;
    dxOpenFileDialog1: TdxOpenFileDialog;
    btnfiltros: TcxButton;
    cxb_todasbodegas: TcxButton;
    procedure btnimprimirClick(Sender: TObject);
    procedure btnexportxlsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure QryBodegaPeriAfterPost(DataSet: TDataSet);
    procedure QryBodegaPeriBeforeEdit(DataSet: TDataSet);
    procedure btnsalirClick(Sender: TObject);
    procedure btnmarcatodasbodClick(Sender: TObject);
    procedure btnobtenerdatosClick(Sender: TObject);
    procedure btnfiltrosClick(Sender: TObject);
    procedure cxb_todasbodegasClick(Sender: TObject);
  private
    { Private declarations }
  public
    id_turno: integer;
    s, id_operador, sqlstring: string;
    sminant, smaxant, squiebreant, sminactu, smaxactu, squiebreactu: real;
    { Public declarations }
    procedure importaexcel;

  end;

var
  FrmBodegaPerimetral: TFrmBodegaPerimetral;

implementation

{$R *.dfm}

uses DmBD, DecGral, Shared, Main, UFormFiltroDatosPerim;

procedure TFrmBodegaPerimetral.btnexportxlsClick(Sender: TObject);
var
  Archivo: widestring;
  Hora, Fecha: string;
begin

  try

    Hora := Copy(TimeToStr(Time), 1, 8);

    DateTimeToString(Fecha, 'yyyymmdd', Date);

    Archivo := 'BodegaPerim_' + AnsiReplaceStr(Fecha, '/', '') +
      AnsiReplaceStr(Hora, ':', '') + '.xls';

    ArchivoSeleccion.FileName := Archivo;

    ArchivoSeleccion.InitialDir := ExtractFilePath(ParamStr(0)) + 'export\';

    ArchivoSeleccion.Filter := 'All files (*.xls)|*.xls';

    if ArchivoSeleccion.Execute then
    begin

      Archivo := ArchivoSeleccion.FileName;

      if Archivo <> '' then
      begin

        cxGrid1DBTableView1id_bodega.Visible := true;
        cxGrid1DBTableView1id_articulo.Visible := true;

        ExportGridToExcel(Archivo, cxGrid1, true, true, true, 'xls');

        cxGrid1DBTableView1id_bodega.Visible := false;
        cxGrid1DBTableView1id_articulo.Visible := false;

        ShowMessage
          ('Exportacion Existosa!!!. El archivo lo puede encontrar en la siguiente ubicacion: "'
          + Archivo + '"');

      end
      else
        ShowMessage('Debe indicar nombre de archivo');

    end;

  finally

  end;
end;

procedure TFrmBodegaPerimetral.btnfiltrosClick(Sender: TObject);
begin

  Application.CreateForm(TFrmFiltrarDatosPerim, FrmFiltrarDatosPerim);

  if FrmFiltrarDatosPerim.ShowModal = mrOk then
    FrmFiltrarDatosPerim.cxDBFilterControl1.ApplyFilter
  else
    FrmFiltrarDatosPerim.cxDBFilterControl1.Clear;

    FrmFiltrarDatosPerim.Release;

end;

procedure TFrmBodegaPerimetral.btnimprimirClick(Sender: TObject);
begin

  FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

  FormatSettings.LongDateFormat := 'DD/MM/YYYY';

  dxComponentPrinter1Link1.ReportTitle.text := 'BODEGAS PERIMETRALES - ' +
    DateToStr(Date) + ' - ' + TimeToStr(Time);

  dxComponentPrinter1.Preview(true, nil);

end;

procedure TFrmBodegaPerimetral.btnmarcatodasbodClick(Sender: TObject);
begin

  if cxGrid1DBTableView1.controller.SelectedRecordCount = 0 then
    cxGrid1DBTableView1.DataController.SelectAll
  else
    cxGrid1DBTableView1.DataController.ClearSelection;

end;

procedure TFrmBodegaPerimetral.btnobtenerdatosClick(Sender: TObject);

var

  Archivo: string;

begin

  dxOpenFileDialog1.InitialDir := ExtractFilePath(ParamStr(0)) + 'export\';

  dxOpenFileDialog1.Filter := 'All files (*.xls)|*.xls;*.xlsx';

  if dxOpenFileDialog1.Execute then
  begin

    Archivo := dxOpenFileDialog1.FileName;

    if Archivo <> '' then
    begin

      memimportadatos.Close;
      memimportadatos.Open;
      memimportadatos.EmptyDataSet;

      QImport3XLS1.FileName := Archivo;
      QImport3XLS1.Execute;

      importaexcel;

      QryBodegaPeri.Close;
      QryBodegaPeri.Open;

    end
    else
      ShowMessage('Debe indicar nombre de archivo');

  end;

end;

procedure TFrmBodegaPerimetral.btnsalirClick(Sender: TObject);
begin

  Close;

end;

procedure TFrmBodegaPerimetral.cxb_todasbodegasClick(Sender: TObject);
begin

   try

      Application.CreateForm(TFrmFiltrarDatosPerim, FrmFiltrarDatosPerim);

      FrmFiltrarDatosPerim.cxDBFilterControl1.FilterText.Empty;

      FrmBodegaPerimetral.QryBodegaPeri.DisableControls;
      FrmBodegaPerimetral.QryBodegaPeri.Filtered := False;
      FrmBodegaPerimetral.QryBodegaPeri.Filter := FrmFiltrarDatosPerim.cxDBFilterControl1.FilterText;
      FrmBodegaPerimetral.QryBodegaPeri.Filtered := True;

      FrmBodegaPerimetral.cxGrid1DBTableView1.DataController.Filter.FilterText := FrmFiltrarDatosPerim.cxDBFilterControl1.FilterText;

      FrmBodegaPerimetral.cxGrid1DBTableView1.DataController.Filter.Active := True;

   finally

      FrmBodegaPerimetral.QryBodegaPeri.EnableControls;

      FrmFiltrarDatosPerim.Release;

   end;

end;

procedure TFrmBodegaPerimetral.FormCreate(Sender: TObject);
begin

  QryBodegaPeri.Close;
  QryBodegaPeri.Open;

  QryConfSistema.Close;
  QryConfSistema.Open;

  sminant := 0;
  smaxant := 0;
  squiebreant := 0;
  sminactu := 0;
  smaxactu := 0;
  squiebreactu := 0;

  sqlstring := 'select * from operador where login = ' +
    QuotedStr(MainForm.login);

  ModuloBD.qVacia3.Open(sqlstring);

  id_operador := ModuloBD.qVacia3.FieldByName('id_operador').AsString;

  id_turno := FnSelectTurno;

  if GetIP(Host, IP, Err) then
    IP := IP
  else
    IP := '';

end;

procedure TFrmBodegaPerimetral.importaexcel;
var
  s: string;
begin
  //
  memimportadatos.BeginBatch();

  memimportadatos.First;

  if ModuloBD.FD_SqlServer.InTransaction then
    ModuloBD.FD_SqlServer.Rollback;

  ModuloBD.FD_SqlServer.StartTransaction;
  try

    WHILE NOT memimportadatos.EOF DO
    begin

      ModuloBD.Qryexecute2.sql.text := 'update stock_bodega set SMIN= ' +
        floattoStr(memimportadatossmin.AsFloat) + ', SMAX=' +
        memimportadatossmax.AsString + ', SQUIEBRE=' +
        floattoStr(memimportadatossquiebre.AsFloat) + ' where ID_ARTICULO=' +
        memimportadatosid_articulo.AsString + ' AND ID_BODEGA=' +
        memimportadatosid_bodega.AsString;

      ModuloBD.Qryexecute2.execsql;

      memimportadatos.next;
    end;

    ModuloBD.FD_SqlServer.commit;

    ShowMessage('Importacion Existosa!!!. ');
  except

    on E: Exception do
    begin

      if ModuloBD.FD_SqlServer.InTransaction then
        ModuloBD.FD_SqlServer.Rollback;

      ShowMessage(ModuloBD.Qryexecute2.sql.text);

      ShowMessage(ELogtoFile(E));

    end;

  end;
  memimportadatos.EndBatch;

end;

procedure TFrmBodegaPerimetral.QryBodegaPeriAfterPost(DataSet: TDataSet);
begin

  sminactu := cxGrid1DBTableView1smin.DataBinding.Field.AsFloat;
  smaxactu := cxGrid1DBTableView1smax.DataBinding.Field.AsFloat;
  squiebreactu := cxGrid1DBTableView1squiebre.DataBinding.Field.AsFloat;

  s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, ID_COMISION,CENTRALIZADO, NUMERO_IP) values ('
    + id_operador + ',' + QuotedStr(MainForm.login) + ',' + '100,' + inttostr(0)
    + ',' + QuotedStr(FechaBD(Date)) + ',' +
    QuotedStr('El operador ' + MainForm.login +
    ', edito campos de stock minimo, maximo y quiebre en bodegas ' +
    cxGrid1DBTableView1NomBodega.DataBinding.Field.AsString + ' articulo ' +
    cxGrid1DBTableView1NomArticulo.DataBinding.Field.AsString + ' SMIN ANT: ' +
    floattoStr(sminant) + ' SMIN ACTU: ' + floattoStr(sminactu) + ' SMAX ANT: '
    + floattoStr(smaxant) + ' SMAX ACTU: ' + floattoStr(smaxactu) +
    ' SQUIEBRE ANT: ' + floattoStr(squiebreant) + ' SQUIEBRE ACTU: ' +
    floattoStr(squiebreactu)) + ',' + QuotedStr(TimeToStr(Time)) + ',' +
    inttostr(id_turno) + ',' + QuotedStr(QryConfSistemaID_COMISION.AsString) +
    ',' + inttostr(1) + ',' + QuotedStr(IP) + ')';

  ModuloBD.FD_SqlServer.execsql(s);

end;

procedure TFrmBodegaPerimetral.QryBodegaPeriBeforeEdit(DataSet: TDataSet);
begin

  sminant := cxGrid1DBTableView1smin.DataBinding.Field.AsFloat;
  smaxant := cxGrid1DBTableView1smax.DataBinding.Field.AsFloat;
  squiebreant := cxGrid1DBTableView1squiebre.DataBinding.Field.AsFloat;

end;

end.
