object FrmFiltroResumenMesa: TFrmFiltroResumenMesa
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Resumen Mesas'
  ClientHeight = 553
  ClientWidth = 598
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object RadioGroup1: TRadioGroup
    Left = 8
    Top = 299
    Width = 401
    Height = 54
    Caption = 'Fuentes de los Datos'
    TabOrder = 4
  end
  object Panel3: TPanel
    Left = 8
    Top = 4
    Width = 401
    Height = 77
    BevelInner = bvLowered
    TabOrder = 0
    object Label5: TLabel
      Left = 15
      Top = 13
      Width = 80
      Height = 13
      Caption = 'Rango de Fecha'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 159
      Top = 13
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 159
      Top = 45
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object desde: TDateTimePicker
      Left = 199
      Top = 10
      Width = 186
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 199
      Top = 40
      Width = 186
      Height = 25
      Date = 43117.000000000000000000
      Time = 0.459363668982405200
      TabOrder = 1
      OnExit = hastaExit
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 88
    Width = 401
    Height = 78
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 248
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object txt_desde: TEdit
      Left = 136
      Top = 40
      Width = 73
      Height = 21
      TabOrder = 0
      Text = '1'
      OnKeyPress = txt_desdeKeyPress
    end
    object txt_hasta: TEdit
      Left = 248
      Top = 40
      Width = 73
      Height = 21
      TabOrder = 1
      Text = '100'
      OnKeyPress = txt_hastaKeyPress
    end
    object chk_rango: TCheckBox
      Left = 16
      Top = 8
      Width = 105
      Height = 17
      Caption = 'Rango de Mesa'
      TabOrder = 2
    end
  end
  object Panel2: TPanel
    Left = 8
    Top = 171
    Width = 401
    Height = 54
    BevelInner = bvLowered
    TabOrder = 2
    object chk_tipo: TCheckBox
      Left = 16
      Top = 16
      Width = 105
      Height = 17
      Caption = 'Tipo de mesas'
      TabOrder = 0
      OnClick = chk_tipoClick
    end
    object cb_tipomesa: TComboBox
      Left = 144
      Top = 16
      Width = 153
      Height = 21
      Style = csDropDownList
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        'Salon'
        'Auto Servicio'
        'Venta Directa'
        'Delivery')
    end
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 232
    Width = 401
    Height = 60
    TabOrder = 3
    object chk_turno: TCheckBox
      Left = 16
      Top = 24
      Width = 97
      Height = 17
      Caption = 'Turno'
      TabOrder = 0
      OnClick = chk_turnoClick
    end
    object cbx_turno: TComboBox
      Left = 144
      Top = 24
      Width = 121
      Height = 21
      Style = csDropDownList
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10')
    end
  end
  object Panel4: TPanel
    Left = 8
    Top = 359
    Width = 401
    Height = 37
    BevelInner = bvLowered
    TabOrder = 5
    object chk_excel: TCheckBox
      Left = 16
      Top = 12
      Width = 129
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
  object Historico: TRadioButton
    Left = 40
    Top = 320
    Width = 113
    Height = 17
    Caption = 'Hist'#243'ricos'
    Checked = True
    TabOrder = 6
    TabStop = True
  end
  object online: TRadioButton
    Left = 280
    Top = 320
    Width = 113
    Height = 17
    Caption = 'On-Line'
    TabOrder = 7
  end
  object Button1: TButton
    Left = 56
    Top = 420
    Width = 113
    Height = 33
    Caption = 'Procesar'
    TabOrder = 8
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 224
    Top = 420
    Width = 113
    Height = 33
    Caption = 'Salir'
    TabOrder = 9
    OnClick = Button2Click
  end
  object Excel2: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 332
    Top = 359
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 356
    Top = 359
  end
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 424
    Top = 360
  end
  object Q2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 456
    Top = 360
  end
  object qMesa: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 360
    Top = 424
  end
end
