object FrmFiltroLiquidacionPropinas: TFrmFiltroLiquidacionPropinas
  Left = 0
  Top = 0
  Caption = 'Filtro Liquidaci'#243'n de Propinas'
  ClientHeight = 444
  ClientWidth = 415
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 8
    Top = 3
    Width = 401
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 215
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 215
      Top = 45
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 51
      Width = 158
      Height = 13
      Caption = 'Seleccione la fecha de inicio y fin'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 253
      Top = 10
      Width = 124
      Height = 25
      Date = 36411.462368981500000000
      Time = 36411.462368981500000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 253
      Top = 40
      Width = 124
      Height = 25
      Date = 36411.463322569400000000
      Time = 36411.463322569400000000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fechas: TCheckBox
      Left = 8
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
      TabOrder = 2
      OnClick = chk_fechasClick
    end
  end
  object Panel5: TPanel
    Left = 8
    Top = 159
    Width = 401
    Height = 70
    BevelInner = bvLowered
    TabOrder = 1
    object Label6: TLabel
      Left = 249
      Top = 21
      Width = 128
      Height = 13
      Caption = 'Seleccione el tipo de venta'
    end
    object chk_tipoventa: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Tipo de Venta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_tipoventaClick
    end
    object cbx_tipoventa: TComboBox
      Left = 168
      Top = 38
      Width = 209
      Height = 22
      Style = csOwnerDrawFixed
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        'AutoServicio'
        'Delivery'
        'Salon'
        'VentaDirecta')
    end
  end
  object Hola: TButton
    Left = 312
    Top = 383
    Width = 75
    Height = 28
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = HolaClick
  end
  object Button2: TButton
    Left = 178
    Top = 383
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel2: TPanel
    Left = 432
    Top = 159
    Width = 401
    Height = 70
    BevelInner = bvLowered
    TabOrder = 4
    Visible = False
    object Label4: TLabel
      Left = 251
      Top = 21
      Width = 126
      Height = 13
      Caption = 'Seleccione el tipo de pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_tipopago: TDBLookupComboBox
      Left = 144
      Top = 38
      Width = 233
      Height = 21
      Enabled = False
      KeyField = 'id_tipopago'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 0
    end
    object chk_tipopago: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Tipo de Pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_tipopagoClick
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 83
    Width = 401
    Height = 70
    BevelInner = bvLowered
    TabOrder = 5
    object Label3: TLabel
      Left = 268
      Top = 21
      Width = 109
      Height = 13
      Caption = 'Seleccione al operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_operador: TDBLookupComboBox
      Left = 112
      Top = 38
      Width = 265
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 0
    end
    object chk_operador: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_operadorClick
    end
  end
  object Button1: TButton
    Left = 26
    Top = 383
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 6
    OnClick = Button1Click
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 427
    Width = 415
    Height = 17
    Panels = <>
    SimplePanel = True
    ExplicitTop = 428
    ExplicitWidth = 413
  end
  object Panel4: TPanel
    Left = 8
    Top = 235
    Width = 401
    Height = 70
    BevelInner = bvLowered
    TabOrder = 8
    object Label7: TLabel
      Left = 222
      Top = 19
      Width = 155
      Height = 13
      Caption = 'Seleccione el turno de su interes'
    end
    object chk_turno: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Turno'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_turnoClick
    end
    object cbx_turno: TComboBox
      Left = 302
      Top = 38
      Width = 75
      Height = 22
      Style = csOwnerDrawFixed
      Enabled = False
      ItemIndex = 0
      TabOrder = 1
      Text = 'TODOS'
      Items.Strings = (
        'TODOS'
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10'
        '')
    end
  end
  object Panel6: TPanel
    Left = 8
    Top = 311
    Width = 401
    Height = 58
    BevelInner = bvLowered
    TabOrder = 9
    object Label8: TLabel
      Left = 10
      Top = 8
      Width = 95
      Height = 13
      Caption = 'Fuente de Datos'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object rdb_hist: TRadioButton
      Left = 18
      Top = 27
      Width = 113
      Height = 17
      Caption = 'Hist'#243'ricos'
      Checked = True
      TabOrder = 0
      TabStop = True
      OnClick = rdb_histClick
    end
    object rdb_linea: TRadioButton
      Left = 253
      Top = 27
      Width = 113
      Height = 17
      Caption = 'En l'#236'nea'
      TabOrder = 1
      OnClick = rdb_lineaClick
    end
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 16
    Top = 115
  end
  object DataSource2: TDataSource
    DataSet = Query2
    Left = 440
    Top = 199
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_operador,nombre from operador order by nombre')
    Left = 48
    Top = 115
  end
  object Query2: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_tipopago, nombre from tipo_pago where id_tipopago <= 5' +
        '999')
    Left = 467
    Top = 195
  end
  object qPropina1: TQuery
    DatabaseName = 'bdpos'
    Left = 159
    Top = 328
  end
  object qPropina2: TQuery
    DatabaseName = 'bdpos'
    Left = 199
    Top = 328
  end
end
