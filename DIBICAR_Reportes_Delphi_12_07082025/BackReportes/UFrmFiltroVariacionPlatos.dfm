object FrmFiltroVariacionPlatos: TFrmFiltroVariacionPlatos
  Left = 420
  Top = 151
  Caption = 'Filtro Reporte Variaci'#243'n de Tiempo en los Platos'
  ClientHeight = 339
  ClientWidth = 417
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
  object Panel3: TPanel
    Left = 5
    Top = 8
    Width = 402
    Height = 89
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 21
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 222
      Top = 52
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 43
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
    object Desde: TDateTimePicker
      Left = 259
      Top = 16
      Width = 129
      Height = 25
      Date = 36411.512032060200000000
      Time = 36411.512032060200000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 259
      Top = 47
      Width = 129
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fecha: TCheckBox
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
      TabOrder = 2
      OnClick = chk_fechaClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 5
    Top = 103
    Width = 404
    Height = 68
    TabOrder = 1
    object Label7: TLabel
      Left = 248
      Top = 15
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object Label8: TLabel
      Left = 128
      Top = 16
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object chk_horas: TCheckBox
      Left = 16
      Top = 24
      Width = 105
      Height = 17
      Caption = 'Por Horas'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_horasClick
    end
    object cbHoraDesde: TComboBox
      Left = 128
      Top = 32
      Width = 81
      Height = 21
      Style = csDropDownList
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        '06:00'
        '07:00'
        '08:00'
        '09:00'
        '10:00'
        '11:00'
        '12:00'
        '13:00'
        '14:00'
        '15:00'
        '16:00'
        '17:00'
        '18:00'
        '19:00'
        '20:00'
        '21:00'
        '22:00'
        '23:00'
        '00:00'
        '01:00'
        '02:00'
        '03:00'
        '04:00'
        '05:00'
        ''
        ''
        ''
        ' ')
    end
    object cbHoraHasta: TComboBox
      Left = 248
      Top = 31
      Width = 81
      Height = 21
      Style = csDropDownList
      Enabled = False
      TabOrder = 2
      Items.Strings = (
        '06:00'
        '07:00'
        '08:00'
        '09:00'
        '10:00'
        '11:00'
        '12:00'
        '13:00'
        '14:00'
        '15:00'
        '16:00'
        '17:00'
        '18:00'
        '19:00'
        '20:00'
        '21:00'
        '22:00'
        '23:00'
        '00:00'
        '01:00'
        '02:00'
        '03:00'
        '04:00'
        '05:00'
        ''
        ''
        '')
    end
  end
  object Panel5: TPanel
    Left = 5
    Top = 179
    Width = 402
    Height = 52
    BevelInner = bvLowered
    TabOrder = 2
    object Label3: TLabel
      Left = 168
      Top = 8
      Width = 169
      Height = 13
      Caption = 'Selecione el producto de su interes:'
    end
    object chk_producto: TCheckBox
      Left = 16
      Top = 8
      Width = 113
      Height = 17
      Caption = 'Por Producto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_productoClick
    end
    object cb_producto: TDBLookupComboBox
      Left = 160
      Top = 24
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 5
    Top = 237
    Width = 401
    Height = 48
    BevelInner = bvLowered
    TabOrder = 3
    object chk_actual: TCheckBox
      Left = 16
      Top = 16
      Width = 193
      Height = 17
      Caption = 'Informaci'#243'n Actual (on-line)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_actualClick
    end
  end
  object Button1: TButton
    Left = 30
    Top = 301
    Width = 76
    Height = 27
    Caption = '&Procesar'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 160
    Top = 301
    Width = 76
    Height = 27
    Caption = '&Salir'
    TabOrder = 5
    OnClick = Button2Click
  end
  object Ayuda: TButton
    Left = 289
    Top = 301
    Width = 76
    Height = 27
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
  end
  object Q1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_producto, descripcion from producto where activo=1')
    Left = 93
    Top = 200
  end
  object DataSource1: TDataSource
    DataSet = Q1
    Left = 125
    Top = 200
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 325
    Top = 265
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 357
    Top = 265
  end
end
