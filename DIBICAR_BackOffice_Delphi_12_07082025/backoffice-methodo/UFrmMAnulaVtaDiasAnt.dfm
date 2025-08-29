object FrmMAnulaVtaDiasAnt: TFrmMAnulaVtaDiasAnt
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Anular Ventas Dias Anteriores'
  ClientHeight = 570
  ClientWidth = 1036
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Verdana'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 14
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1036
    Height = 145
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 17
      Top = 2
      Width = 473
      Height = 134
      Caption = 'B'#250'squeda'
      TabOrder = 0
      object Label3: TLabel
        Left = 120
        Top = 49
        Width = 42
        Height = 14
        Caption = 'Hasta:'
        Visible = False
      end
      object Label1: TLabel
        Left = 120
        Top = 18
        Width = 45
        Height = 14
        Caption = 'Desde:'
        Visible = False
      end
      object Label5: TLabel
        Left = 11
        Top = 79
        Width = 119
        Height = 14
        Caption = 'Raz'#243'n Eliminaci'#243'n'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label6: TLabel
        Left = 29
        Top = 25
        Width = 78
        Height = 14
        Caption = 'Nro. Cuenta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object fdesde: TDateTimePicker
        Left = 176
        Top = 12
        Width = 116
        Height = 25
        Date = 36411.000000000000000000
        Time = 0.462368981498002500
        TabOrder = 0
        Visible = False
      end
      object fhasta: TDateTimePicker
        Left = 176
        Top = 44
        Width = 116
        Height = 25
        Date = 36411.000000000000000000
        Time = 0.463322569397860200
        TabOrder = 1
        Visible = False
      end
      object btnconsulta: TcxButton
        Left = 143
        Top = 28
        Width = 95
        Height = 39
        Caption = 'CONSULTA'
        TabOrder = 2
        OnClick = btnconsultaClick
      end
      object chnrocuenta: TCheckBox
        Left = 11
        Top = 24
        Width = 30
        Height = 17
        Caption = ' '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object ednrocuenta: TEdit
        Left = 11
        Top = 44
        Width = 121
        Height = 22
        NumbersOnly = True
        TabOrder = 4
      end
      object edrazon: TEdit
        Left = 11
        Top = 97
        Width = 386
        Height = 22
        TabOrder = 5
      end
    end
    object GroupBox3: TGroupBox
      Left = 414
      Top = 7
      Width = 399
      Height = 161
      Caption = 'Busqueda '
      TabOrder = 1
      Visible = False
      object CHKDEPTO: TCheckBox
        Left = 3
        Top = 70
        Width = 126
        Height = 17
        Caption = 'Nro. Folio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = CHKDEPTOClick
      end
      object chkfuncio: TCheckBox
        Left = 3
        Top = 21
        Width = 126
        Height = 17
        Caption = 'Funcionario'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = chkfuncioClick
      end
      object cbfuncionario: TDBLookupComboBox
        Left = 3
        Top = 40
        Width = 358
        Height = 22
        KeyField = 'id_cliente'
        ListField = 'NOMBRE'
        ListSource = DataSource2
        TabOrder = 2
        OnClick = cbfuncionarioClick
      end
      object Ednrofolio: TEdit
        Left = 3
        Top = 90
        Width = 121
        Height = 22
        NumbersOnly = True
        TabOrder = 3
      end
    end
    object Btnimprime: TcxButton
      Left = 880
      Top = 53
      Width = 148
      Height = 39
      Caption = 'IMPRIMIR'
      TabOrder = 2
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 145
    Width = 1036
    Height = 385
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 0
      Top = 0
      Width = 1036
      Height = 385
      Align = alClient
      DataSource = DataSource1
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Verdana'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ID_MESA'
          ReadOnly = True
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FECHA'
          ReadOnly = True
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NUMERO_FOLIO'
          ReadOnly = True
          Title.Caption = 'NRO. FOLIO'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOMBRE'
          ReadOnly = True
          Title.Caption = 'FUNCIONARIO'
          Width = 350
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RUT'
          ReadOnly = True
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DESCRIPCION'
          ReadOnly = True
          Title.Caption = 'PRODUCTO'
          Width = 300
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'totprecio'
          Title.Caption = 'TOTAL'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ID_CLIENTE'
          ReadOnly = True
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'ID_PRODUCTO'
          ReadOnly = True
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'totalcant'
          Visible = False
        end>
    end
    object Panelasociar: TPanel
      Left = 264
      Top = 43
      Width = 454
      Height = 190
      TabOrder = 1
      object btnaceptar: TcxButton
        Left = 150
        Top = 151
        Width = 76
        Height = 30
        Caption = 'ACEPTAR'
        TabOrder = 0
        OnClick = btnaceptarClick
      end
      object btncancelar: TcxButton
        Left = 231
        Top = 151
        Width = 78
        Height = 29
        Caption = 'CANCELAR'
        TabOrder = 1
        OnClick = btncancelarClick
      end
      object GroupBox2: TGroupBox
        Left = 10
        Top = 11
        Width = 433
        Height = 136
        Caption = 'Asociar Pagos '
        TabOrder = 2
        object Label2: TLabel
          Left = 10
          Top = 27
          Width = 91
          Height = 14
          Caption = 'Departamento'
        end
        object Label4: TLabel
          Left = 10
          Top = 80
          Width = 76
          Height = 14
          Caption = 'Nro. Factura'
        end
        object cbasociadepto: TDBLookupComboBox
          Left = 10
          Top = 45
          Width = 358
          Height = 22
          KeyField = 'ID_CENTROCOSTO'
          ListField = 'NOMBRE'
          ListSource = DataSource4
          TabOrder = 0
        end
        object edasocianrofactu: TEdit
          Left = 10
          Top = 97
          Width = 265
          Height = 22
          NumbersOnly = True
          TabOrder = 1
        end
      end
    end
  end
  object btnpagar: TcxButton
    Left = 880
    Top = 8
    Width = 148
    Height = 39
    Caption = 'ANULAR'
    TabOrder = 2
    OnClick = btnpagarClick
  end
  object Panel3: TPanel
    Left = 0
    Top = 530
    Width = 1036
    Height = 40
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    object Tfiltro: TRadioGroup
      Left = 7
      Top = 14
      Width = 282
      Height = 47
      Columns = 2
      Items.Strings = (
        'NO PAGADO'
        'PAGADO')
      TabOrder = 0
      Visible = False
    end
  end
  object DataSource1: TDataSource
    DataSet = qryanualvta
    Left = 824
    Top = 265
  end
  object qryanualvta: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Filtered = True
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '  dbo.mesahist.NUMERO_FOLIO,'
      '  dbo.mesahist.ID_CLIENTE,'
      'dbo.mesahist.NUMERO,'
      '  dbo.clientes.NOMBRE,'
      '  dbo.clientes.RUT,'
      '  dbo.ventahist.FECHA,'
      'dbo.ventahist.CENTROINGRESO,'
      'dbo.ventahist.ID_BODEGA,'
      'dbo.ventahist.ID_PEDIDOPADRE,'
      'dbo.ventahist.ID_PERIODOATENCION,'
      'Format(dbo.ventahist.HORA,'#39'hh:mm:ss'#39') as hora,'
      'dbo.ventahist.ID_OPERADOR,'
      '  dbo.ventahist.PRECIOUNIT,'
      ' dbo.ventahist.CANTIDAD,'
      '  dbo.ventahist.ID_PRODUCTO,'
      '  dbo.producto.DESCRIPCION,'
      ' dbo.ventahist.ID_MESA,'
      'dbo.ventahist.cantidad,'
      'count(dbo.ventahist.CANTIDAD) as totalcant,'
      
        'sum(dbo.ventahist.PRECIOUNIT*dbo.ventahist.cantidad) as totpreci' +
        'o'
      ''
      'FROM'
      '  dbo.ventahist'
      
        '  LEFT OUTER JOIN dbo.mesahist ON (dbo.ventahist.ID_MESA = dbo.m' +
        'esahist.ID_MESA)'
      
        '  LEFT OUTER JOIN dbo.clientes ON (dbo.mesahist.ID_CLIENTE = dbo' +
        '.clientes.id_cliente)'
      
        '  LEFT OUTER JOIN dbo.producto ON (dbo.ventahist.ID_PRODUCTO = d' +
        'bo.producto.ID_PRODUCTO)'
      'group by '
      'dbo.mesahist.NUMERO_FOLIO,'
      '  dbo.mesahist.ID_CLIENTE,'
      'dbo.mesahist.NUMERO,'
      '  dbo.clientes.NOMBRE,'
      '  dbo.clientes.RUT,'
      '  dbo.ventahist.FECHA,'
      'dbo.ventahist.CENTROINGRESO,'
      'dbo.ventahist.ID_BODEGA,'
      'dbo.ventahist.ID_PEDIDOPADRE,'
      'dbo.ventahist.ID_PERIODOATENCION,'
      'dbo.ventahist.ID_PRODUCTO,'
      'Format(dbo.ventahist.HORA,'#39'hh:mm:ss'#39') ,'
      'dbo.ventahist.ID_OPERADOR,'
      '  dbo.ventahist.PRECIOUNIT,'
      ' dbo.ventahist.CANTIDAD,'
      '  dbo.ventahist.ID_PRODUCTO,'
      '  dbo.producto.DESCRIPCION,'
      ' dbo.ventahist.ID_MESA,'
      'dbo.ventahist.cantidad')
    Left = 816
    Top = 376
    object qryanualvtaNUMERO_FOLIO: TIntegerField
      FieldName = 'NUMERO_FOLIO'
    end
    object qryanualvtaID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object qryanualvtaNUMERO: TIntegerField
      FieldName = 'NUMERO'
    end
    object qryanualvtaNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 250
    end
    object qryanualvtaRUT: TWideStringField
      FieldName = 'RUT'
      Size = 9
    end
    object qryanualvtaFECHA: TDateField
      FieldName = 'FECHA'
    end
    object qryanualvtaCENTROINGRESO: TIntegerField
      FieldName = 'CENTROINGRESO'
    end
    object qryanualvtaID_BODEGA: TIntegerField
      FieldName = 'ID_BODEGA'
    end
    object qryanualvtaID_PEDIDOPADRE: TIntegerField
      FieldName = 'ID_PEDIDOPADRE'
    end
    object qryanualvtaID_PERIODOATENCION: TIntegerField
      FieldName = 'ID_PERIODOATENCION'
    end
    object qryanualvtahora: TWideStringField
      FieldName = 'hora'
      ReadOnly = True
      Size = 4000
    end
    object qryanualvtaID_OPERADOR: TIntegerField
      FieldName = 'ID_OPERADOR'
    end
    object qryanualvtaPRECIOUNIT: TFloatField
      FieldName = 'PRECIOUNIT'
    end
    object qryanualvtaCANTIDAD: TBCDField
      FieldName = 'CANTIDAD'
      Precision = 12
      Size = 3
    end
    object qryanualvtaID_PRODUCTO: TIntegerField
      FieldName = 'ID_PRODUCTO'
    end
    object qryanualvtaDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Size = 200
    end
    object qryanualvtaID_MESA: TIntegerField
      FieldName = 'ID_MESA'
    end
    object qryanualvtatotalcant: TIntegerField
      FieldName = 'totalcant'
      ReadOnly = True
    end
    object qryanualvtatotprecio: TFloatField
      FieldName = 'totprecio'
      ReadOnly = True
    end
  end
  object QryCentroCosto: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from centro_costo')
    Left = 725
    Top = 16
    object QryCentroCostoID_CENTROCOSTO: TAutoIncField
      FieldName = 'ID_CENTROCOSTO'
      ReadOnly = True
    end
    object QryCentroCostoID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object QryCentroCostoNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object QryCentroCostoACTIVO: TIntegerField
      FieldName = 'ACTIVO'
    end
    object QryCentroCostocodigo: TWideStringField
      FieldName = 'codigo'
      Size = 25
    end
  end
  object QryClientes: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_cliente, nombre from clientes where derecho_rancho=1')
    Left = 749
    Top = 80
    object QryClientesnombre: TWideStringField
      FieldName = 'nombre'
      Size = 250
    end
    object QryClientesid_cliente: TAutoIncField
      FieldName = 'id_cliente'
      ReadOnly = True
    end
  end
  object DataSource2: TDataSource
    DataSet = QryClientes
    Left = 672
    Top = 72
  end
  object DataSource3: TDataSource
    DataSet = QryCentroCosto
    Left = 664
    Top = 16
  end
  object qrydeptoasoc: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from centro_costo')
    Left = 845
    Top = 64
    object AutoIncField1: TAutoIncField
      FieldName = 'ID_CENTROCOSTO'
      ReadOnly = True
    end
    object IntegerField1: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object WideStringField1: TWideStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object IntegerField2: TIntegerField
      FieldName = 'ACTIVO'
    end
    object WideStringField2: TWideStringField
      FieldName = 'codigo'
      Size = 25
    end
  end
  object DataSource4: TDataSource
    DataSet = qrydeptoasoc
    Left = 784
    Top = 64
  end
  object qryanchospagasoc: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Filtered = True
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '  dbo.clientes.NOMBRE,'
      '  dbo.credito_cliente.ID_CREDITO,'
      '  dbo.credito_cliente.ID_CLIENTE,'
      '  dbo.credito_cliente.FECHA,'
      '  dbo.credito_cliente.FACTURADO,'
      '  dbo.credito_cliente.ID_MESA,'
      '  dbo.credito_cliente.ID_DOCTO,'
      'dbo.credito_cliente.PAGADO,'
      '  dbo.credito_cliente.MONTO,'
      '  dbo.credito_cliente.ID_CENTROCOSTO,'
      '  dbo.credito_cliente.ID_CONVENIO,'
      '  dbo.credito_cliente.numero,'
      '  dbo.credito_cliente.RANCHO,'
      'dbo.centro_costo.NOMBRE AS CENTROCOSTO,'
      '  dbo.convenio.NOMBRE AS NOMBRECONVENIO,'
      'dbo.convenio.DESCRIPCION AS DESCRIPCONVE,'
      'dbo.mesa.NUMERO_FOLIO'
      'FROM'
      '  dbo.credito_cliente'
      
        '  LEFT OUTER JOIN dbo.clientes ON (dbo.credito_cliente.ID_CLIENT' +
        'E = dbo.clientes.id_cliente)'
      
        '  LEFT OUTER JOIN dbo.centro_costo ON (dbo.credito_cliente.ID_CE' +
        'NTROCOSTO = dbo.centro_costo.ID_CENTROCOSTO)'
      
        '  LEFT OUTER JOIN dbo.convenio ON (dbo.credito_cliente.ID_CONVEN' +
        'IO = dbo.convenio.id_convenio)'
      
        'LEFT OUTER JOIN dbo.mesa ON (dbo.credito_cliente.ID_MESA = dbo.m' +
        'esa.ID_MESA)')
    Left = 888
    Top = 248
    object qryanchospagasocNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 250
    end
    object qryanchospagasocID_CREDITO: TAutoIncField
      FieldName = 'ID_CREDITO'
      ReadOnly = True
    end
    object qryanchospagasocID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object qryanchospagasocFECHA: TDateField
      FieldName = 'FECHA'
    end
    object qryanchospagasocFACTURADO: TFloatField
      FieldName = 'FACTURADO'
    end
    object qryanchospagasocID_MESA: TIntegerField
      FieldName = 'ID_MESA'
    end
    object qryanchospagasocID_DOCTO: TIntegerField
      FieldName = 'ID_DOCTO'
    end
    object qryanchospagasocPAGADO: TFloatField
      FieldName = 'PAGADO'
    end
    object qryanchospagasocMONTO: TFloatField
      FieldName = 'MONTO'
    end
    object qryanchospagasocID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
    end
    object qryanchospagasocID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
    end
    object qryanchospagasocRANCHO: TIntegerField
      FieldName = 'RANCHO'
    end
    object qryanchospagasocCENTROCOSTO: TWideStringField
      FieldName = 'CENTROCOSTO'
      Size = 50
    end
    object qryanchospagasocNOMBRECONVENIO: TWideStringField
      FieldName = 'NOMBRECONVENIO'
      Size = 250
    end
    object qryanchospagasocDESCRIPCONVE: TWideStringField
      FieldName = 'DESCRIPCONVE'
      Size = 250
    end
    object qryanchospagasocNUMERO_FOLIO: TIntegerField
      FieldName = 'NUMERO_FOLIO'
    end
    object qryanchospagasocnumero: TFMTBCDField
      FieldName = 'numero'
      Precision = 30
      Size = 0
    end
  end
  object Query3: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 344
    Top = 128
  end
  object QryExecute: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 800
    Top = 8
  end
  object RESTClient: TRESTClient
    Accept = 'application/json'
    BaseURL = 'http://127.0.0.1:8080'
    Params = <>
    SynchronizedEvents = False
    Left = 525
  end
  object RESTRequest: TRESTRequest
    AssignedValues = [rvAccept]
    Accept = 'application/json'
    Client = RESTClient
    Params = <>
    Resource = 'employees'
    Response = RESTResponse
    SynchronizedEvents = False
    Left = 573
  end
  object RESTResponse: TRESTResponse
    ContentType = 'application/json'
    Left = 565
    Top = 72
  end
  object API_Funcionarios: TIdHTTP
    ProxyParams.BasicAuthentication = False
    ProxyParams.ProxyPort = 0
    Request.ContentLength = -1
    Request.ContentRangeEnd = -1
    Request.ContentRangeStart = -1
    Request.ContentRangeInstanceLength = -1
    Request.Accept = 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8'
    Request.BasicAuthentication = False
    Request.UserAgent = 'Mozilla/3.0 (compatible; Indy Library)'
    Request.Ranges.Units = 'bytes'
    Request.Ranges = <>
    HTTPOptions = [hoForceEncodeParams]
    Left = 728
    Top = 185
  end
end
