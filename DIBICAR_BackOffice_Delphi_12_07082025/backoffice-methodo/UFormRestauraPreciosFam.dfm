object FrmRestauraPreciosFam: TFrmRestauraPreciosFam
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Restaurar Precios'
  ClientHeight = 212
  ClientWidth = 385
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 24
    Top = 32
    Width = 44
    Height = 14
    Caption = 'FECHA'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Verdana'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 141
    Width = 385
    Height = 71
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    object btnsalir: TcxButton
      Left = 257
      Top = 0
      Width = 128
      Height = 71
      Align = alRight
      Caption = 'Cancelar'
      ModalResult = 2
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
        462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078222076696577426F783D2230203020333220333222207374796C653D
        22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
        3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
        303B3C7374796C6520747970653D22746578742F637373223E2E5265647B6669
        6C6C3A234431314331433B7D3C2F7374796C653E0D0A3C7061746820636C6173
        733D225265642220643D224D31362C3243382E332C322C322C382E332C322C31
        3673362E332C31342C31342C31347331342D362E332C31342D31345332332E37
        2C322C31362C327A204D32332C32306C2D332C336C2D342D346C2D342C346C2D
        332D336C342D346C2D342D346C332D336C342C3420202623393B6C342D346C33
        2C336C2D342C344C32332C32307A222F3E0D0A3C2F7376673E0D0A}
      OptionsImage.ImageIndex = 13
      TabOrder = 0
    end
    object btnacepta: TcxButton
      Left = 0
      Top = 0
      Width = 128
      Height = 71
      Align = alLeft
      Caption = 'Aceptar'
      ModalResult = 1
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
        462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078222076696577426F783D2230203020333220333222207374796C653D
        22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
        3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
        303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
        63653D227072657365727665223E2E426C75657B66696C6C3A23313137374437
        3B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A234646
        423131353B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A
        233732373237323B7D262331333B262331303B2623393B2E477265656E7B6669
        6C6C3A233033394332333B7D262331333B262331303B2623393B2E5265647B66
        696C6C3A234431314331433B7D262331333B262331303B2623393B2E7374307B
        6F7061636974793A302E37353B7D262331333B262331303B2623393B2E737431
        7B6F7061636974793A302E353B7D3C2F7374796C653E0D0A3C672069643D2243
        6865636B436972636C6564223E0D0A09093C7061746820636C6173733D224772
        65656E2220643D224D31362C3443392E342C342C342C392E342C342C31366330
        2C362E362C352E342C31322C31322C31327331322D352E342C31322D31324332
        382C392E342C32322E362C342C31362C347A204D31342C32326C2D362D366C32
        2D326C342C346C382D386C322C3220202623393B2623393B4C31342C32327A22
        2F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
      OptionsImage.ImageIndex = 13
      TabOrder = 1
      OnClick = btnaceptaClick
    end
  end
  object cbfechas: TcxLookupComboBox
    Left = 24
    Top = 52
    Properties.KeyFieldNames = 'fecha'
    Properties.ListColumns = <
      item
        FieldName = 'fecha'
      end>
    Properties.ListSource = DataSource1
    TabOrder = 1
    Width = 297
  end
  object Qryexecute: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    Left = 200
    Top = 9
  end
  object DataSource1: TDataSource
    DataSet = qryprecios_modificados_familia
    Left = 120
    Top = 1
  end
  object qryprecios_modificados_familia: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      'select distinct fecha from precios_modificados_familia')
    Left = 296
    Top = 8
    object qryprecios_modificados_familiafecha: TDateField
      FieldName = 'fecha'
      Origin = 'fecha'
    end
  end
  object QryConfSistema: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      'select * from  conf_sistema')
    Left = 336
    Top = 73
    object QryConfSistemaID_CONF: TFDAutoIncField
      FieldName = 'ID_CONF'
      Origin = 'ID_CONF'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object QryConfSistemaRUT: TWideStringField
      FieldName = 'RUT'
      Origin = 'RUT'
      Size = 12
    end
    object QryConfSistemaNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 200
    end
    object QryConfSistemaDIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Origin = 'DIRECCION'
      Size = 200
    end
    object QryConfSistemasincronizador: TIntegerField
      FieldName = 'sincronizador'
      Origin = 'sincronizador'
      Required = True
    end
    object QryConfSistemaTELEFONO: TWideStringField
      FieldName = 'TELEFONO'
      Origin = 'TELEFONO'
    end
    object QryConfSistemaFAX: TWideStringField
      FieldName = 'FAX'
      Origin = 'FAX'
    end
    object QryConfSistemaemail: TWideStringField
      FieldName = 'email'
      Origin = 'email'
      Size = 250
    end
    object QryConfSistemaLOGO: TBlobField
      FieldName = 'LOGO'
      Origin = 'LOGO'
      Size = 2147483647
    end
    object QryConfSistemaRUTCONTACTO: TWideStringField
      FieldName = 'RUTCONTACTO'
      Origin = 'RUTCONTACTO'
      Size = 12
    end
    object QryConfSistemaCONTACTO: TWideStringField
      FieldName = 'CONTACTO'
      Origin = 'CONTACTO'
      Size = 100
    end
    object QryConfSistemaTEL_CONTACTO: TWideStringField
      FieldName = 'TEL_CONTACTO'
      Origin = 'TEL_CONTACTO'
      Size = 15
    end
    object QryConfSistemaOBSERVACION: TWideStringField
      FieldName = 'OBSERVACION'
      Origin = 'OBSERVACION'
      Size = 200
    end
    object QryConfSistemaDIAFISCAL: TDateField
      FieldName = 'DIAFISCAL'
      Origin = 'DIAFISCAL'
    end
    object QryConfSistemaCOMISION: TSingleField
      FieldName = 'COMISION'
      Origin = 'COMISION'
    end
    object QryConfSistemaERROR: TWideStringField
      FieldName = 'ERROR'
      Origin = 'ERROR'
      FixedChar = True
      Size = 1
    end
    object QryConfSistemaIMP: TSingleField
      FieldName = 'IMP'
      Origin = 'IMP'
    end
    object QryConfSistemaPIE1: TWideStringField
      FieldName = 'PIE1'
      Origin = 'PIE1'
      Size = 50
    end
    object QryConfSistemaPIE2: TWideStringField
      FieldName = 'PIE2'
      Origin = 'PIE2'
      Size = 50
    end
    object QryConfSistemaPIE3: TWideStringField
      FieldName = 'PIE3'
      Origin = 'PIE3'
      Size = 50
    end
    object QryConfSistemaPIE4: TWideStringField
      FieldName = 'PIE4'
      Origin = 'PIE4'
      Size = 50
    end
    object QryConfSistemaPIE5: TWideStringField
      FieldName = 'PIE5'
      Origin = 'PIE5'
      Size = 50
    end
    object QryConfSistemaPIE6: TWideStringField
      FieldName = 'PIE6'
      Origin = 'PIE6'
      Size = 50
    end
    object QryConfSistemaPIE7: TWideStringField
      FieldName = 'PIE7'
      Origin = 'PIE7'
      Size = 50
    end
    object QryConfSistemaPIE8: TWideStringField
      FieldName = 'PIE8'
      Origin = 'PIE8'
      Size = 50
    end
    object QryConfSistemaPIE9: TWideStringField
      FieldName = 'PIE9'
      Origin = 'PIE9'
      Size = 200
    end
    object QryConfSistemaPIE10: TWideStringField
      FieldName = 'PIE10'
      Origin = 'PIE10'
      Size = 200
    end
    object QryConfSistemaCUENTACIERRE: TIntegerField
      FieldName = 'CUENTACIERRE'
      Origin = 'CUENTACIERRE'
    end
    object QryConfSistemaBD: TIntegerField
      FieldName = 'BD'
      Origin = 'BD'
    end
    object QryConfSistemaversion: TIntegerField
      FieldName = 'version'
      Origin = 'version'
    end
    object QryConfSistemacodigo: TWideStringField
      FieldName = 'codigo'
      Origin = 'codigo'
      Size = 5
    end
    object QryConfSistemaw: TIntegerField
      FieldName = 'w'
      Origin = 'w'
    end
    object QryConfSistemacosteo: TIntegerField
      FieldName = 'costeo'
      Origin = 'costeo'
    end
    object QryConfSistemaarqueo: TIntegerField
      FieldName = 'arqueo'
      Origin = 'arqueo'
    end
    object QryConfSistemaIVA: TSingleField
      FieldName = 'IVA'
      Origin = 'IVA'
    end
    object QryConfSistemanservidor: TWideStringField
      FieldName = 'nservidor'
      Origin = 'nservidor'
      Size = 30
    end
    object QryConfSistemaid_local: TIntegerField
      FieldName = 'id_local'
      Origin = 'id_local'
    end
    object QryConfSistemaglosa_convenio: TWideStringField
      FieldName = 'glosa_convenio'
      Origin = 'glosa_convenio'
      Required = True
      Size = 30
    end
    object QryConfSistemapie_adicional: TWideMemoField
      FieldName = 'pie_adicional'
      Origin = 'pie_adicional'
      BlobType = ftWideMemo
      Size = 2147483647
    end
    object QryConfSistemaFOLIO: TIntegerField
      FieldName = 'FOLIO'
      Origin = 'FOLIO'
    end
    object QryConfSistemaCIERRE_INICIADO: TIntegerField
      FieldName = 'CIERRE_INICIADO'
      Origin = 'CIERRE_INICIADO'
    end
    object QryConfSistemacierre_turno: TIntegerField
      FieldName = 'cierre_turno'
      Origin = 'cierre_turno'
    end
    object QryConfSistemacierre_diario: TIntegerField
      FieldName = 'cierre_diario'
      Origin = 'cierre_diario'
    end
    object QryConfSistemaPRECIERRE: TIntegerField
      FieldName = 'PRECIERRE'
      Origin = 'PRECIERRE'
    end
    object QryConfSistemaNOMBRE_CLIENTE: TWideStringField
      FieldName = 'NOMBRE_CLIENTE'
      Origin = 'NOMBRE_CLIENTE'
      Size = 50
    end
    object QryConfSistemaRUT_CLIENTE: TIntegerField
      FieldName = 'RUT_CLIENTE'
      Origin = 'RUT_CLIENTE'
    end
    object QryConfSistemaDV_CLIENTE: TWideStringField
      FieldName = 'DV_CLIENTE'
      Origin = 'DV_CLIENTE'
      FixedChar = True
      Size = 1
    end
    object QryConfSistemaVALOR_TIPO_CAMBIO: TSingleField
      FieldName = 'VALOR_TIPO_CAMBIO'
      Origin = 'VALOR_TIPO_CAMBIO'
    end
    object QryConfSistemaFOLIO_MONITOR: TIntegerField
      FieldName = 'FOLIO_MONITOR'
      Origin = 'FOLIO_MONITOR'
    end
    object QryConfSistemaCOMUNA: TWideStringField
      FieldName = 'COMUNA'
      Origin = 'COMUNA'
      Size = 30
    end
    object QryConfSistemaCIUDAD: TWideStringField
      FieldName = 'CIUDAD'
      Origin = 'CIUDAD'
      Size = 30
    end
    object QryConfSistemaACTIVIDAD_ECONOMICA: TWideStringField
      FieldName = 'ACTIVIDAD_ECONOMICA'
      Origin = 'ACTIVIDAD_ECONOMICA'
      Size = 30
    end
    object QryConfSistemaID_LOCAL_SII: TIntegerField
      FieldName = 'ID_LOCAL_SII'
      Origin = 'ID_LOCAL_SII'
    end
    object QryConfSistemaRUT_DOCTO_ELECTRONICO: TIntegerField
      FieldName = 'RUT_DOCTO_ELECTRONICO'
      Origin = 'RUT_DOCTO_ELECTRONICO'
    end
    object QryConfSistemaDV_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'DV_DOCTO_ELECTRONICO'
      Origin = 'DV_DOCTO_ELECTRONICO'
      FixedChar = True
      Size = 1
    end
    object QryConfSistemaNOMBRE_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'NOMBRE_DOCTO_ELECTRONICO'
      Origin = 'NOMBRE_DOCTO_ELECTRONICO'
      Size = 200
    end
    object QryConfSistemaGIRO_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'GIRO_DOCTO_ELECTRONICO'
      Origin = 'GIRO_DOCTO_ELECTRONICO'
      Size = 200
    end
    object QryConfSistemaCARPETA_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'CARPETA_DOCTO_ELECTRONICO'
      Origin = 'CARPETA_DOCTO_ELECTRONICO'
      Size = 250
    end
    object QryConfSistemaOFICINA_SII_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'OFICINA_SII_DOCTO_ELECTRONICO'
      Origin = 'OFICINA_SII_DOCTO_ELECTRONICO'
      Size = 60
    end
    object QryConfSistemaRESOLUCION_SII: TWideStringField
      FieldName = 'RESOLUCION_SII'
      Origin = 'RESOLUCION_SII'
      Size = 60
    end
    object QryConfSistemaURL_CONSULTA_BOLETA: TWideStringField
      FieldName = 'URL_CONSULTA_BOLETA'
      Origin = 'URL_CONSULTA_BOLETA'
      Size = 200
    end
    object QryConfSistemaURL_SERVICIO_SCOTIAPESOS: TWideStringField
      FieldName = 'URL_SERVICIO_SCOTIAPESOS'
      Origin = 'URL_SERVICIO_SCOTIAPESOS'
      Size = 200
    end
    object QryConfSistemaCASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CASA_MATRIZ_DTE'
      Origin = 'CASA_MATRIZ_DTE'
      Size = 200
    end
    object QryConfSistemaCALLE_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CALLE_CASA_MATRIZ_DTE'
      Origin = 'CALLE_CASA_MATRIZ_DTE'
      Size = 200
    end
    object QryConfSistemaCOMUNA_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'COMUNA_CASA_MATRIZ_DTE'
      Origin = 'COMUNA_CASA_MATRIZ_DTE'
      Size = 200
    end
    object QryConfSistemaCIUDAD_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CIUDAD_CASA_MATRIZ_DTE'
      Origin = 'CIUDAD_CASA_MATRIZ_DTE'
      Size = 200
    end
    object QryConfSistemaURL_FACTURACION_ACEPTA: TWideStringField
      FieldName = 'URL_FACTURACION_ACEPTA'
      Origin = 'URL_FACTURACION_ACEPTA'
      Size = 200
    end
    object QryConfSistemaURL_ECOMMERCE: TWideStringField
      FieldName = 'URL_ECOMMERCE'
      Origin = 'URL_ECOMMERCE'
      Size = 200
    end
    object QryConfSistemaURL_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'URL_SERVIDOR_IMPRESION'
      Origin = 'URL_SERVIDOR_IMPRESION'
      Size = 100
    end
    object QryConfSistemaPUERTO_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'PUERTO_SERVIDOR_IMPRESION'
      Origin = 'PUERTO_SERVIDOR_IMPRESION'
      Size = 10
    end
    object QryConfSistemaURL_SERVIDOR_SUBE_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_SUBE_CLOUD'
      Origin = 'URL_SERVIDOR_SUBE_CLOUD'
      Size = 200
    end
    object QryConfSistematiempo_alert_1: TIntegerField
      FieldName = 'tiempo_alert_1'
      Origin = 'tiempo_alert_1'
    end
    object QryConfSistematiempo_alert_2: TIntegerField
      FieldName = 'tiempo_alert_2'
      Origin = 'tiempo_alert_2'
    end
    object QryConfSistematiempo_alert_3: TIntegerField
      FieldName = 'tiempo_alert_3'
      Origin = 'tiempo_alert_3'
    end
    object QryConfSistemaSUBE_COSTOS_STOCK: TIntegerField
      FieldName = 'SUBE_COSTOS_STOCK'
      Origin = 'SUBE_COSTOS_STOCK'
    end
    object QryConfSistemaCOMUNA_LOCAL: TWideStringField
      FieldName = 'COMUNA_LOCAL'
      Origin = 'COMUNA_LOCAL'
      Size = 200
    end
    object QryConfSistemaCIUDAD_LOCAL: TWideStringField
      FieldName = 'CIUDAD_LOCAL'
      Origin = 'CIUDAD_LOCAL'
      Size = 200
    end
    object QryConfSistemaCODIGO_VERSION: TWideStringField
      FieldName = 'CODIGO_VERSION'
      Origin = 'CODIGO_VERSION'
      Size = 10
    end
    object QryConfSistemaruta_transformacion: TWideStringField
      FieldName = 'ruta_transformacion'
      Origin = 'ruta_transformacion'
      Size = 250
    end
    object QryConfSistemaVERSION_MINIMA_TABLET: TWideStringField
      FieldName = 'VERSION_MINIMA_TABLET'
      Origin = 'VERSION_MINIMA_TABLET'
      Size = 50
    end
    object QryConfSistemaVERSION_ACTUAL_TABLET: TWideStringField
      FieldName = 'VERSION_ACTUAL_TABLET'
      Origin = 'VERSION_ACTUAL_TABLET'
      Size = 50
    end
    object QryConfSistemaESTADO_CLIENTE_PAGO: TIntegerField
      FieldName = 'ESTADO_CLIENTE_PAGO'
      Origin = 'ESTADO_CLIENTE_PAGO'
    end
    object QryConfSistemaFBH_ID: TIntegerField
      FieldName = 'FBH_ID'
      Origin = 'FBH_ID'
    end
    object QryConfSistemaid_cloud: TWideStringField
      FieldName = 'id_cloud'
      Origin = 'id_cloud'
      Required = True
      Size = 700
    end
    object QryConfSistemav_servicios_bajada: TWideStringField
      FieldName = 'v_servicios_bajada'
      Origin = 'v_servicios_bajada'
      Required = True
    end
    object QryConfSistemav_servicios_subida: TWideStringField
      FieldName = 'v_servicios_subida'
      Origin = 'v_servicios_subida'
      Required = True
    end
    object QryConfSistemaurl_onepay: TWideStringField
      FieldName = 'url_onepay'
      Origin = 'url_onepay'
      Size = 250
    end
    object QryConfSistemaURL_SERVIDOR_BAJA_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_BAJA_CLOUD'
      Origin = 'URL_SERVIDOR_BAJA_CLOUD'
      Size = 200
    end
    object QryConfSistemaestado_sincronizacion: TIntegerField
      FieldName = 'estado_sincronizacion'
      Origin = 'estado_sincronizacion'
    end
    object QryConfSistemaultima_sincronizacion: TSQLTimeStampField
      FieldName = 'ultima_sincronizacion'
      Origin = 'ultima_sincronizacion'
      Required = True
    end
    object QryConfSistemaCONEX_CLOUD: TIntegerField
      FieldName = 'CONEX_CLOUD'
      Origin = 'CONEX_CLOUD'
    end
    object QryConfSistemaURL_SERVIDOR_WS: TWideStringField
      FieldName = 'URL_SERVIDOR_WS'
      Origin = 'URL_SERVIDOR_WS'
      Size = 200
    end
    object QryConfSistemaCIERREDIAFISCAL: TDateField
      FieldName = 'CIERREDIAFISCAL'
      Origin = 'CIERREDIAFISCAL'
    end
    object QryConfSistemaKEY_AUTORIZACION_TBK: TWideStringField
      FieldName = 'KEY_AUTORIZACION_TBK'
      Origin = 'KEY_AUTORIZACION_TBK'
      Size = 500
    end
    object QryConfSistemaURL_POS_TBK: TWideStringField
      FieldName = 'URL_POS_TBK'
      Origin = 'URL_POS_TBK'
      Size = 200
    end
    object QryConfSistemaCAMPO_DOCUMENTO_MAQUIPAN: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_MAQUIPAN'
      Origin = 'CAMPO_DOCUMENTO_MAQUIPAN'
      Size = 30
    end
    object QryConfSistemaCAMPO_DOCUMENTO_TRANSBANK: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_TRANSBANK'
      Origin = 'CAMPO_DOCUMENTO_TRANSBANK'
      Size = 30
    end
    object QryConfSistemaSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
      Origin = 'SUBIDA_CLOUD'
    end
    object QryConfSistemaZONA_HORARIA: TWideStringField
      FieldName = 'ZONA_HORARIA'
      Origin = 'ZONA_HORARIA'
      Required = True
      Size = 40
    end
    object QryConfSistemaURL_TIMEZONE_API: TWideStringField
      FieldName = 'URL_TIMEZONE_API'
      Origin = 'URL_TIMEZONE_API'
      Required = True
      Size = 200
    end
    object QryConfSistemaDIFERENCIA_MIN_WAR: TIntegerField
      FieldName = 'DIFERENCIA_MIN_WAR'
      Origin = 'DIFERENCIA_MIN_WAR'
      Required = True
    end
    object QryConfSistemaDIFERENCIA_MIN_APK: TIntegerField
      FieldName = 'DIFERENCIA_MIN_APK'
      Origin = 'DIFERENCIA_MIN_APK'
      Required = True
    end
    object QryConfSistemaURL_CENTRAL: TWideStringField
      FieldName = 'URL_CENTRAL'
      Origin = 'URL_CENTRAL'
      Size = 60
    end
    object QryConfSistemaURL_SERVICIO_IMPRESION: TWideStringField
      FieldName = 'URL_SERVICIO_IMPRESION'
      Origin = 'URL_SERVICIO_IMPRESION'
      Required = True
      Size = 200
    end
    object QryConfSistemaCHK_TABLAS_INVENTARIO: TIntegerField
      FieldName = 'CHK_TABLAS_INVENTARIO'
      Origin = 'CHK_TABLAS_INVENTARIO'
    end
    object QryConfSistemaURL_API_FUNCIONARIOS_PDV: TStringField
      FieldName = 'URL_API_FUNCIONARIOS_PDV'
      Origin = 'URL_API_FUNCIONARIOS_PDV'
      Size = 200
    end
    object QryConfSistemaID_COMISION: TStringField
      FieldName = 'ID_COMISION'
      Origin = 'ID_COMISION'
      Size = 100
    end
    object QryConfSistemaAPI_KEY_FUNCIONARIOS: TStringField
      FieldName = 'API_KEY_FUNCIONARIOS'
      Origin = 'API_KEY_FUNCIONARIOS'
      Size = 200
    end
    object QryConfSistemaURL_API_HOTELES_PDV: TStringField
      FieldName = 'URL_API_HOTELES_PDV'
      Origin = 'URL_API_HOTELES_PDV'
      Size = 200
    end
    object QryConfSistemaAPI_KEY_HOTELES: TStringField
      FieldName = 'API_KEY_HOTELES'
      Origin = 'API_KEY_HOTELES'
      Size = 200
    end
    object QryConfSistemaTOKEN_HOTELES: TStringField
      FieldName = 'TOKEN_HOTELES'
      Origin = 'TOKEN_HOTELES'
      Size = 200
    end
    object QryConfSistemaURL_UPLOAD_FILE: TStringField
      FieldName = 'URL_UPLOAD_FILE'
      Origin = 'URL_UPLOAD_FILE'
      Size = 200
    end
    object QryConfSistemaURL_API_GASTRONOMICO: TStringField
      FieldName = 'URL_API_GASTRONOMICO'
      Origin = 'URL_API_GASTRONOMICO'
      Size = 200
    end
    object QryConfSistemaURL_MANUALES: TStringField
      FieldName = 'URL_MANUALES'
      Origin = 'URL_MANUALES'
      Size = 100
    end
    object QryConfSistemaUBICACION_APP_RESERVA: TStringField
      FieldName = 'UBICACION_APP_RESERVA'
      Origin = 'UBICACION_APP_RESERVA'
      Size = 100
    end
    object QryConfSistemaCARPETA_ARCHIVO_RESPALDO_LISTADO_CIERREPERIODO: TStringField
      FieldName = 'CARPETA_ARCHIVO_RESPALDO_LISTADO_CIERREPERIODO'
      Origin = 'CARPETA_ARCHIVO_RESPALDO_LISTADO_CIERREPERIODO'
      Size = 100
    end
    object QryConfSistemaUBICACION_ARCHIVO_BAT: TStringField
      FieldName = 'UBICACION_ARCHIVO_BAT'
      Origin = 'UBICACION_ARCHIVO_BAT'
      Size = 100
    end
  end
end
