object FrmFiltroFormaPago: TFrmFiltroFormaPago
  Left = 345
  Top = 139
  Caption = 'FrmFiltroFormaPago'
  ClientHeight = 514
  ClientWidth = 320
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 9
    Top = 2
    Width = 304
    Height = 79
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 140
      Top = 18
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 140
      Top = 49
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object CheckBox1: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Fechas'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
      OnClick = CheckBox1Click
    end
    object desde: TDateTimePicker
      Left = 181
      Top = 13
      Width = 108
      Height = 25
      Date = 37174.744360532400000000
      Time = 37174.744360532400000000
      TabOrder = 1
    end
    object hasta: TDateTimePicker
      Left = 181
      Top = 44
      Width = 108
      Height = 25
      Date = 37174.744387268510000000
      Time = 37174.744387268510000000
      TabOrder = 2
      OnExit = hastaExit
    end
  end
  object Button1: TButton
    Left = 81
    Top = 481
    Width = 75
    Height = 25
    Caption = 'Procesar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 177
    Top = 481
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 316
    Width = 305
    Height = 42
    Caption = 'Origen de los datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object Historicos: TRadioButton
      Left = 43
      Top = 18
      Width = 74
      Height = 17
      Caption = 'Hist'#243'ricos'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = True
      OnClick = HistoricosClick
    end
    object Actuales: TRadioButton
      Left = 179
      Top = 18
      Width = 74
      Height = 17
      Caption = 'Actuales'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = ActualesClick
    end
  end
  object Panel4: TPanel
    Left = 8
    Top = 87
    Width = 305
    Height = 77
    BevelInner = bvLowered
    TabOrder = 4
    object Label4: TLabel
      Left = 30
      Top = 27
      Width = 198
      Height = 13
      Caption = 'Seleccione el Tipo  de Pago de su Inter'#233's'
    end
    object CheckBox2: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Forma de Pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = CheckBox2Click
    end
    object DBTipo: TDBLookupComboBox
      Left = 48
      Top = 43
      Width = 233
      Height = 21
      Enabled = False
      KeyField = 'Id_TipoPago'
      ListField = 'Nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 364
    Width = 304
    Height = 56
    Caption = 'Resultados'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    object rbExtendido: TRadioButton
      Left = 169
      Top = 24
      Width = 97
      Height = 17
      Caption = 'Extendido'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object rbResumen: TRadioButton
      Left = 40
      Top = 24
      Width = 89
      Height = 17
      Caption = 'Resumen'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TabStop = True
    end
  end
  object Panel2: TPanel
    Left = 8
    Top = 170
    Width = 305
    Height = 53
    BevelInner = bvLowered
    TabOrder = 6
    object cbx_turno: TDBLookupComboBox
      Left = 152
      Top = 19
      Width = 129
      Height = 21
      Enabled = False
      KeyField = 'turno'
      ListField = 'turno'
      ListSource = DataSource2
      TabOrder = 0
    end
    object chk_turno: TCheckBox
      Left = 8
      Top = 16
      Width = 81
      Height = 17
      Caption = 'Turno'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_turnoClick
    end
  end
  object Panel3: TPanel
    Left = 8
    Top = 229
    Width = 305
    Height = 77
    BevelInner = bvLowered
    TabOrder = 7
    object Label3: TLabel
      Left = 30
      Top = 27
      Width = 215
      Height = 13
      Caption = 'Seleccione el nombre de la caja de su Inter'#233's'
    end
    object chk_caja: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Nombre de Caja'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_cajaClick
    end
    object cbx_caja: TDBLookupComboBox
      Left = 104
      Top = 43
      Width = 177
      Height = 21
      Enabled = False
      KeyField = 'id_tipodocto'
      ListField = 'caja'
      ListSource = dsCajas
      TabOrder = 1
    end
  end
  object Panel9: TPanel
    Left = 8
    Top = 426
    Width = 305
    Height = 37
    BevelInner = bvLowered
    TabOrder = 8
    object chk_excel: TCheckBox
      Left = 16
      Top = 11
      Width = 121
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
  object DataSource1: TDataSource
    DataSet = TipoPago
    Left = 333
    Top = 100
  end
  object TipoPago: TTable
    Active = True
    DatabaseName = 'BDPos'
    DefaultIndex = False
    TableName = 'Tipo_Pago'
    Left = 296
    Top = 100
    object TipoPagoId_TipoPago: TIntegerField
      FieldName = 'Id_TipoPago'
    end
    object TipoPagoNombre: TStringField
      FieldName = 'Nombre'
      Size = 15
    end
    object TipoPagoDescripcion: TStringField
      FieldName = 'Descripcion'
      Size = 30
    end
    object TipoPagoValor: TFloatField
      FieldName = 'Valor'
    end
    object TipoPagoPrioridad: TIntegerField
      FieldName = 'Prioridad'
    end
    object TipoPagoFactor: TSmallintField
      FieldName = 'Factor'
    end
    object TipoPagoId_Propina: TIntegerField
      FieldName = 'Id_Propina'
    end
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'SELECT distinct(id_turno) as turno FROM turno ')
    Left = 96
    Top = 185
  end
  object DataSource2: TDataSource
    DataSet = Query1
    Left = 128
    Top = 185
  end
  object qCajas: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_tipodocto, substr(documento,8,100) as caja from tipo_d' +
        'octo'
      'where upper(documento) like "BOLE%"'
      'order by documento;')
    Left = 312
    Top = 240
  end
  object dsCajas: TDataSource
    DataSet = qCajas
    Left = 344
    Top = 240
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 352
    Top = 464
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 318
    Top = 419
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 322
    Top = 467
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 351
    Top = 419
  end
end
