object FrmFiltroCredClie: TFrmFiltroCredClie
  Left = 305
  Top = 188
  Caption = 'FrmFiltroCredClie'
  ClientHeight = 314
  ClientWidth = 397
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 4
    Top = 6
    Width = 384
    Height = 75
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 164
      Top = 15
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object Label2: TLabel
      Left = 164
      Top = 45
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object CheckBox1: TCheckBox
      Left = 16
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Fecha'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 201
      Top = 40
      Width = 160
      Height = 25
      Date = 37277.036698958300000000
      Time = 37277.036698958300000000
      TabOrder = 1
    end
    object desde: TDateTimePicker
      Left = 201
      Top = 10
      Width = 160
      Height = 25
      Date = 37277.036735763900000000
      Time = 37277.036735763900000000
      TabOrder = 2
    end
  end
  object Panel2: TPanel
    Left = 4
    Top = 87
    Width = 384
    Height = 57
    BevelInner = bvLowered
    TabOrder = 1
    object CheckBox2: TCheckBox
      Left = 16
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Cliente'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = CheckBox2Click
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 112
      Top = 25
      Width = 249
      Height = 21
      Enabled = False
      KeyField = 'Nombre'
      ListField = 'Nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Panel3: TPanel
    Left = 4
    Top = 152
    Width = 384
    Height = 53
    BevelInner = bvLowered
    TabOrder = 2
    object CheckBox3: TCheckBox
      Left = 16
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Estado'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = CheckBox3Click
    end
    object ComboBox1: TComboBox
      Left = 224
      Top = 24
      Width = 137
      Height = 21
      Enabled = False
      TabOrder = 1
      Text = 'Pagados'
      Items.Strings = (
        'Pagados'
        'Impagos')
    end
  end
  object Button1: TButton
    Left = 97
    Top = 270
    Width = 75
    Height = 25
    Caption = 'Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 228
    Top = 270
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Panel9: TPanel
    Left = 4
    Top = 211
    Width = 384
    Height = 37
    BevelInner = bvLowered
    TabOrder = 5
    object chk_excel: TCheckBox
      Left = 12
      Top = 11
      Width = 118
      Height = 17
      Caption = 'Exportar a Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Qcliente: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select * from clientes order by nombre')
    Left = 244
    Top = 94
    object Qclienteid_cliente: TIntegerField
      FieldName = 'id_cliente'
      Origin = 'BDPOS.clientes.id_cliente'
    end
    object QclienteRUT: TStringField
      FieldName = 'RUT'
      Origin = 'BDPOS.clientes.RUT'
      Size = 9
    end
    object QclienteNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'BDPOS.clientes.NOMBRE'
      Size = 40
    end
    object QclienteAPELLIDOS: TStringField
      FieldName = 'APELLIDOS'
      Origin = 'BDPOS.clientes.APELLIDOS'
      Size = 18
    end
    object QclienteACTIVIDAD: TStringField
      FieldName = 'ACTIVIDAD'
      Origin = 'BDPOS.clientes.ACTIVIDAD'
    end
    object QclienteDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Origin = 'BDPOS.clientes.DIRECCION'
      Size = 30
    end
    object QclienteCOMUNA: TStringField
      FieldName = 'COMUNA'
      Origin = 'BDPOS.clientes.COMUNA'
      Size = 15
    end
    object QclienteCIUDAD: TStringField
      FieldName = 'CIUDAD'
      Origin = 'BDPOS.clientes.CIUDAD'
      Size = 15
    end
    object QclienteTELEFONO_CASA: TStringField
      FieldName = 'TELEFONO_CASA'
      Origin = 'BDPOS.clientes.TELEFONO_CASA'
    end
    object QclienteTELEFONO_OF: TStringField
      FieldName = 'TELEFONO_OF'
      Origin = 'BDPOS.clientes.TELEFONO_OF'
    end
    object QclienteOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'BDPOS.clientes.OBSERVACIONES'
      Size = 100
    end
    object QclienteFECHA_INGRESO: TDateField
      FieldName = 'FECHA_INGRESO'
      Origin = 'BDPOS.clientes.FECHA_INGRESO'
    end
    object QclienteFECHA_MODIFICACION: TDateField
      FieldName = 'FECHA_MODIFICACION'
      Origin = 'BDPOS.clientes.FECHA_MODIFICACION'
    end
    object QclienteTOPE_CREDITO: TFloatField
      FieldName = 'TOPE_CREDITO'
      Origin = 'BDPOS.clientes.TOPE_CREDITO'
    end
    object QclienteID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
      Origin = 'BDPOS.clientes.ID_CONVENIO'
    end
    object QclienteID_PADRE: TIntegerField
      FieldName = 'ID_PADRE'
      Origin = 'BDPOS.clientes.ID_PADRE'
    end
    object QclienteTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'BDPOS.clientes.TIPO'
      Size = 10
    end
    object QclienteID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
      Origin = 'BDPOS.clientes.ID_CENTROCOSTO'
    end
    object QclienteNROTARJETA: TStringField
      FieldName = 'NROTARJETA'
      Origin = 'BDPOS.clientes.NROTARJETA'
      Size = 50
    end
    object QclienteINIBLOQ: TDateField
      FieldName = 'INIBLOQ'
      Origin = 'BDPOS.clientes.INIBLOQ'
    end
    object QclienteFINBLOQ: TDateField
      FieldName = 'FINBLOQ'
      Origin = 'BDPOS.clientes.FINBLOQ'
    end
    object QclienteBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
      Origin = 'BDPOS.clientes.BLOQUEADO'
    end
    object QclienteCDIARIO: TIntegerField
      FieldName = 'CDIARIO'
      Origin = 'BDPOS.clientes.CDIARIO'
    end
    object QclienteRAZONBLOQ: TStringField
      FieldName = 'RAZONBLOQ'
      Origin = 'BDPOS.clientes.RAZONBLOQ'
      Size = 100
    end
    object QclienteDV: TStringField
      FieldName = 'DV'
      Origin = 'BDPOS.clientes.DV'
      FixedChar = True
      Size = 1
    end
    object QclienteTOPE_CONSUMO: TFloatField
      FieldName = 'TOPE_CONSUMO'
      Origin = 'BDPOS.clientes.TOPE_CONSUMO'
    end
    object QclienteACTIVO: TIntegerField
      FieldName = 'ACTIVO'
      Origin = 'BDPOS.clientes.ACTIVO'
    end
    object QclienteUSA_DELIVERY: TIntegerField
      FieldName = 'USA_DELIVERY'
      Origin = 'BDPOS.clientes.USA_DELIVERY'
    end
    object Qclientesobregiro: TIntegerField
      FieldName = 'sobregiro'
      Origin = 'BDPOS.clientes.sobregiro'
    end
    object QclienteCUMPLE: TDateField
      FieldName = 'CUMPLE'
      Origin = 'BDPOS.clientes.CUMPLE'
    end
    object QclienteTIPO_PUNTAJE: TIntegerField
      FieldName = 'TIPO_PUNTAJE'
      Origin = 'BDPOS.clientes.TIPO_PUNTAJE'
    end
    object QclientePUNTAJE: TIntegerField
      FieldName = 'PUNTAJE'
      Origin = 'BDPOS.clientes.PUNTAJE'
    end
    object QclienteEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BDPOS.clientes.EMAIL'
      Size = 100
    end
    object QclienteCREDITO_RESTRINGIDO: TIntegerField
      FieldName = 'CREDITO_RESTRINGIDO'
      Origin = 'BDPOS.clientes.CREDITO_RESTRINGIDO'
    end
    object QclienteCREDITO_LIBRE: TIntegerField
      FieldName = 'CREDITO_LIBRE'
      Origin = 'BDPOS.clientes.CREDITO_LIBRE'
    end
    object Qclientesocio: TIntegerField
      FieldName = 'socio'
      Origin = 'BDPOS.clientes.socio'
    end
    object Qclienteid_operador: TIntegerField
      FieldName = 'id_operador'
      Origin = 'BDPOS.clientes.id_operador'
    end
    object QclienteH_INI_BLOQUEO: TTimeField
      FieldName = 'H_INI_BLOQUEO'
      Origin = 'BDPOS.clientes.H_INI_BLOQUEO'
    end
    object QclienteH_FIN_BLOQUEO: TTimeField
      FieldName = 'H_FIN_BLOQUEO'
      Origin = 'BDPOS.clientes.H_FIN_BLOQUEO'
    end
  end
  object DataSource1: TDataSource
    DataSet = Qcliente
    Left = 212
    Top = 94
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 351
    Top = 220
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 274
    Top = 220
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 310
    Top = 220
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 8
    Top = 256
  end
end
