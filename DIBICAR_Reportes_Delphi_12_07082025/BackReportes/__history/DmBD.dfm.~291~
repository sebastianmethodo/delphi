object ModuloBD: TModuloBD
  Height = 720
  Width = 1081
  PixelsPerInch = 120
  object bd_sqlserver: TADOConnection
    CommandTimeout = 100
    ConnectionString = 
      'Provider=MSDASQL.1;Password=Trauko1163Meth;Persist Security Info' +
      '=True;User ID=sa;Data Source=bdpos_sqlserver;Mode=ReadWrite;Init' +
      'ial Catalog=bdpos'
    ConnectionTimeout = 10000
    DefaultDatabase = 'bdpos'
    IsolationLevel = ilReadCommitted
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'MSDASQL.1'
    OnDisconnect = bd_sqlserverDisconnect
    Left = 39
    Top = 20
  end
  object qSS1: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 670
    Top = 30
  end
  object qSS2: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 720
    Top = 30
  end
  object qSS3: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 770
    Top = 30
  end
  object qSS: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 620
    Top = 30
  end
  object SS_Sistema: TADOTable
    Connection = bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 20
    Top = 170
    object SS_SistemaRUT: TWideStringField
      FieldName = 'RUT'
      Size = 12
    end
    object SS_SistemaNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object SS_SistemaDIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object SS_SistemaID_CONF: TAutoIncField
      FieldName = 'ID_CONF'
      ReadOnly = True
    end
    object SS_SistemaTELEFONO: TWideStringField
      FieldName = 'TELEFONO'
    end
    object SS_SistemaFAX: TWideStringField
      FieldName = 'FAX'
    end
    object SS_Sistemaemail: TWideStringField
      FieldName = 'email'
      Size = 250
    end
    object SS_SistemaLOGO: TBlobField
      FieldName = 'LOGO'
    end
    object SS_SistemaRUTCONTACTO: TWideStringField
      FieldName = 'RUTCONTACTO'
      Size = 12
    end
    object SS_SistemaCONTACTO: TWideStringField
      FieldName = 'CONTACTO'
      Size = 50
    end
    object SS_SistemaTEL_CONTACTO: TWideStringField
      FieldName = 'TEL_CONTACTO'
      Size = 15
    end
    object SS_SistemaOBSERVACION: TWideStringField
      FieldName = 'OBSERVACION'
      Size = 200
    end
    object SS_SistemaDIAFISCAL: TDateField
      FieldName = 'DIAFISCAL'
    end
    object SS_SistemaCOMISION: TFloatField
      FieldName = 'COMISION'
    end
    object SS_SistemaERROR: TWideStringField
      FieldName = 'ERROR'
      FixedChar = True
      Size = 1
    end
    object SS_SistemaIMP: TFloatField
      FieldName = 'IMP'
    end
    object SS_SistemaPIE1: TWideStringField
      FieldName = 'PIE1'
      Size = 50
    end
    object SS_SistemaPIE2: TWideStringField
      FieldName = 'PIE2'
      Size = 50
    end
    object SS_SistemaPIE3: TWideStringField
      FieldName = 'PIE3'
      Size = 50
    end
    object SS_SistemaPIE4: TWideStringField
      FieldName = 'PIE4'
      Size = 50
    end
    object SS_SistemaPIE5: TWideStringField
      FieldName = 'PIE5'
      Size = 50
    end
    object SS_SistemaPIE6: TWideStringField
      FieldName = 'PIE6'
      Size = 50
    end
    object SS_SistemaPIE7: TWideStringField
      FieldName = 'PIE7'
      Size = 50
    end
    object SS_SistemaPIE8: TWideStringField
      FieldName = 'PIE8'
      Size = 50
    end
    object SS_SistemaPIE9: TWideStringField
      FieldName = 'PIE9'
      Size = 200
    end
    object SS_SistemaPIE10: TWideStringField
      FieldName = 'PIE10'
      Size = 200
    end
    object SS_SistemaCUENTACIERRE: TIntegerField
      FieldName = 'CUENTACIERRE'
    end
    object SS_SistemaBD: TIntegerField
      FieldName = 'BD'
    end
    object SS_Sistemaversion: TIntegerField
      FieldName = 'version'
    end
    object SS_Sistemacodigo: TWideStringField
      FieldName = 'codigo'
      Size = 5
    end
    object SS_Sistemaw: TIntegerField
      FieldName = 'w'
    end
    object SS_Sistemacosteo: TIntegerField
      FieldName = 'costeo'
    end
    object SS_SistemaIVA: TFloatField
      FieldName = 'IVA'
    end
    object SS_Sistemanservidor: TWideStringField
      FieldName = 'nservidor'
    end
    object SS_Sistemaarqueo: TIntegerField
      FieldName = 'arqueo'
    end
    object SS_Sistemaid_local: TIntegerField
      FieldName = 'id_local'
    end
    object SS_Sistemaglosa_convenio: TWideStringField
      FieldName = 'glosa_convenio'
      Size = 30
    end
    object SS_Sistemapie_adicional: TWideMemoField
      FieldName = 'pie_adicional'
      BlobType = ftWideMemo
    end
    object SS_SistemaFOLIO: TIntegerField
      FieldName = 'FOLIO'
    end
    object SS_SistemaCIERRE_INICIADO: TIntegerField
      FieldName = 'CIERRE_INICIADO'
    end
    object SS_Sistemacierre_turno: TIntegerField
      FieldName = 'cierre_turno'
    end
    object SS_Sistemacierre_diario: TIntegerField
      FieldName = 'cierre_diario'
    end
    object SS_SistemaPRECIERRE: TIntegerField
      FieldName = 'PRECIERRE'
    end
    object SS_Sistemasincronizador: TIntegerField
      FieldName = 'sincronizador'
    end
    object SS_SistemaNOMBRE_CLIENTE: TWideStringField
      FieldName = 'NOMBRE_CLIENTE'
      Size = 50
    end
    object SS_SistemaRUT_CLIENTE: TIntegerField
      FieldName = 'RUT_CLIENTE'
    end
    object SS_SistemaDV_CLIENTE: TWideStringField
      FieldName = 'DV_CLIENTE'
      FixedChar = True
      Size = 1
    end
    object SS_SistemaVALOR_TIPO_CAMBIO: TFloatField
      FieldName = 'VALOR_TIPO_CAMBIO'
    end
    object SS_SistemaFOLIO_MONITOR: TIntegerField
      FieldName = 'FOLIO_MONITOR'
    end
    object SS_SistemaCOMUNA: TWideStringField
      FieldName = 'COMUNA'
      Size = 30
    end
    object SS_SistemaCIUDAD: TWideStringField
      FieldName = 'CIUDAD'
      Size = 30
    end
    object SS_SistemaACTIVIDAD_ECONOMICA: TWideStringField
      FieldName = 'ACTIVIDAD_ECONOMICA'
      Size = 30
    end
    object SS_SistemaID_LOCAL_SII: TIntegerField
      FieldName = 'ID_LOCAL_SII'
    end
    object SS_SistemaRUT_DOCTO_ELECTRONICO: TIntegerField
      FieldName = 'RUT_DOCTO_ELECTRONICO'
    end
    object SS_SistemaDV_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'DV_DOCTO_ELECTRONICO'
      FixedChar = True
      Size = 1
    end
    object SS_SistemaNOMBRE_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'NOMBRE_DOCTO_ELECTRONICO'
      Size = 200
    end
    object SS_SistemaGIRO_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'GIRO_DOCTO_ELECTRONICO'
      Size = 200
    end
    object SS_SistemaCARPETA_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'CARPETA_DOCTO_ELECTRONICO'
      Size = 250
    end
    object SS_SistemaOFICINA_SII_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'OFICINA_SII_DOCTO_ELECTRONICO'
      Size = 60
    end
    object SS_SistemaRESOLUCION_SII: TWideStringField
      FieldName = 'RESOLUCION_SII'
      Size = 60
    end
    object SS_SistemaURL_CONSULTA_BOLETA: TWideStringField
      FieldName = 'URL_CONSULTA_BOLETA'
      Size = 200
    end
    object SS_SistemaURL_SERVICIO_SCOTIAPESOS: TWideStringField
      FieldName = 'URL_SERVICIO_SCOTIAPESOS'
      Size = 200
    end
    object SS_SistemaCASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CASA_MATRIZ_DTE'
      Size = 200
    end
    object SS_SistemaCALLE_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CALLE_CASA_MATRIZ_DTE'
      Size = 200
    end
    object SS_SistemaCOMUNA_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'COMUNA_CASA_MATRIZ_DTE'
      Size = 200
    end
    object SS_SistemaCIUDAD_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CIUDAD_CASA_MATRIZ_DTE'
      Size = 200
    end
    object SS_SistemaURL_FACTURACION_ACEPTA: TWideStringField
      FieldName = 'URL_FACTURACION_ACEPTA'
      Size = 200
    end
    object SS_SistemaURL_ECOMMERCE: TWideStringField
      FieldName = 'URL_ECOMMERCE'
      Size = 200
    end
    object SS_SistemaURL_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'URL_SERVIDOR_IMPRESION'
      Size = 50
    end
    object SS_SistemaPUERTO_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'PUERTO_SERVIDOR_IMPRESION'
      Size = 10
    end
    object SS_SistemaURL_SERVIDOR_SUBE_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_SUBE_CLOUD'
      Size = 50
    end
    object SS_Sistematiempo_alert_1: TIntegerField
      FieldName = 'tiempo_alert_1'
    end
    object SS_Sistematiempo_alert_2: TIntegerField
      FieldName = 'tiempo_alert_2'
    end
    object SS_Sistematiempo_alert_3: TIntegerField
      FieldName = 'tiempo_alert_3'
    end
    object SS_SistemaSUBE_COSTOS_STOCK: TIntegerField
      FieldName = 'SUBE_COSTOS_STOCK'
    end
    object SS_SistemaCOMUNA_LOCAL: TWideStringField
      FieldName = 'COMUNA_LOCAL'
      Size = 200
    end
    object SS_SistemaCIUDAD_LOCAL: TWideStringField
      FieldName = 'CIUDAD_LOCAL'
      Size = 200
    end
    object SS_SistemaCODIGO_VERSION: TWideStringField
      FieldName = 'CODIGO_VERSION'
      Size = 10
    end
    object SS_SistemaRUTA_TRANSFORMACION: TWideStringField
      FieldName = 'RUTA_TRANSFORMACION'
      Size = 250
    end
    object SS_SistemaVERSION_MINIMA_TABLET: TWideStringField
      FieldName = 'VERSION_MINIMA_TABLET'
      Size = 50
    end
    object SS_SistemaVERSION_ACTUAL_TABLET: TWideStringField
      FieldName = 'VERSION_ACTUAL_TABLET'
      Size = 50
    end
    object SS_SistemaESTADO_CLIENTE_PAGO: TIntegerField
      FieldName = 'ESTADO_CLIENTE_PAGO'
    end
    object SS_SistemaFBH_ID: TIntegerField
      FieldName = 'FBH_ID'
    end
    object SS_Sistemaid_cloud: TWideStringField
      FieldName = 'id_cloud'
      Size = 700
    end
    object SS_Sistemav_servicios_bajada: TWideStringField
      FieldName = 'v_servicios_bajada'
    end
    object SS_Sistemav_servicios_subida: TWideStringField
      FieldName = 'v_servicios_subida'
    end
    object SS_Sistemaurl_onepay: TWideStringField
      FieldName = 'url_onepay'
      Size = 250
    end
    object SS_SistemaURL_SERVIDOR_BAJA_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_BAJA_CLOUD'
      Size = 150
    end
    object SS_Sistemaestado_sincronizacion: TIntegerField
      FieldName = 'estado_sincronizacion'
    end
    object SS_Sistemaultima_sincronizacion: TDateTimeField
      FieldName = 'ultima_sincronizacion'
    end
    object SS_SistemaCONEX_CLOUD: TIntegerField
      FieldName = 'CONEX_CLOUD'
    end
    object SS_SistemaURL_SERVIDOR_WS: TWideStringField
      FieldName = 'URL_SERVIDOR_WS'
      Size = 200
    end
    object SS_SistemaCIERREDIAFISCAL: TDateField
      FieldName = 'CIERREDIAFISCAL'
    end
    object SS_SistemaKEY_AUTORIZACION_TBK: TWideStringField
      FieldName = 'KEY_AUTORIZACION_TBK'
      Size = 500
    end
    object SS_SistemaURL_POS_TBK: TWideStringField
      FieldName = 'URL_POS_TBK'
      Size = 200
    end
    object SS_SistemaCAMPO_DOCUMENTO_MAQUIPAN: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_MAQUIPAN'
      Size = 30
    end
    object SS_SistemaCAMPO_DOCUMENTO_TRANSBANK: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_TRANSBANK'
      Size = 30
    end
    object SS_SistemaSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object SS_SistemaZONA_HORARIA: TWideStringField
      FieldName = 'ZONA_HORARIA'
      Size = 40
    end
    object SS_SistemaURL_TIMEZONE_API: TWideStringField
      FieldName = 'URL_TIMEZONE_API'
      Size = 200
    end
    object SS_SistemaDIFERENCIA_MIN_WAR: TIntegerField
      FieldName = 'DIFERENCIA_MIN_WAR'
    end
    object SS_SistemaDIFERENCIA_MIN_APK: TIntegerField
      FieldName = 'DIFERENCIA_MIN_APK'
    end
    object SS_SistemaURL_CENTRAL: TWideStringField
      FieldName = 'URL_CENTRAL'
      Size = 60
    end
  end
  object qSS4: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 820
    Top = 30
  end
  object qSS5: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 870
    Top = 30
  end
  object SS_rpt: TADOTable
    Connection = bd_sqlserver
    CursorType = ctStatic
    IndexFieldNames = 'Nrep'
    TableName = 'RptCierreDiario'
    Left = 70
    Top = 170
    object SS_rptNREP: TIntegerField
      FieldName = 'NREP'
    end
  end
  object qEnviaRpt: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 920
    Top = 130
  end
  object Q1: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 620
    Top = 330
  end
  object Q2: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 670
    Top = 330
  end
  object Q3: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 730
    Top = 330
  end
  object qSS_MermaXProducto: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 920
    Top = 220
  end
  object qSS_MermaXProducto2: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 840
    Top = 330
  end
  object QTimOp: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 930
    Top = 30
  end
  object qSS_CierraMesas: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 910
    Top = 330
  end
  object qSS_Venta: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 970
    Top = 330
  end
  object qSS_CierraMenu1: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 860
    Top = 130
  end
  object qSS_CierraMenu2: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 800
    Top = 130
  end
  object qSS_CierraMenu3: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 850
    Top = 220
  end
  object qSS_Propinas1: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 700
    Top = 220
  end
  object qSS_Propinas2: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 770
    Top = 220
  end
  object SS_Query: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 680
    Top = 438
  end
  object qSS_Rebaje: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 680
    Top = 128
  end
  object qSS_FacturaCliente: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 630
    Top = 218
  end
  object qSS_Propinas: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 620
    Top = 130
  end
  object SS_Query1: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 740
    Top = 438
  end
  object SS_Query2: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 800
    Top = 438
  end
  object qSS_DiaFiscal: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 740
    Top = 128
  end
  object SS_Query3: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 860
    Top = 438
  end
  object qSS_Source: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 990
    Top = 138
  end
  object qSS_Stock: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 990
    Top = 28
  end
  object qSS_Target: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 610
    Top = 438
  end
  object qCierreRanchos: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 970
    Top = 440
  end
  object bd_sqlserver_Inosoft: TADOConnection
    CommandTimeout = 100
    ConnectionString = 
      'Provider=MSDASQL.1;Password=Trauko1163Meth;Persist Security Info' +
      '=True;User ID=sa;Data Source=inosoft;Mode=ReadWrite'
    ConnectionTimeout = 10000
    DefaultDatabase = 'dibicar_desa_local'
    IsolationLevel = ilReadCommitted
    LoginPrompt = False
    Provider = 'MSDASQL.1'
    Left = 59
    Top = 502
  end
  object qSS_Inosoft: TADOQuery
    Connection = bd_sqlserver_Inosoft
    Parameters = <>
    Left = 190
    Top = 470
  end
  object sp_generico: TADOStoredProc
    Connection = bd_sqlserver
    CommandTimeout = 300
    Parameters = <>
    Left = 370
    Top = 530
  end
  object QryExecute: TADOQuery
    Connection = bd_sqlserver
    CommandTimeout = 120
    Parameters = <>
    Left = 600
    Top = 520
  end
  object TablaConfiguracionSistema: TADOTable
    Connection = bd_sqlserver
    CursorType = ctStatic
    CommandTimeout = 120
    TableName = 'conf_sistema'
    Left = 520
    Top = 30
    object TablaConfiguracionSistemaNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object TablaConfiguracionSistemaDIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object TablaConfiguracionSistemaTELEFONO: TWideStringField
      FieldName = 'TELEFONO'
    end
    object TablaConfiguracionSistemaFAX: TWideStringField
      FieldName = 'FAX'
    end
  end
  object SQLQuery1: TSQLQuery
    Params = <>
    Left = 880
    Top = 456
  end
end
