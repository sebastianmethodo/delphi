unit UFrmAuditaMargenFamilia;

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
  cxDropDownEdit, cxDBLookupComboBox;

type
  TFrmAuditaMargenFamilia = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Qryfamiliaproducto: TFDQuery;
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
    MemAuditaMargen: TFDMemTable;
    MemAuditaMargenidproducto: TIntegerField;
    MemAuditaMargendescripcion: TStringField;
    MemAuditaMargenprecio1: TFloatField;
    MemAuditaMargenprecio2: TFloatField;
    MemAuditaMargenprecio3: TFloatField;
    MemAuditaMargennuevoprecio1: TFloatField;
    MemAuditaMargennuevoprecio2: TFloatField;
    MemAuditaMargennuevoprecio3: TFloatField;
    MemAuditaMargenactivo: TIntegerField;
    cxGrid1DBTableView1idproducto: TcxGridDBColumn;
    cxGrid1DBTableView1descripcion: TcxGridDBColumn;
    cxGrid1DBTableView1precio1: TcxGridDBColumn;
    cxGrid1DBTableView1precio2: TcxGridDBColumn;
    cxGrid1DBTableView1precio3: TcxGridDBColumn;
    cxGrid1DBTableView1nuevoprecio1: TcxGridDBColumn;
    cxGrid1DBTableView1nuevoprecio2: TcxGridDBColumn;
    cxGrid1DBTableView1nuevoprecio3: TcxGridDBColumn;
    cxGrid1DBTableView1activo: TcxGridDBColumn;
    qryauditar_margen_familia: TFDQuery;
    qryauditar_margen_familiaid: TLargeintField;
    qryauditar_margen_familiaid_familia: TIntegerField;
    qryauditar_margen_familiamargen_precio1: TFloatField;
    qryauditar_margen_familiamargen_precio2: TFloatField;
    qryauditar_margen_familiamargen_precio3: TFloatField;
    qryauditar_margen_familiacreated_fecha: TDateField;
    qryauditar_margen_familiamodified_fecha: TDateField;
    qryprecios_modificados_familia: TFDQuery;
    qryprecios_modificados_familiaid: TLargeintField;
    qryprecios_modificados_familiaid_familia: TIntegerField;
    qryprecios_modificados_familiaid_producto: TIntegerField;
    qryprecios_modificados_familiadescripcion: TStringField;
    qryprecios_modificados_familiaprecio_original1: TFloatField;
    qryprecios_modificados_familiaprecio_original2: TFloatField;
    qryprecios_modificados_familiaprecio_original3: TFloatField;
    qryprecios_modificados_familiaprecio_nuevo1: TFloatField;
    qryprecios_modificados_familiaprecio_nuevo2: TFloatField;
    qryprecios_modificados_familiaprecio_nuevo3: TFloatField;
    qryprecios_modificados_familiaid_operador: TIntegerField;
    qryprecios_modificados_familiafecha: TDateField;
    qryprecios_modificados_familiahora: TTimeField;
    btnrestaurarprec: TcxButton;
    MemAuditaMargenidfamilia: TIntegerField;
    cxGrid1DBTableView1idfamilia: TcxGridDBColumn;
    qryfamilia: TFDQuery;
    qryfamiliaID_FAMILIA: TIntegerField;
    qryfamiliaNOMBRE: TWideStringField;
    qryfamiliaDESCRIPCION: TWideStringField;
    qryfamiliaCLASE: TIntegerField;
    qryfamiliaFAMBASE: TIntegerField;
    qryfamiliaFAMREQ: TIntegerField;
    qryfamiliaID_GRUPOMAYOR: TIntegerField;
    qryfamiliaID_GRUPOREPORTE: TIntegerField;
    qryfamiliaMAX_DESCUENTO: TLargeintField;
    qryfamiliaEXENTA: TIntegerField;
    qryfamiliaHAPPYHOUR: TIntegerField;
    qryfamiliaMAXREQ: TIntegerField;
    qryfamiliaAGRUPA_PRODUCTOS: TIntegerField;
    qryfamiliaCENTRO_COSTO: TWideStringField;
    qryfamiliaEXTRA: TIntegerField;
    qryfamiliaFAMILIA_PRINCIPAL_VC: TIntegerField;
    qryfamiliaID_COCINERO: TIntegerField;
    qryfamiliaACCESORIOS_DELY: TIntegerField;
    qryfamiliaDESPACHO_DELY: TIntegerField;
    qryfamiliaIMPRIME_HORA_PRECUENTA: TIntegerField;
    qryfamiliaPROPINA_COMPANIA: TIntegerField;
    qryfamiliaFAMILIA_COVER: TIntegerField;
    qryfamiliatablet: TIntegerField;
    qryfamiliaprioridad: TIntegerField;
    qryfamiliaSUBIDA_CLOUD: TIntegerField;
    qryfamiliaACTIVO: TIntegerField;
    qryfamiliaELIMINADO: TIntegerField;
    qryfamiliaCENTRALIZADO: TIntegerField;
    qryfamiliaID_COMISION: TStringField;
    DataSource2: TDataSource;
    btnmarcatodasfam: TcxButton;
    MemAuditaMargencosto: TFloatField;
    cxGrid1DBTableView1costo: TcxGridDBColumn;
    procedure btnimprimirClick(Sender: TObject);
    procedure btnexportxlsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnsalirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxGrid1DBTableView1activoPropertiesEditValueChanged
      (Sender: TObject);
    procedure btnobtenerdatosClick(Sender: TObject);
    procedure btnrestaurarprecClick(Sender: TObject);
    procedure btnmarcatodasfamClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    id_famlia, id_turno: integer;
    s, id_operador, sqlstring: string;

    procedure llenogrilla;

  end;

var
  FrmAuditaMargenFamilia: TFrmAuditaMargenFamilia;

implementation

{$R *.dfm}

uses DmBD, DecGral, Shared, Main, UFormRestauraPreciosFam;

procedure TFrmAuditaMargenFamilia.btnexportxlsClick(Sender: TObject);
var
  Archivo: widestring;
  Hora, Fecha: string;
begin

  try

    Hora := Copy(TimeToStr(Time), 1, 8);

    DateTimeToString(Fecha, 'yyyymmdd', Date);

    Archivo := 'AuditaMargenFamilia_' + AnsiReplaceStr(Fecha, '/', '') +
      AnsiReplaceStr(Hora, ':', '') + '.xls';

    ArchivoSeleccion.FileName := Archivo;

    ArchivoSeleccion.InitialDir := ExtractFilePath(ParamStr(0)) + 'export\';

    ArchivoSeleccion.Filter := 'All files (*.xls)|*.xls';

    if ArchivoSeleccion.Execute then
    begin

      Archivo := ArchivoSeleccion.FileName;

      if Archivo <> '' then
      begin

        ExportGridToExcel(Archivo, cxGrid1, True, True, True, 'xls');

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

procedure TFrmAuditaMargenFamilia.btnimprimirClick(Sender: TObject);
begin

  FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

  FormatSettings.LongDateFormat := 'DD/MM/YYYY';

  dxComponentPrinter1Link1.ReportTitle.text := 'AUDITA MARGEN FAMILIAS - ' +
    DateToStr(Date) + ' - ' + TimeToStr(Time);

  dxComponentPrinter1.Preview(True, nil);

end;

procedure TFrmAuditaMargenFamilia.btnmarcatodasfamClick(Sender: TObject);
begin

  if cxGrid1DBTableView1.controller.SelectedRecordCount = 0 then
    cxGrid1DBTableView1.DataController.SelectAll
  else
    cxGrid1DBTableView1.DataController.ClearSelection;

end;

procedure TFrmAuditaMargenFamilia.btnobtenerdatosClick(Sender: TObject);
var

  i: integer;
  s, codfamilias, codarticulos: string;

begin

  IF cxGrid1DBTableView1.controller.SelectedRecordCount = 0 THEN
  BEGIN

    ShowMessage('Debe Seleccionar algun articulo!');
    exit;

  END;

  if MessageDlg('¿GRABA LOS CAMBIOS?', mtCustom, [mbYes, mbNo], 0) = mrYes then
  begin

    try

      qryprecios_modificados_familia.close;

      qryprecios_modificados_familia.open;

      for i := 0 to cxGrid1DBTableView1.controller.SelectedRecordCount - 1 do
      begin

        if not ModuloBD.bd_sqlserver.InTransaction then
          ModuloBD.bd_sqlserver.BeginTrans;

        try

          qryprecios_modificados_familia.Append;

          qryprecios_modificados_familiaid_producto.AsInteger :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[1];

          qryprecios_modificados_familiaid_familia.AsInteger :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[0];

          qryprecios_modificados_familiadescripcion.AsString :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[2];

          qryprecios_modificados_familiaprecio_original1.AsFloat :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[3];

          qryprecios_modificados_familiaprecio_original2.AsFloat :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[4];

          qryprecios_modificados_familiaprecio_original3.AsFloat :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[5];

          qryprecios_modificados_familiaprecio_nuevo1.AsFloat :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[6];

          qryprecios_modificados_familiaprecio_nuevo2.AsFloat :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[7];

          qryprecios_modificados_familiaprecio_nuevo3.AsFloat :=
            cxGrid1DBTableView1.controller.SelectedRecords[i].Values[8];

          qryprecios_modificados_familiaid_operador.AsInteger :=
            strtoint(id_operador);

          qryprecios_modificados_familiafecha.AsDateTime := Date;

          qryprecios_modificados_familiahora.AsDateTime := Time;

          qryprecios_modificados_familia.post;

          s := 'update producto set precio1=' +
            inttostr(cxGrid1DBTableView1.controller.SelectedRecords[i].Values[6]
            ) + ', precio2=' +
            inttostr(cxGrid1DBTableView1.controller.SelectedRecords[i].Values[7]
            ) + ', precio3=' +
            inttostr(cxGrid1DBTableView1.controller.SelectedRecords[i].Values[8]
            ) + ' where id_familia=' +
            inttostr(cxGrid1DBTableView1.controller.SelectedRecords[i].Values[0]
            ) + ' and id_producto=' +
            inttostr(cxGrid1DBTableView1.controller.SelectedRecords[i]
            .Values[1]);

          ModuloBD.QryExecute.close;
          ModuloBD.QryExecute.SQL.text := s;
          ModuloBD.QryExecute.ExecSQL;

          if ModuloBD.bd_sqlserver.InTransaction then
            ModuloBD.bd_sqlserver.CommitTrans;

        except
          on E: Exception do
          begin

            if ModuloBD.bd_sqlserver.InTransaction then
              ModuloBD.bd_sqlserver.RollbackTrans;

            ShowMessage(ELogtoFile(E));

          end;

        end;

      end;

      if not ModuloBD.bd_sqlserver.InTransaction then
        ModuloBD.bd_sqlserver.BeginTrans;

      try

        codarticulos := '';

        codfamilias := '';

        for i := 0 to cxGrid1DBTableView1.controller.SelectedRecordCount - 1 do
        begin
          codarticulos := 'Cod.Fam: ' +
            inttostr(cxGrid1DBTableView1.controller.SelectedRecords[i].Values[0]
            ) + ' - Cod.Art: ' +
            inttostr(cxGrid1DBTableView1.controller.SelectedRecords[i].Values[1]
            ) + ' ' + codarticulos;

        end;

        s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, ID_COMISION,CENTRALIZADO, NUMERO_IP) values ('
          + id_operador + ',' + quotedstr(MainForm.login) + ',' + '100,' +
          inttostr(0) + ',' + quotedstr(FechaBD(Date)) + ',' +
          quotedstr(Copy('El operador ' + MainForm.login + ', audito margenes '
          + codarticulos, 1, 1900)) + ',' + quotedstr(TimeToStr(Time)) + ',' +
          inttostr(id_turno) + ',' +
          quotedstr(QryConfSistemaID_COMISION.AsString) + ',' + inttostr(1) +
          ',' + quotedstr(IP) + ')';

        ModuloBD.QryExecute.close;
        ModuloBD.QryExecute.SQL.text := s;
        ModuloBD.QryExecute.ExecSQL;

        if ModuloBD.bd_sqlserver.InTransaction then
          ModuloBD.bd_sqlserver.CommitTrans;

      except
        on E: Exception do
        begin

          if ModuloBD.bd_sqlserver.InTransaction then
            ModuloBD.bd_sqlserver.RollbackTrans;

          ShowMessage(ELogtoFile(E));

        end;

      end;

      ShowMessage('Datos Grabados Correctamente!')

    except
      on E: Exception do
      begin

        ShowMessage(ELogtoFile(E));

      end;

    end;

    llenogrilla;

  end;

end;

procedure TFrmAuditaMargenFamilia.btnrestaurarprecClick(Sender: TObject);
begin

  Application.CreateForm(TFrmRestauraPreciosFam, FrmRestauraPreciosFam);

  if cxGrid1DBTableView1.DataController.Filter.IsEmpty then
    FrmRestauraPreciosFam.lafamilia := ''
  else
    FrmRestauraPreciosFam.lafamilia :=
      inttostr(MemAuditaMargenidfamilia.AsInteger);

  if FrmRestauraPreciosFam.ShowModal = mrOk then
    llenogrilla;

  FrmRestauraPreciosFam.Release;

end;

procedure TFrmAuditaMargenFamilia.btnsalirClick(Sender: TObject);
begin

  close;

end;

procedure TFrmAuditaMargenFamilia.
  cxGrid1DBTableView1activoPropertiesEditValueChanged(Sender: TObject);
begin

  case TcxComboBox(Sender).ItemIndex of
    0:
      TcxComboBox(Sender).EditValue := 1;
    1:
      TcxComboBox(Sender).EditValue := 0;

  end;
  TcxComboBox(Sender).PostEditValue;

end;

procedure TFrmAuditaMargenFamilia.FormCreate(Sender: TObject);
begin

  cxGrid1DBTableView1.OptionsSelection.MultiSelect := True;
  cxGrid1DBTableView1.OptionsSelection.MultiSelectMode := msmPersistent;
  cxGrid1DBTableView1.OptionsSelection.CheckBoxVisibility :=
    [cbvDataRow, cbvGroupRow, cbvColumnHeader];

  QryConfSistema.close;
  QryConfSistema.open;

  sqlstring := 'select * from operador where login = ' +
    quotedstr(MainForm.login);

  ModuloBD.qVacia3.open(sqlstring);

  id_operador := ModuloBD.qVacia3.FieldByName('id_operador').AsString;

  id_turno := FnSelectTurno;

  if GetIP(Host, IP, Err) then
    IP := IP
  else
    IP := '';

end;

procedure TFrmAuditaMargenFamilia.FormShow(Sender: TObject);
begin

  qryfamilia.close;
  qryfamilia.open;

  llenogrilla;

end;

procedure TFrmAuditaMargenFamilia.llenogrilla;
var

  pimpuesto1, piva1, piva2, piva3, porcenta1, porcenta2, porcenta3: real;

begin

  porcenta1 := 0;
  porcenta2 := 0;
  porcenta3 := 0;
  pimpuesto1 := 0;

  Qryfamiliaproducto.close;
  Qryfamiliaproducto.SQL.text :=
    'select * from producto order by id_familia,id_producto';

  // Qryfamiliaproducto.SQL.text := 'select * from producto where id_familia=' +
  // inttostr(id_famlia) + ' order by id_producto';

  Qryfamiliaproducto.open;
  Qryfamiliaproducto.first;

  qryauditar_margen_familia.close;

  // qryauditar_margen_familia.SQL.text :=
  // 'select * from auditar_margen_familia where id_familia=' +
  // inttostr(id_famlia);

  qryauditar_margen_familia.SQL.text := 'select * from auditar_margen_familia ';

  qryauditar_margen_familia.open;

  if qryauditar_margen_familia.RecordCount > 0 then
  begin

    porcenta1 := (100 + qryauditar_margen_familiamargen_precio1.AsFloat) / 100;
    porcenta2 := (100 + qryauditar_margen_familiamargen_precio2.AsFloat) / 100;
    porcenta3 := (100 + qryauditar_margen_familiamargen_precio3.AsFloat) / 100;

  end;

  MemAuditaMargen.close;
  MemAuditaMargen.open;
  MemAuditaMargen.Emptydataset;

  MemAuditaMargen.beginbatch();

  while not Qryfamiliaproducto.Eof do
  begin


    // busco iva por cada articulo
    s := 'SELECT  dbo.articulo.IMPUESTO1,dbo.producto.ID_PRODUCTO, dbo.producto.ID_FAMILIA, dbo.receta_ingrediente.COSTO,dbo.receta.costoporcion '
      + ' FROM ((  dbo.producto ' +
      ' LEFT OUTER JOIN dbo.receta ON (dbo.producto.ID_RECETA = dbo.receta.ID_RECETA)) '
      + ' LEFT OUTER JOIN dbo.receta_ingrediente ON (dbo.receta.ID_RECETA = dbo.receta_ingrediente.ID_RECETA)) '
      + ' LEFT OUTER JOIN dbo.articulo ON (dbo.receta_ingrediente.ID_ARTICULO = dbo.articulo.ID_ARTICULO) '
      + ' WHERE dbo.producto.ID_PRODUCTO=' +
      inttostr(Qryfamiliaproducto.FieldByName('id_producto').AsInteger) +
      ' AND dbo.producto.ID_FAMILIA=' +
      inttostr(Qryfamiliaproducto.FieldByName('ID_FAMILIA').AsInteger);

    ModuloBD.QryExecute.close;
    ModuloBD.QryExecute.SQL.text := s;
    ModuloBD.QryExecute.open;

    ModuloBD.QryExecute.first;

    piva1 := 0;
    piva2 := 0;
    piva3 := 0;

    while not ModuloBD.QryExecute.Eof do
    begin

      if ModuloBD.QryExecute.FieldByName('IMPUESTO1').AsFloat = 0 then
        pimpuesto1 := 19
      else
        pimpuesto1 := ModuloBD.QryExecute.FieldByName('IMPUESTO1').AsFloat;

      piva1 := piva1 + ModuloBD.QryExecute.FieldByName('COSTO').AsFloat *
        ((pimpuesto1 / 100) + 1);

      piva2 := piva2 + ModuloBD.QryExecute.FieldByName('COSTO').AsFloat *
        ((pimpuesto1 / 100) + 1);

      piva3 := piva3 + ModuloBD.QryExecute.FieldByName('COSTO').AsFloat *
        ((pimpuesto1 / 100) + 1);

      ModuloBD.QryExecute.Next;

    end;

      MemAuditaMargen.Append;

      MemAuditaMargenidproducto.AsInteger := Qryfamiliaproducto.FieldByName
        ('id_producto').AsInteger;
      MemAuditaMargenidfamilia.AsInteger := Qryfamiliaproducto.FieldByName
        ('id_familia').AsInteger;
      MemAuditaMargendescripcion.AsString := Qryfamiliaproducto.FieldByName
        ('descripcion').AsString;

      MemAuditaMargenprecio1.AsFloat := Qryfamiliaproducto.FieldByName
        ('precio1').AsFloat;
      MemAuditaMargenprecio2.AsFloat := Qryfamiliaproducto.FieldByName
        ('precio2').AsFloat;
      MemAuditaMargenprecio3.AsFloat := Qryfamiliaproducto.FieldByName
        ('precio3').AsFloat;

      MemAuditaMargencosto.AsFloat := ModuloBD.QryExecute.FieldByName('costoporcion').AsFloat;

    IF (Qryfamiliaproducto.FieldByName('precio1').AsFloat > 0) THEN
      MemAuditaMargennuevoprecio1.AsFloat := redondeo100(piva1 * porcenta1)
     else
      MemAuditaMargennuevoprecio1.AsFloat :=0;

    IF (Qryfamiliaproducto.FieldByName('precio2').AsFloat > 0) THEN
      MemAuditaMargennuevoprecio2.AsFloat := redondeo100(piva2 * porcenta2)
      else
      MemAuditaMargennuevoprecio2.AsFloat :=0;

    IF (Qryfamiliaproducto.FieldByName('precio3').AsFloat > 0) THEN
      MemAuditaMargennuevoprecio3.AsFloat := redondeo100(piva3 * porcenta3)
     else
      MemAuditaMargennuevoprecio3.AsFloat:=0;


      MemAuditaMargenactivo.AsInteger := Qryfamiliaproducto.FieldByName
        ('activo').AsInteger;

      MemAuditaMargen.post;

    Qryfamiliaproducto.Next;

  end;

  MemAuditaMargen.endbatch();

  MemAuditaMargen.first;
end;

end.
