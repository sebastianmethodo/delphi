object FrmFiltroFormaPago: TFrmFiltroFormaPago
  Left = 230
  Top = 113
  Width = 284
  Height = 270
  Caption = 'FrmFiltroFormaPago'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 1
    Top = 2
    Width = 273
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 133
      Top = 21
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 133
      Top = 45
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
      Top = 18
      Width = 81
      Height = 21
      CalAlignment = dtaLeft
      Date = 37174.7443605324
      Time = 37174.7443605324
      DateFormat = dfShort
      DateMode = dmComboBox
      Kind = dtkDate
      ParseInput = False
      TabOrder = 1
    end
    object hasta: TDateTimePicker
      Left = 181
      Top = 42
      Width = 81
      Height = 21
      CalAlignment = dtaLeft
      Date = 37174.7443872685
      Time = 37174.7443872685
      DateFormat = dfShort
      DateMode = dmComboBox
      Kind = dtkDate
      ParseInput = False
      TabOrder = 2
    end
  end
  object Button1: TButton
    Left = 53
    Top = 216
    Width = 75
    Height = 25
    Caption = 'Procesar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 149
    Top = 216
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object GroupBox1: TGroupBox
    Left = 1
    Top = 169
    Width = 273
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
      Caption = 'Historicos'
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
      Left = 155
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
    Left = 3
    Top = 84
    Width = 270
    Height = 77
    BevelInner = bvLowered
    TabOrder = 4
    object Label4: TLabel
      Left = 30
      Top = 27
      Width = 198
      Height = 13
      Caption = 'Seleccione el Tipo  de Pago de su Interés'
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
      Left = 67
      Top = 43
      Width = 145
      Height = 21
      Enabled = False
      KeyField = 'Id_TipoPago'
      ListField = 'Nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object DataSource1: TDataSource
    DataSet = TipoPago
    Left = 40
    Top = 124
  end
  object TipoPago: TTable
    DatabaseName = 'BDPos'
    TableName = 'Tipo_Pago.DB'
    Left = 11
    Top = 124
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
end
