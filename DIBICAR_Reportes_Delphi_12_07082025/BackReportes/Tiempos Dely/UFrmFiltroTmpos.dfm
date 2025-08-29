object FrmFiltroTmpos: TFrmFiltroTmpos
  Left = 312
  Top = 166
  Caption = 'Filtros Reporte Tiempos de Reparto y Finalizaci'#243'n '
  ClientHeight = 213
  ClientWidth = 411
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
    Left = 3
    Top = 4
    Width = 401
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 222
      Top = 45
      Width = 31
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
      Left = 264
      Top = 10
      Width = 127
      Height = 25
      Date = 36411.462368981500000000
      Time = 36411.462368981500000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 127
      Height = 25
      Date = 36411.463322569400000000
      Time = 36411.463322569400000000
      TabOrder = 1
    end
    object Chk_Fecha: TCheckBox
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
    end
  end
  object Panel2: TPanel
    Left = 3
    Top = 84
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 1
    object Label4: TLabel
      Left = 160
      Top = 16
      Width = 155
      Height = 13
      Caption = 'Seleccione el repartidor a buscar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_repartidor: TDBLookupComboBox
      Left = 152
      Top = 32
      Width = 234
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 0
    end
    object chk_repartidor: TCheckBox
      Left = 8
      Top = 8
      Width = 129
      Height = 17
      Caption = 'Repartidor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_repartidorClick
    end
  end
  object Button1: TButton
    Left = 90
    Top = 165
    Width = 90
    Height = 33
    Caption = 'Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 225
    Top = 165
    Width = 90
    Height = 33
    Caption = 'Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 59
    Top = 108
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_operador, nombre from operador where activo=1 and repa' +
        'rtidor=1 order by nombre')
    Left = 91
    Top = 108
  end
end
