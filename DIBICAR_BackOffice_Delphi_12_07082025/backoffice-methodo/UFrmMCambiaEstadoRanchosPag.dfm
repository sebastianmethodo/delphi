object FrmMCambiaEstadoRanchosPag: TFrmMCambiaEstadoRanchosPag
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cambiar Estado de Ranchos Pagados'
  ClientHeight = 527
  ClientWidth = 1040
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
    Width = 1040
    Height = 137
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 17
      Top = 2
      Width = 200
      Height = 126
      Caption = 'Consulta'
      TabOrder = 0
      object Label3: TLabel
        Left = 16
        Top = 54
        Width = 42
        Height = 14
        Caption = 'Hasta:'
      end
      object Label1: TLabel
        Left = 16
        Top = 23
        Width = 45
        Height = 14
        Caption = 'Desde:'
      end
      object fdesde: TDateTimePicker
        Left = 72
        Top = 17
        Width = 116
        Height = 25
        Date = 36411.000000000000000000
        Time = 0.462368981498002500
        TabOrder = 0
      end
      object fhasta: TDateTimePicker
        Left = 72
        Top = 49
        Width = 116
        Height = 25
        Date = 36411.000000000000000000
        Time = 0.463322569397860200
        TabOrder = 1
      end
      object btnconsulta: TcxButton
        Left = 93
        Top = 82
        Width = 95
        Height = 39
        Caption = 'CONSULTA'
        TabOrder = 2
        OnClick = btnconsultaClick
      end
    end
    object GroupBox3: TGroupBox
      Left = 222
      Top = 5
      Width = 392
      Height = 121
      Caption = 'Busqueda '
      TabOrder = 1
      object cbcentrocosto: TDBLookupComboBox
        Left = 7
        Top = 46
        Width = 358
        Height = 22
        KeyField = 'ID_CENTROCOSTO'
        ListField = 'NOMBRE'
        ListSource = DataSource3
        TabOrder = 0
        OnClick = cbcentrocostoClick
      end
      object CHKDEPTO: TCheckBox
        Left = 7
        Top = 27
        Width = 126
        Height = 17
        Caption = 'Departamento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = CHKDEPTOClick
      end
      object chkfuncio: TCheckBox
        Left = 294
        Top = 27
        Width = 126
        Height = 17
        Caption = 'Funcionario'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        Visible = False
        OnClick = chkfuncioClick
      end
      object cbfuncionario: TDBLookupComboBox
        Left = 294
        Top = 46
        Width = 358
        Height = 22
        KeyField = 'id_cliente'
        ListField = 'NOMBRE'
        ListSource = DataSource2
        TabOrder = 3
        Visible = False
        OnClick = cbfuncionarioClick
      end
    end
    object Btnimprime: TcxButton
      Left = 880
      Top = 53
      Width = 148
      Height = 39
      Caption = 'IMPRIMIR'
      TabOrder = 2
      OnClick = BtnimprimeClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 137
    Width = 1040
    Height = 320
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 0
      Top = 0
      Width = 1040
      Height = 320
      Align = alClient
      DataSource = DataSource1
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Verdana'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ID_CREDITO'
          Title.Caption = 'ID'
          Width = 50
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
          FieldName = 'NOMBRECLIENTE'
          Title.Caption = 'FUNCIONARIO'
          Width = 310
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ID_MESA'
          ReadOnly = True
          Title.Caption = 'MESA'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'MONTO'
          ReadOnly = True
          Width = 96
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CENTROCOSTO2'
          Title.Caption = 'DEPARTAMENTO'
          Width = 360
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NUMERO_FOLIO'
          Title.Caption = 'NRO. FOLIO'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PAGADO'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'numero'
          ReadOnly = True
          Title.Caption = 'NRO. FACTURA'
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FACTURADO'
          ReadOnly = True
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'DESCRIPCONVE'
          Title.Caption = 'CONVENIO'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'ID_CLIENTE'
          ReadOnly = True
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'ID_DOCTO'
          ReadOnly = True
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'ID_CENTROCOSTO'
          ReadOnly = True
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'ID_CONVENIO'
          ReadOnly = True
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'RANCHO'
          ReadOnly = True
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'NOMBRECONVENIO'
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
        object Label5: TLabel
          Left = 281
          Top = 77
          Width = 37
          Height = 14
          Caption = 'Fecha'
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
          OnClick = cbasociadeptoClick
        end
        object edasocianrofactu: TEdit
          Left = 10
          Top = 97
          Width = 265
          Height = 22
          NumbersOnly = True
          TabOrder = 1
        end
        object fechafactu: TDateTimePicker
          Left = 281
          Top = 97
          Width = 116
          Height = 25
          Date = 36411.000000000000000000
          Time = 0.463322569397860200
          TabOrder = 2
        end
      end
    end
  end
  object btnpagar: TcxButton
    Left = 880
    Top = 8
    Width = 148
    Height = 39
    Caption = 'ASOCIAR FACTURA'
    TabOrder = 2
    OnClick = btnpagarClick
  end
  object Panel3: TPanel
    Left = 0
    Top = 457
    Width = 1040
    Height = 70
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
      OnClick = TfiltroClick
    end
  end
  object DataSource1: TDataSource
    DataSet = MemQryrenchospag
    Left = 96
    Top = 257
  end
  object qryanchospag: TADOQuery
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
      '(CASE WHEN dbo.credito_cliente.PAGADO=0 THEN '#39'NO'#39
      '   else '#39'SI'#39' END) as PAGADO,'
      '  dbo.credito_cliente.MONTO,'
      '  dbo.credito_cliente.ID_CENTROCOSTO,'
      '  dbo.credito_cliente.ID_CONVENIO,'
      '  dbo.credito_cliente.numero,'
      '  dbo.credito_cliente.RANCHO,'
      'dbo.centro_costo.NOMBRE AS CENTROCOSTO,'
      '  dbo.convenio.NOMBRE AS NOMBRECONVENIO,'
      'dbo.convenio.DESCRIPCION AS DESCRIPCONVE,'
      'dbo.ranchos_no_consumidos.id_cliente as clientenocomsu,'
      
        '(CASE WHEN dbo.ranchos_no_consumidos.id_cliente>0 THEN dbo.centr' +
        'o_costo.NOMBRE+'#39' (No Consumido)'#39
      '   else dbo.centro_costo.NOMBRE  END) as CENTROCOSTO2,'
      
        '(CASE WHEN dbo.ranchos_no_consumidos.id_cliente>0 THEN dbo.clien' +
        'tes.NOMBRE+'#39' (No Consumido)'#39
      '   else dbo.clientes.NOMBRE  END) as NOMBRECLIENTE,'
      ''
      'dbo.mesa.NUMERO_FOLIO'
      'FROM'
      '  dbo.credito_cliente'
      
        '  LEFT OUTER JOIN dbo.clientes ON (dbo.credito_cliente.ID_CLIENT' +
        'E = dbo.clientes.id_cliente)'
      
        'LEFT OUTER JOIN dbo.ranchos_no_consumidos ON (dbo.credito_client' +
        'e.ID_CLIENTE = dbo.ranchos_no_consumidos.id_cliente)  '
      
        'LEFT OUTER JOIN dbo.centro_costo ON (dbo.credito_cliente.ID_CENT' +
        'ROCOSTO = dbo.centro_costo.ID_CENTROCOSTO)'
      
        '  LEFT OUTER JOIN dbo.convenio ON (dbo.credito_cliente.ID_CONVEN' +
        'IO = dbo.convenio.id_convenio)'
      
        'LEFT OUTER JOIN dbo.mesa ON (dbo.credito_cliente.ID_MESA = dbo.m' +
        'esa.ID_MESA)')
    Left = 432
    Top = 144
    object qryanchospagNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 250
    end
    object qryanchospagID_CREDITO: TAutoIncField
      FieldName = 'ID_CREDITO'
      ReadOnly = True
    end
    object qryanchospagID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object qryanchospagFECHA: TDateField
      FieldName = 'FECHA'
    end
    object qryanchospagFACTURADO: TFloatField
      FieldName = 'FACTURADO'
    end
    object qryanchospagID_MESA: TIntegerField
      FieldName = 'ID_MESA'
    end
    object qryanchospagID_DOCTO: TIntegerField
      FieldName = 'ID_DOCTO'
    end
    object qryanchospagMONTO: TFloatField
      FieldName = 'MONTO'
    end
    object qryanchospagID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
    end
    object qryanchospagID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
    end
    object qryanchospagRANCHO: TIntegerField
      FieldName = 'RANCHO'
    end
    object qryanchospagCENTROCOSTO: TWideStringField
      FieldName = 'CENTROCOSTO'
      Size = 50
    end
    object qryanchospagNOMBRECONVENIO: TWideStringField
      FieldName = 'NOMBRECONVENIO'
      Size = 250
    end
    object qryanchospagDESCRIPCONVE: TWideStringField
      FieldName = 'DESCRIPCONVE'
      Size = 250
    end
    object qryanchospagNUMERO_FOLIO: TIntegerField
      FieldName = 'NUMERO_FOLIO'
    end
    object qryanchospagPAGADO: TStringField
      FieldName = 'PAGADO'
      ReadOnly = True
      Size = 2
    end
    object qryanchospagnumero: TFMTBCDField
      FieldName = 'numero'
      Precision = 30
      Size = 0
    end
    object qryanchospagclientenocomsu: TIntegerField
      FieldName = 'clientenocomsu'
    end
    object qryanchospagCENTROCOSTO2: TWideStringField
      FieldName = 'CENTROCOSTO2'
      ReadOnly = True
      Size = 265
    end
    object qryanchospagNOMBRECLIENTE: TWideStringField
      FieldName = 'NOMBRECLIENTE'
      ReadOnly = True
      Size = 265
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
    Left = 720
    Top = 72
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
    Left = 96
    Top = 336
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
  object MemQryrenchospag: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    UpdateOptions.KeyFields = 'ID_CREDITO'
    Left = 88
    Top = 185
    object MemQryrenchospagNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 250
    end
    object MemQryrenchospagID_CREDITO: TAutoIncField
      FieldName = 'ID_CREDITO'
      KeyFields = 'ID_CREDITO'
    end
    object MemQryrenchospagID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object MemQryrenchospagFECHA: TDateField
      FieldName = 'FECHA'
      DisplayFormat = 'dd-mm-yyyy'
    end
    object MemQryrenchospagFACTURADO: TFloatField
      FieldName = 'FACTURADO'
    end
    object MemQryrenchospagID_MESA: TIntegerField
      FieldName = 'ID_MESA'
    end
    object MemQryrenchospagID_DOCTO: TIntegerField
      FieldName = 'ID_DOCTO'
    end
    object MemQryrenchospagMONTO: TFloatField
      FieldName = 'MONTO'
    end
    object MemQryrenchospagID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
    end
    object MemQryrenchospagID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
    end
    object MemQryrenchospagRANCHO: TIntegerField
      FieldName = 'RANCHO'
    end
    object MemQryrenchospagCENTROCOSTO: TWideStringField
      FieldName = 'CENTROCOSTO'
      Size = 50
    end
    object MemQryrenchospagNOMBRECONVENIO: TWideStringField
      FieldName = 'NOMBRECONVENIO'
      Size = 250
    end
    object MemQryrenchospagDESCRIPCONVE: TWideStringField
      FieldName = 'DESCRIPCONVE'
      Size = 250
    end
    object MemQryrenchospagNUMERO_FOLIO: TIntegerField
      FieldName = 'NUMERO_FOLIO'
    end
    object MemQryrenchospagPAGADO: TStringField
      FieldName = 'PAGADO'
      Size = 2
    end
    object MemQryrenchospagnumero: TFMTBCDField
      FieldName = 'numero'
      Precision = 30
      Size = 0
    end
    object MemQryrenchospagclientenocomsu: TIntegerField
      FieldName = 'clientenocomsu'
    end
    object MemQryrenchospagCENTROCOSTO2: TWideStringField
      FieldName = 'CENTROCOSTO2'
      Size = 265
    end
    object MemQryrenchospagNOMBRECLIENTE: TWideStringField
      FieldName = 'NOMBRECLIENTE'
      Size = 265
    end
    object MemQryrenchospagID: TIntegerField
      FieldName = 'ID'
      KeyFields = 'ID'
      Required = True
    end
  end
  object qryexecute2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 216
    Top = 160
  end
  object qryexecute3: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 208
    Top = 216
  end
end
