object FrmFiltroTmpoPrepExedido: TFrmFiltroTmpoPrepExedido
  Left = 392
  Top = 175
  Caption = 'Filtro Reporte Tiempo Preparaci'#243'n Exedido'
  ClientHeight = 282
  ClientWidth = 415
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
      Width = 110
      Height = 25
      Date = 36411.512032060200000000
      Time = 36411.512032060200000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 259
      Top = 47
      Width = 110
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
  object Panel5: TPanel
    Left = 5
    Top = 104
    Width = 402
    Height = 52
    BevelInner = bvLowered
    TabOrder = 1
    object Label7: TLabel
      Left = 208
      Top = 8
      Width = 147
      Height = 13
      Caption = 'Selecione el cuarto que desee:'
    end
    object chk_cuarto: TCheckBox
      Left = 16
      Top = 8
      Width = 169
      Height = 17
      Caption = 'Por Centro de Producci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_cuartoClick
    end
    object cb_cuarto: TDBLookupComboBox
      Left = 208
      Top = 24
      Width = 177
      Height = 21
      Enabled = False
      KeyField = 'id_claseproducto'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 30
    Top = 237
    Width = 76
    Height = 27
    Caption = '&Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 160
    Top = 237
    Width = 76
    Height = 27
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Ayuda: TButton
    Left = 289
    Top = 237
    Width = 76
    Height = 27
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
  end
  object Panel4: TPanel
    Left = 5
    Top = 161
    Width = 401
    Height = 48
    BevelInner = bvLowered
    TabOrder = 5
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
  object DataSource1: TDataSource
    DataSet = Q1
    Left = 173
    Top = 128
  end
  object Q1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_claseproducto,nombre from clase_producto')
    Left = 141
    Top = 128
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 320
    Top = 176
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 352
    Top = 176
  end
end
