object FrmFiltroComprasXGrpArt: TFrmFiltroComprasXGrpArt
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte Compras Agrupadas por Grupo Articulos'
  ClientHeight = 338
  ClientWidth = 442
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Panel3: TPanel
    Left = 8
    Top = 2
    Width = 425
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 218
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 218
      Top = 45
      Width = 32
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
      Left = 255
      Top = 10
      Width = 154
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060199999300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 255
      Top = 40
      Width = 154
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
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
    end
  end
  object Button1: TButton
    Left = 101
    Top = 300
    Width = 75
    Height = 30
    Caption = '&Procesar'
    Default = True
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 255
    Top = 300
    Width = 75
    Height = 30
    Cancel = True
    Caption = '&Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Panel5: TPanel
    Left = 8
    Top = 82
    Width = 425
    Height = 65
    BevelInner = bvLowered
    TabOrder = 3
    object Label7: TLabel
      Left = 203
      Top = 16
      Width = 174
      Height = 13
      Caption = 'Selecione el Proveedor de su inter'#233's'
    end
    object chk_proveedor: TCheckBox
      Left = 16
      Top = 8
      Width = 113
      Height = 17
      Caption = 'Por Proveedor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_proveedorClick
    end
    object cbx_proveedor: TDBLookupComboBox
      Left = 135
      Top = 31
      Width = 274
      Height = 21
      Enabled = False
      KeyField = 'id_proveedor'
      ListField = 'nombre'
      ListSource = Dprov
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 153
    Width = 425
    Height = 65
    BevelInner = bvLowered
    TabOrder = 4
    object Label3: TLabel
      Left = 202
      Top = 16
      Width = 175
      Height = 13
      Caption = 'Selecione el Grupo Art. de su inter'#233's'
    end
    object chk_grpart: TCheckBox
      Left = 16
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Grupo Art'#237'culos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_grpartClick
    end
    object cbx_grupoart: TDBLookupComboBox
      Left = 135
      Top = 31
      Width = 274
      Height = 21
      Enabled = False
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = DSGrupo
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 224
    Width = 425
    Height = 65
    Caption = 'Fuente de Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    object rbHistoricos: TRadioButton
      Left = 16
      Top = 28
      Width = 169
      Height = 17
      Caption = 'Periodo de Inventario Hist'#243'ricos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object rbOnline: TRadioButton
      Left = 234
      Top = 28
      Width = 167
      Height = 17
      Caption = 'Periodo de Inventario en L'#237'nea'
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
  object Dprov: TDataSource
    DataSet = Qprov
    Left = 484
    Top = 100
  end
  object DSGrupo: TDataSource
    DataSet = qGrupo
    Left = 496
    Top = 168
  end
  object Qprov: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_proveedor,nombre from proveedor order by nombre')
    Left = 448
    Top = 96
  end
  object qGrupo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupo, nombre from grupo_articulos order by nombre')
    Left = 448
    Top = 168
  end
end
